#!/usr/bin/env python3
"""Match reconstructed C functions against the shipped GoldHEN payload.

For every function that starts with endbr64 and has no call (and no jump other
than a tail call), classify the small set of code shapes that can be written
unambiguously in C, generate a one-function C file, compile it with the
candidate GCC versions at the recovered flags, link it at the function's
original address, and compare the resulting bytes with the shipped image.

Run from the repo root:
    .venv/bin/python research/goldhen/crecon/match_leaves.py

Requires docker with gcc:8 .. gcc:13 images.
"""
import json
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
RAW = ROOT / "research/goldhen/raw/kpayload_b18.14.bin"
FUNCS = ROOT / "research/goldhen/reconstruction/data/functions.json"
WORK = ROOT / "research/goldhen/crecon/build"

BASE = 0x100000
CFLAGS = (
    "-Os -march=btver2 -mtune=btver2 -fno-stack-protector "
    "-fno-asynchronous-unwind-tables -fno-unwind-tables "
    "-fpie -ffunction-sections"
).split()


# struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
# struct S *f(struct S *p) { p->a=..; p->b=..; p->c=..; p->d=..; return p; }
STRUCT_INIT_RE = re.compile(
    rb"\xf3\x0f\x1e\xfa\x48\xba(?P<c>.{8})\xc7\x07(?P<a>.{4})"
    rb"\x66\xc7\x47\x04(?P<b>.{2})\x48\x89\xf8\x48\x89\x57\x08"
    rb"\xc7\x47\x10(?P<d>.{4})\xc3",
    re.S,
)


def struct_init_src(m):
    c = int.from_bytes(m.group("c"), "little")
    a = int.from_bytes(m.group("a"), "little")
    b = int.from_bytes(m.group("b"), "little")
    d = int.from_bytes(m.group("d"), "little")
    return (
        "struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };\n"
        "struct S *f(struct S *p) {\n"
        "    p->a = 0x%xU;\n    p->b = 0x%xU;\n    p->c = 0x%xULL;\n    p->d = 0x%xU;\n"
        "    return p;\n}" % (a, b, c, d)
    )


def insn_seq(data, addr=0):
    from capstone import Cs, CS_ARCH_X86, CS_MODE_64

    md = Cs(CS_ARCH_X86, CS_MODE_64)
    return list(md.disasm(data, addr))


def _rip_target(i):
    """Resolve `[rip + N]` in a capstone operand string to an absolute address."""
    disp = int(i.op_str.split("+")[1].split("]")[0].strip(), 0)
    return i.address + i.size + disp


def classify_tail(ins):
    """Tail-call wrappers: arguments are set up, then `jmp g` with no frame."""
    last = ins[-1]
    if last.mnemonic != "jmp" or not last.op_str.startswith("0x"):
        return None
    tgt = int(last.op_str, 16)
    mn = [i.mnemonic for i in ins]
    if mn == ["endbr64", "jmp"]:
        return (
            "tail_void",
            "extern void g(void);\nvoid f(void) { g(); }",
            {tgt: "g"},
        )
    if (
        mn == ["endbr64", "mov", "mov", "jmp"]
        and ins[1].op_str == "rdx, qword ptr [rsi + 8]"
        and ins[2].op_str == "rsi, qword ptr [rsi]"
    ):
        return (
            "tail_pair_args",
            "extern void g(void *, void *, void *);\n"
            "void f(void *a, void **p) { g(a, p[0], p[1]); }",
            {tgt: "g"},
        )
    if (
        mn == ["endbr64", "lea", "lea", "jmp"]
        and ins[1].op_str.startswith("rsi, [rip")
        and ins[2].op_str.startswith("rdi, [rip")
    ):
        a = _rip_target(ins[1])
        b = _rip_target(ins[2])
        return (
            "tail_two_ptrs",
            "extern char a[], b[];\nextern void g(char *, char *);\n"
            "void f(void) { g(b, a); }",
            {tgt: "g", a: "a", b: "b"},
        )
    return None


def const_table(ins):
    """`T *f(T *p)` filling a constant table; GCC emits movabs + stores."""
    if not ins or ins[-1].mnemonic != "ret":
        return None
    regs = {}
    stores = []
    for i in ins[1:-1]:
        if i.mnemonic == "movabs":
            try:
                r, imm = i.op_str.split(", ")
                regs[r] = int(imm, 16)
            except ValueError:
                return None
        elif i.mnemonic == "mov" and i.op_str == "rax, rdi":
            pass
        elif i.mnemonic == "mov" and i.op_str.startswith(("qword ptr [", "dword ptr [")):
            m = re.match(
                r"(qword|dword) ptr \[(rdi|rax)(?: \+ (0x[0-9a-f]+|\d+))?\], (\w+)",
                i.op_str,
            )
            if not m:
                return None
            operand = m.group(4)
            if operand in regs:
                value = regs[operand]
            else:
                try:
                    value = int(operand, 0)
                except ValueError:
                    return None
            stores.append(
                (
                    int(m.group(3), 0) if m.group(3) else 0,
                    8 if m.group(1) == "qword" else 4,
                    value,
                )
            )
        elif i.mnemonic in ("endbr64", "ret"):
            pass
        else:
            return None
    if len(stores) < 5:
        return None
    stores.sort()
    src = ["typedef unsigned long long u64;", "u64 *f(u64 *p) {"]
    for off, size, v in stores:
        if size == 8 and off % 8 == 0:
            src.append("    p[%d] = 0x%xULL;" % (off // 8, v))
        elif size == 4:
            src.append("    *(unsigned int *)((char *)p + %d) = 0x%xu;" % (off, v))
        else:
            return None
    src += ["    return p;", "}"]
    return ("const_table", "\n".join(src), {})


def classify(ins):
    """Return (kind, c_source, symb) or None.

    symb maps absolute symbol address -> C name.  The C file is compiled and
    linked with --defsym for each entry so rip-relative displacements and
    call/jump targets would resolve to their original locations.
    """
    mn = [i.mnemonic for i in ins]
    if mn == ["endbr64", "ret"]:
        return "void", "void f(void) {}", {}
    if mn == ["endbr64", "xor", "ret"] and ins[1].op_str == "eax, eax":
        return "zero", "int f(void) { return 0; }", {}
    if mn == ["endbr64", "mov", "ret"]:
        i = ins[1]
        # mov rax, qword ptr [rdi] / [rdi + N]
        if i.op_str.startswith("rax, qword ptr [rdi"):
            disp = 0
            if "+" in i.op_str:
                disp = int(i.op_str.split("+")[1].split("]")[0].strip(), 0)
            return (
                "get64",
                "unsigned long long f(unsigned char *p) "
                "{ return *(unsigned long long *)(p + %d); }" % disp,
                {},
            )
        # mov eax, dword ptr [rip + N]
        if i.op_str.startswith("eax, dword ptr [rip"):
            disp = int(i.op_str.split("+")[1].split("]")[0].strip(), 0)
            target = i.address + i.size + disp
            return (
                "get_global32",
                "extern int g;\nint f(void) { return g; }",
                {target: "g"},
            )
        # mov byte ptr [rip + N], 0
        if i.op_str.startswith("byte ptr [rip"):
            disp = int(i.op_str.split("+")[1].split("]")[0].strip(), 0)
            target = i.address + i.size + disp
            return (
                "set_global8",
                "extern char g;\nvoid f(void) { g = 0; }",
                {target: "g"},
            )
    if mn == ["endbr64", "movabs", "movabs", "ret"]:
        k1 = int(ins[1].op_str.split(",")[1].strip(), 0)
        k2 = int(ins[2].op_str.split(",")[1].strip(), 0)
        src = (
            "struct pair { unsigned long long a, b; };\n"
            "struct pair f(void) { struct pair p = { 0x%xULL, 0x%xULL }; "
            "return p; }" % (k1, k2)
        )
        return "pair", src, {}
    return None


# Manually recovered leaf functions whose C shape cannot be inferred from a
# single instruction pattern.  `cet` records whether the shipped body starts
# with endbr64; the compiler that reproduces the body is noted in the comment.
MANUAL = {
    0x100384: (
        "list_find",
        "extern void **gp;\n"
        "void *f(unsigned long id) { void **p = 0; if (id) { p = gp; "
        "do { p = *p; if (!p) break; } while (p[4] != id); } return p; }",
        {0x19c758: "gp"},
        False,
    ),
    0x102023: (
        "call_wrapper",
        "extern void g(int);\nvoid *f(int *p) { g(*p); return 0; }",
        {0x102534: "g"},
        True,
    ),
    0x102033: (
        "call_wrapper",
        "extern void g(int);\nvoid *f(int *p) { g(*p); return 0; }",
        {0x1038a4: "g"},
        True,
    ),
    # GCC 9-13.
    0x105d7a: (
        "init_packed",
        "struct S { unsigned char a,b,c,d,e,f; void * volatile p; } "
        "__attribute__((packed));\n"
        "void f(struct S *s, void *p) { volatile unsigned char *d = "
        "(volatile unsigned char *)s; d[0]=0xff; d[1]=0x25; d[2]=0; d[3]=0; "
        "d[4]=0; d[5]=0; s->p=p; }",
        {},
        True,
    ),
    # GCC 9-11 only (GCC 12+ allocates rdx instead of r8).
    0x105ed7: (
        "strrchr_loop",
        "char *f(const char *s, int c) { char *r = 0; for (; *s; s++) "
        "if (*s == c) r = (char *)s; return r; }",
        {},
        True,
    ),
    0x1190fe: (
        "global_cond",
        "extern int g1, g2;\nvoid f(void) { g2 = (g1 == 1) * 2; }",
        {0x18aa70: "g1", 0x18a2e0: "g2"},
        True,
    ),
    # GCC 9-13.
    0x1280d4: (
        "ror8",
        "int f(unsigned char x, unsigned char n) "
        "{ return (x >> (8 - n)) | (x << n); }",
        {},
        True,
    ),
    0x1280f2: (
        "rol8",
        "int f(unsigned char x, unsigned char n) "
        "{ return (x << (8 - n)) | (x >> n); }",
        {},
        True,
    ),
    # GCC 11-13.
    0x128b78: (
        "byte_mix",
        "char f(char x) "
        "{ return ((unsigned char)x >> 7) * 27 ^ (x + x); }",
        {},
        False,
    ),
    # GCC 11-13; note the reversed argument order (char first).
    0x1291d2: (
        "memchr_bool",
        "char f(char c, const char *s) "
        "{ while (*s) if (*s++ == c) return 1; return 0; }",
        {},
        False,
    ),
    # GCC 8-13.
    0x1297d5: (
        "buffer_account",
        "struct S { void *p; unsigned long a, b; };\n"
        "void f(struct S *s, unsigned long n) { s->a += n; "
        "if (s->a >= s->b) s->a = s->b - 1; }",
        {},
        False,
    ),
    # GCC 11-13.
    0x12be06: (
        "align_mask",
        "unsigned f(void *p) { unsigned long long b = "
        "*(unsigned long long *)((char *)p + 0x20); unsigned a = "
        "*(unsigned *)p; if (!b) return 0; unsigned n = (unsigned)(b - 1); "
        "return n & (unsigned)(b - (a & n)); }",
        {},
        False,
    ),
    # Plain struct copy loop.
    0x105fe7: (
        "memcpy_loop",
        "void f(char *d, const char *s, unsigned long n) "
        "{ for (unsigned long i = 0; i < n; i++) d[i] = s[i]; }",
        {},
        True,
    ),
    # Tail-call adapters with constant or zeroed trailing arguments.
    0x103d2a: (
        "tail_zero6",
        "extern long g(long,long,long,long,long,long);\n"
        "long f(long a,long b,long c,long d,long e) "
        "{ return g(a,b,c,d,e,0); }",
        {0x103c33: "g"},
        True,
    ),
    0x103d36: (
        "tail_one6",
        "extern long g(long,long,long,long,long,long);\n"
        "long f(long a,long b,long c,long d,long e) "
        "{ return g(a,b,c,d,e,1); }",
        {0x103c33: "g"},
        True,
    ),
    0x104fc3: (
        "tail_zero5",
        "extern long g(long,long,long,long,long);\n"
        "long f(long a,long b,long c) { return g(a,b,c,0,0); }",
        {0x10497c: "g"},
        True,
    ),
    0x130c52: (
        "tail_zero5b",
        "extern long g(long,long,long,long,long);\n"
        "long f(long a,long b,long c) { return g(a,b,c,0,0); }",
        {0x130b22: "g"},
        True,
    ),
    0x131aff: (
        "tail_zero4",
        "extern long g(long,long,long,long);\n"
        "long f(long a,long b,long c) { return g(a,b,c,0); }",
        {0x131a4a: "g"},
        True,
    ),
    0x134093: (
        "tail_zero4b",
        "extern long g(long,long,long,long);\n"
        "long f(long a,long b,long c) { return g(a,b,c,0); }",
        {0x133f7a: "g"},
        True,
    ),
    0x11b2cd: (
        "tail_const2",
        "extern long g(long,long);\n"
        "long f(void) { return g(2,0); }",
        {0x11b214: "g"},
        True,
    ),
    0x1210e4: (
        "tail_zero2",
        "extern long g(long,long);\n"
        "long f(long x) { return g(x,0); }",
        {0x128378: "g"},
        True,
    ),
    0x12d892: (
        "tail_const2b",
        "extern long g(long,long);\n"
        "long f(long x) { return g(x,15); }",
        {0x12d7b6: "g"},
        True,
    ),
    0x1309f9: (
        "tail_one2",
        "extern long g(long,long);\n"
        "long f(long x) { return g(x,1); }",
        {0x12b92b: "g"},
        True,
    ),
    0x19512b: (
        "tail_rev2",
        "extern long g(long,long);\n"
        "long f(long x) { return g(4,x); }",
        {0x195112: "g"},
        True,
    ),
    0x113dbd: (
        "tail_field",
        "extern long g(void *);\n"
        "long f(char *p) { return g(*(void **)(p + 8)); }",
        {0x113ce1: "g"},
        True,
    ),
    0x1192d2: (
        "tail_global_arg",
        "extern void *gp;\nextern long g(void *,long);\n"
        "long f(long x) { return g(gp,x); }",
        {0x1289d4: "g", 0x18a2d8: "gp"},
        True,
    ),
    # Fixed-descriptor read wrappers. GCC's no-sibling-call attribute reproduces
    # the target's aligned call/pop sequence; the callee stays a plain C extern.
    0x11b1a2: (
        "read_fd_c5",
        "extern long rd(long,...);\n"
        "__attribute__((optimize(\"no-optimize-sibling-calls\")))\n"
        "long f(void *b,unsigned long n) { return rd(0xc5,b,n); }",
        {0x12565a: "rd"}, True,
    ),
    0x11b1bb: (
        "read_fd_c6_5args",
        "extern long rd(long,...);\n"
        "__attribute__((optimize(\"no-optimize-sibling-calls\")))\n"
        "long f(void *a,void *b,void *c,void *d,void *e) { return rd(0xc6,a,b,c,d,e); }",
        {0x12565a: "rd"}, True,
    ),
    0x11b1df: (
        "read_fd_c7_3args",
        "extern long rd(long,...);\n"
        "__attribute__((optimize(\"no-optimize-sibling-calls\")))\n"
        "long f(void *a,unsigned long b,unsigned long c) { return rd(0xc7,a,b,c); }",
        {0x12565a: "rd"}, True,
    ),
    0x11b1fb: (
        "read_fd_c8",
        "extern long rd(long,...);\n"
        "__attribute__((optimize(\"no-optimize-sibling-calls\")))\n"
        "long f(void *b,unsigned long n) { return rd(0xc8,b,n); }",
        {0x12565a: "rd"}, True,
    ),
    0x11b214: (
        "read_fd_c9",
        "extern long rd(long,...);\n"
        "__attribute__((optimize(\"no-optimize-sibling-calls\")))\n"
        "long f(void *b,unsigned long n) { return rd(0xc9,b,n); }",
        {0x12565a: "rd"}, True,
    ),
    0x11b22d: (
        "read_fd_c8_pair",
        "extern long rd(long,...);\n"
        "__attribute__((optimize(\"no-optimize-sibling-calls\")))\n"
        "long f(long a,long b) { long s[2] = {a,b}; return rd(0xc8,7,s); }",
        {0x12565a: "rd"}, True,
    ),
    0x11c004: (
        "read_fd_24f_int",
        "extern long rd(long,...);\n"
        "__attribute__((optimize(\"no-optimize-sibling-calls\")))\n"
        "long f(int a,long b,long c) { return rd(0x24f,a,b,c); }",
        {0x12565a: "rd"}, True,
    ),
    0x11c01f: (
        "read_fd_252_zeros",
        "extern long rd(long,...);\n"
        "__attribute__((optimize(\"no-optimize-sibling-calls\")))\n"
        "long f(void *a,unsigned long b) { return rd(0x252,a,0,b,0); }",
        {0x12565a: "rd"}, True,
    ),
    0x11c054: (
        "read_fd_bc",
        "extern long rd(long,...);\n"
        "__attribute__((optimize(\"no-optimize-sibling-calls\")))\n"
        "long f(void *b,unsigned long n) { return rd(0xbc,b,n); }",
        {0x12565a: "rd"}, True,
    ),
    0x11c06d: (
        "read_fd_f_int",
        "extern long rd(long,...);\n"
        "__attribute__((optimize(\"no-optimize-sibling-calls\")))\n"
        "long f(void *a,int b) { return rd(0xf,a,b); }",
        {0x12565a: "rd"}, True,
    ),
    0x1950f9: (
        "read2_fd_c8",
        "extern long rd(long,...);\n"
        "__attribute__((optimize(\"no-optimize-sibling-calls\")))\n"
        "long f(void *b,unsigned long n) { return rd(0xc8,b,n); }",
        {0x19609c: "rd"}, True,
    ),
    0x195112: (
        "read2_fd_1f4",
        "extern long rd(long,...);\n"
        "__attribute__((optimize(\"no-optimize-sibling-calls\")))\n"
        "long f(void *b,unsigned long n) { return rd(0x1f4,b,n); }",
        {0x19609c: "rd"}, True,
    ),
    0x1955f8: (
        "read2_fd_24f_int",
        "extern long rd(long,...);\n"
        "__attribute__((optimize(\"no-optimize-sibling-calls\")))\n"
        "long f(int a,long b,long c) { return rd(0x24f,a,b,c); }",
        {0x19609c: "rd"}, True,
    ),
    0x195613: (
        "read2_fd_252_zeros",
        "extern long rd(long,...);\n"
        "__attribute__((optimize(\"no-optimize-sibling-calls\")))\n"
        "long f(void *a,unsigned long b) { return rd(0x252,a,0,b,0); }",
        {0x19609c: "rd"}, True,
    ),
    # The syscall wrappers below were built at -O2 and are 1-byte aligned, so
    # they use sub rsp,8 rather than push rax. The function attributes select
    # that codegen without changing the global -Os flags.
    0x191fe4: (
        "rd_c8_o2",
        "extern void rd(long,...);\n"
        "__attribute__((optimize(\"O2\",\"no-optimize-sibling-calls\"),aligned(1)))\n"
        "void f(void *b,unsigned long n) { rd(0xc8,b,n); }",
        {0x192e0b: "rd"}, True,
    ),
    0x1921d4: (
        "rd_24f_o2",
        "extern void rd(long,...);\n"
        "__attribute__((optimize(\"O2\",\"no-optimize-sibling-calls\"),aligned(1)))\n"
        "void f(int a,long b,long c) { rd(0x24f,a,b,c); }",
        {0x192e0b: "rd"}, True,
    ),
    0x1921fc: (
        "rd_252_o2",
        "extern void rd(long,...);\n"
        "__attribute__((optimize(\"O2\",\"no-optimize-sibling-calls\"),aligned(1)))\n"
        "void f(void *a,unsigned long b) { rd(0x252,a,0,b,0); }",
        {0x192e0b: "rd"}, True,
    ),
    0x197fe4: (
        "rd_c5_o2",
        "extern void rd(long,...);\n"
        "__attribute__((optimize(\"O2\",\"no-optimize-sibling-calls\"),aligned(1)))\n"
        "void f(void *b,unsigned long n) { rd(0xc5,b,n); }",
        {0x198884: "rd"}, True,
    ),
    0x198004: (
        "rd_c7_o2",
        "extern void rd(long,...);\n"
        "__attribute__((optimize(\"O2\",\"no-optimize-sibling-calls\"),aligned(1)))\n"
        "void f(void *a,unsigned long b,unsigned long c) { rd(0xc7,a,b,c); }",
        {0x198884: "rd"}, True,
    ),
    0x198034: (
        "rd_c8_o2b",
        "extern void rd(long,...);\n"
        "__attribute__((optimize(\"O2\",\"no-optimize-sibling-calls\"),aligned(1)))\n"
        "void f(void *b,unsigned long n) { rd(0xc8,b,n); }",
        {0x198884: "rd"}, True,
    ),
    0x198704: (
        "rd_5_int2_o2",
        "extern void rd(long,...);\n"
        "__attribute__((optimize(\"O2\",\"no-optimize-sibling-calls\"),aligned(1)))\n"
        "void f(void *a,int b,int c) { rd(5,a,b,c); }",
        {0x198884: "rd"}, True,
    ),
    0x198724: (
        "rd_6_int_o2",
        "extern void rd(long,...);\n"
        "__attribute__((optimize(\"O2\",\"no-optimize-sibling-calls\"),aligned(1)))\n"
        "void f(int a) { rd(6,a); }",
        {0x198884: "rd"}, True,
    ),
    0x198744: (
        "rd_a_ptr_o2",
        "extern void rd(long,...);\n"
        "__attribute__((optimize(\"O2\",\"no-optimize-sibling-calls\"),aligned(1)))\n"
        "void f(void *a) { rd(0xa,a); }",
        {0x198884: "rd"}, True,
    ),
    0x114d8a: (
        "rd_flag_global",
        "extern unsigned char flag;\n"
        "extern int idx;\n"
        "extern void *ptr;\n"
        "extern void rd(long,void*,void*,unsigned long,unsigned long);\n"
        "int f(void) { char c=flag; rd(idx,ptr,&c,1,1); return 1; }",
        {0x18a2a0: "flag", 0x189d68: "idx", 0x189d38: "ptr", 0x11b1bb: "rd"},
        True,
    ),
    0x127fdc: (
        "two_string_calls",
        "extern char s1[],s2[],s3[],s4[];\n"
        "extern void h(void*,char*,char*);\n"
        "void f(void *a) { h(a,s2,s1); h(a,s4,s3); }",
        {0x185656: "s1", 0x185657: "s2", 0x188ca0: "s3", 0x188ca1: "s4",
         0x127ef8: "h"}, True,
    ),
    0x12e454: (
        "stack_long_forward",
        "extern void h(void*,void*,void*,unsigned long,unsigned long,int);\n"
        "void f(void *a,void *b,long c,int d) { long x=c; h(a,b,&x,0,0,d); }",
        {0x12d93f: "h"}, True,
    ),
    0x1032f2: (
        "unprototyped_pair",
        "extern void h(),g();\n"
        "void f(void) { h(); g(); }",
        {0x102eee: "h", 0x103078: "g"}, True,
    ),
    0x134971: (
        "eight_arg_forward",
        "extern void h(long,long,long,long,long,long,long,long);\n"
        "void f(long a,long b,long c,long d,long e,long f,long g) {\n"
        "    h(a,b,c,d,e,f,g,0);\n"
        "}",
        {0x1345c0: "h"}, True,
    ),
    0x12779d: (
        "indirect_out_int_size4",
        "extern int (*h)(char*,int*,long*,long,long);\n"
        "extern char str[];\n"
        "int f(void) { int x; long n=4; h(str,&x,&n,0,0); return x; }",
        {0x188c7b: "str", 0x18a910: "h"}, True,
    ),
    0x1277d3: (
        "indirect_out_int_size4b",
        "extern int (*h)(char*,int*,long*,long,long);\n"
        "extern char str[];\n"
        "int f(void) { int x; long n=4; h(str,&x,&n,0,0); return x; }",
        {0x188c8f: "str", 0x18a910: "h"}, True,
    ),
    0x118f40: (
        "init_then_hook16",
        "extern void init(void*);\n"
        "extern void (*hook)(void*,void*);\n"
        "void f(void *o) { init(o); hook(*(void**)((char*)o+8),*(void**)((char*)o+0x10)); }",
        {0x118e3c: "init", 0x18a8f0: "hook"}, True,
    ),
    0x11f5f6: (
        "init_then_hook16b",
        "extern void init(void*);\n"
        "extern void (*hook)(void*,void*);\n"
        "void f(void *o) { init(o); hook(*(void**)((char*)o+8),*(void**)((char*)o+0x10)); }",
        {0x11f5bc: "init", 0x18a8f0: "hook"}, True,
    ),
    0x11bf8b: (
        "hook_field_then_self",
        "extern void (*h)(void*);\n"
        "void f(void *o) { h(*(void**)((char*)o+8)); h(o); }",
        {0x18a690: "h"}, True,
    ),
    0x113c33: (
        "clear_word_then_forward",
        "extern unsigned short g;\n"
        "extern unsigned short h();\n"
        "extern void j(unsigned);\n"
        "void f(void) { g=0; j(h()); }",
        {0x19c728: "g", 0x113620: "h", 0x113720: "j"}, True,
    ),
    0x11a93a: (
        "bool_from_indirect3",
        "extern int (*h)(void*,char*,long);\n"
        "extern char str[];\n"
        "_Bool f(void *a) { return h(a,str,3)!=0; }",
        {0x18591c: "str", 0x18a630: "h"}, True,
    ),
    0x118f5c: (
        "global_from_indirect4",
        "extern int (*h)(char*,long,long,long);\n"
        "extern int flag;\n"
        "extern char str[];\n"
        "int f(void) { return flag=h(str,2,2,0); }",
        {0x1854d8: "str", 0x18a778: "h", 0x189728: "flag"}, True,
    ),
    0x1031af: (
        "lookup_string_pair_shift",
        "extern void *lookup(char*);\n"
        "extern void h(void*,void*,unsigned long);\n"
        "extern char s1[],s2[];\n"
        "void f(void) { h(lookup(s1),s2,(unsigned long)0x4d<<29); }",
        {0x19ad94: "s1", 0x113ee8: "s2", 0x103965: "lookup", 0x1050a9: "h"},
        True,
    ),
    0x1032c4: (
        "lookup_global_zero_pair",
        "extern void *lookup(char*);\n"
        "extern void h(void*,void*,long,long,long);\n"
        "extern char s1[],s2[];\n"
        "extern int n;\n"
        "void f(void) { void *p=lookup(s1); h(p,s2,n,0,0); }",
        {0x19ae4a: "s1", 0x1992ec: "s2", 0x19a4fc: "n",
         0x103965: "lookup", 0x104a69: "h"}, True,
    ),
    0x10325a: (
        "lookup_global_shift4d",
        "extern void *lookup(char*);\n"
        "extern void h(void*,void*,long,long,long);\n"
        "extern char s1[],s2[];\n"
        "extern int n;\n"
        "void f(void) { void *p=lookup(s1); h(p,s2,n,(unsigned long)0x4d<<29,0); }",
        {0x19ae4a: "s1", 0x18c184: "s2", 0x193e44: "n",
         0x103965: "lookup", 0x104a69: "h"}, True,
    ),
    0x10328f: (
        "lookup_global_shift9b",
        "extern void *lookup(char*);\n"
        "extern void h(void*,void*,long,long,long);\n"
        "extern char s1[],s2[];\n"
        "extern int n;\n"
        "void f(void) { void *p=lookup(s1); h(p,s2,n,(unsigned long)0x9b<<28,0); }",
        {0x19ae4a: "s1", 0x196a94: "s2", 0x1992e8: "n",
         0x103965: "lookup", 0x104a69: "h"}, True,
    ),
    0x113eb1: (
        "tail_arg_global",
        "extern long g;\n"
        "extern void (*h)(long,long);\n"
        "void f(long a) { h(a,g); }",
        {0x19c7a8: "g", 0x19c978: "h"}, True,
    ),
    0x12a4ae: (
        "tail_product",
        "extern void (*h)(long);\n"
        "void f(long a,long b,long c) { h(b*c); }",
        {0x18a698: "h"}, True,
    ),
    0x125b58: (
        "tail_const14_string",
        "extern void (*h)(long,char*);\n"
        "extern char s[];\n"
        "void f(void) { h(14,s); }",
        {0x1e4be8: "s", 0x18a6f8: "h"}, True,
    ),
    0x11e7a6: (
        "tail_global_arg_int",
        "extern long g;\n"
        "extern void (*h)(long,void*,long);\n"
        "void f(void *a,int b) { h(g,a,b); }",
        {0x18a9d0: "g", 0x18a440: "h"}, True,
    ),
    0x1309e2: (
        "zero_guard_tail70",
        "extern void (*h)(void*,long,long);\n"
        "void f(void *p) { if(p) h(p,0,0x70); }",
        {0x18a650: "h"}, True,
    ),
    0x113e99: (
        "tail_arg_zext_global",
        "extern long g;\n"
        "extern void (*h)(unsigned long,long,long);\n"
        "void f(unsigned a) { h(a,g,2); }",
        {0x19c7a8: "g", 0x19c988: "h"}, True,
    ),
    0x11e56c: (
        "null_then_tail_ptr",
        "extern long g;\n"
        "extern void *(*h)(long,void*);\n"
        "void *f(void *p) { if(!p) return 0; return h(g,p); }",
        {0x18a9d0: "g", 0x18a450: "h"}, True,
    ),
    0x11c095: (
        "null_guard_tail_void",
        "extern void (*h)(void*);\n"
        "void f(void *p) { if(p) h(p); }",
        {0x18a690: "h"}, True,
    ),
    0x11eba0: (
        "null_guard_tail_ptr",
        "extern void *(*h)(void*);\n"
        "void *f(void *p) { if(!p) return 0; return h(p); }",
        {0x18a3b8: "h"}, True,
    ),
    0x118f82: (
        "nonnegative_global_indirect",
        "extern int g;\n"
        "extern void (*h)(int);\n"
        "void f(void) { int x=g; if(x>=0) h(x); }",
        {0x189728: "g", 0x18a770: "h"}, True,
    ),
    0x129788: (
        "null_guard_tail_no_cet",
        "extern void (*h)(void*);\n"
        "void f(void *p) { if(p) h(p); }",
        {0x18a690: "h"}, False,
    ),
    0x113e77: (
        "page_round_global_tail",
        "extern void **g;\n"
        "extern void (*h)(void*,unsigned long);\n"
        "void f(void *p) { h(*g,((unsigned long)p+0x3fff)&~0x3fffUL); }",
        {0x19c7a0: "g", 0x19c958: "h"}, True,
    ),
    0x11a7b6: (
        "five_arg_string_tail",
        "extern void (*h)();\n"
        "extern char s1[],s2[];\n"
        "void f(void *a,void *b) { h(b,0x100,s2,s1,a); }",
        {0x1858d8: "s1", 0x184fc6: "s2", 0x18a668: "h"}, True,
    ),
    0x11d276: (
        "indirect_then_field_tail",
        "extern long h(int,int,int);\n"
        "extern void g(void*,char*,long);\n"
        "extern char s[];\n"
        "void f(void **a,int b,int c,int d) { long x=h(b,c,d); g(*a,s,x); }",
        {0x1263da: "h", 0x188a1d: "s", 0x138305: "g"}, True,
    ),
    0x128f2f: (
        "init_then_offset_tail",
        "extern void h(void*);\n"
        "extern void (*g)(void*,void*,long);\n"
        "void f(void *a,void *b,void *c) { h(a); g((char*)a+0xf0,c,16); }",
        {0x128a8e: "h", 0x18a658: "g"}, True,
    ),
    0x1039d0: (
        "node_list_find_key",
        "struct node { struct node *next; char pad[0xa8]; int key; };\n"
        "extern struct node *g;\n"
        "struct node *f(int key) { struct node *p=g->next;\n"
        "  while(p->key!=key){ p=p->next; if(!p) break; } return p; }",
        {0x19c788: "g"}, True,
    ),
    0x119a2a: (
        "nested_two_string_call",
        "extern void *h(char*,char*);\n"
        "extern void g(void*);\n"
        "extern char s1[],s2[];\n"
        "void f(void) { g(h(s1,s2)); }",
        {0x185743: "s1", 0x185718: "s2", 0x126ffe: "h", 0x127450: "g"}, True,
    ),
    0x118af8: (
        "store_then_indirect_pair",
        "extern void (*h)(void*,int,int),(*g)(void*,void*,int);\n"
        "void f(char *a,void *b,long c) { *(long*)(a+0x2e)=c; h(b,0xe,7); g(b,a+0x28,0xe); }",
        {0x18a900: "h", 0x18a658: "g"}, True,
    ),
    0x118b32: (
        "store_expression_then_indirect_pair",
        "extern void (*h)(void*,int,int),(*g)(void*,void*,int);\n"
        "void f(char *a,void *b,int c) { *(int*)(a+0x37)=c-5-(int)b; h(b,5,7); g(b,a+0x36,5); }",
        {0x18a900: "h", 0x18a658: "g"}, True,
    ),
    0x102410: (
        "array_slot_init",
        "struct item{int id;char p[4];void*ptr;char q[0x1c];int flag;};\n"
        "extern char *base;\n"
        "extern void (*memset_)(void*,int,long);\n"
        "void f(unsigned i,void *p,int v) { struct item *x=(void*)(base+(long)i*0x30);\n"
        "  memset_(x,0,0x30); x->id=v; x->ptr=p; x->flag=1; }",
        {0x19c780: "base", 0x19c968: "memset_"}, True,
    ),
    0x114e0a: (
        "byte_append_forwarder",
        "extern char *g;\n"
        "extern int idx;\n"
        "extern void h(long,char*,char*,int,int);\n"
        "long f(unsigned char a,unsigned char b) { char t=b; h(idx,g+a+1,&t,1,1); return 1; }",
        {0x189d38: "g", 0x189d68: "idx", 0x11b1bb: "h"}, True,
    ),
    0x11dc18: (
        "alloc_init_forward",
        "struct obj { int kind; char pad[0xc]; char live; char pad2[7]; void *p18,*p20,*p28; };\n"
        "extern void *malloc_(long);\n"
        "extern void *g;\n"
        "extern void *h(void*,void*,void*);\n"
        "void *f(void*a,void*b,void*c,void*d) { struct obj *p=malloc_(0x30);\n"
        "  p->kind=0; p->live=1; p->p18=c; p->p20=d; p->p28=b; return h(g,a,p); }",
        {0x11c085: "malloc_", 0x18a948: "g", 0x11bd1f: "h"}, False,
    ),
    # Linked-list lookup, switch dispatch, and null-guarded helpers.
    0x100384: (
        "list_find",
        "extern void *gp;\n"
        "void *f(void *x) { if (!x) return 0; void *n = *(void **)gp;\n"
        "  while (n) { if (*(void **)((char *)n + 0x20) == x) break; n = *(void **)n; }\n"
        "  return n; }",
        {0x19c758: "gp"},
        False,
    ),
    0x118dd0: (
        "switch_state2",
        "extern int h0(void), h1(void);\n"
        "int f(int *p) { switch (*p) { case 0: return h0(); case 1: return h1(); default: return 0; } }",
        {0x118b70: "h0", 0x118c68: "h1"},
        True,
    ),
    0x1205ba: (
        "null_guard2",
        "extern long g(void *,unsigned long);\n"
        "long f(void *p,unsigned long n) { if (!p || !n) return 1; return g(p,n); }",
        {0x1204ae: "g"},
        True,
    ),
    0x1206a6: (
        "null_guard_byte",
        "extern void g(void *,unsigned char);\n"
        "void f(void *p,unsigned char n) { if (p) g(p,n); }",
        {0x1205d4: "g"},
        True,
    ),
    0x129a61: (
        "count_ptrs_18",
        "unsigned long f(char *p) { unsigned long i = 0;\n"
        "  unsigned long *a = *(unsigned long **)(p + 0x18);\n"
        "  while (a[i]) i++; return i; }",
        {},
        True,
    ),
    0x129a94: (
        "count_ptrs_10",
        "unsigned long f(char *p) { unsigned long i = 0;\n"
        "  unsigned long *a = *(unsigned long **)(p + 0x10);\n"
        "  while (a[i]) i++; return i; }",
        {},
        True,
    ),
    # More tail adapters recovered from single-tail-jump bodies.
    0x1190ee: (
        "store_then_tail",
        "extern unsigned char gb;\nextern long g(void);\n"
        "long f(void) { gb = 0; return g(); }",
        {0x118f82: "g", 0x18972c: "gb"},
        True,
    ),
    0x11d374: (
        "tail_global_fields",
        "extern void *gp; extern char str[];\n"
        "extern long g(void *,void *,void *,char *);\n"
        "long f(char *p) { return g(gp,*(void **)(p + 0x38),*(void **)p,str); }",
        {0x138d61: "g", 0x18a9c0: "gp", 0x185569: "str"},
        True,
    ),
    0x127450: (
        "tail_string_a",
        "extern char str[];\nextern long g(long,char *);\n"
        "long f(long a) { return g(a,str); }",
        {0x1273c4: "g", 0x188e82: "str"},
        True,
    ),
    0x1274ec: (
        "tail_string_b",
        "extern char str[];\nextern long g(long,char *);\n"
        "long f(long a) { return g(a,str); }",
        {0x127460: "g", 0x188e82: "str"},
        True,
    ),
    0x12e94d: (
        "tail_const4",
        "extern long g(long,long,long,long,long,long);\n"
        "long f(long a,long b) { return g(a,b,8,15,9,0); }",
        {0x12e858: "g"},
        True,
    ),
    0x133f6c: (
        "tail_one2b",
        "extern long g(long,long);\n"
        "long f(long x) { return g(x,1); }",
        {0x12bbc5: "g"},
        True,
    ),
    0x1921c4: (
        "tail_const2c",
        "extern long g(long,long);\n"
        "long f(void) { return g(3,0); }",
        {0x191fe4: "g"},
        True,
    ),
    0x1986c4: (
        "tail_vararg3",
        "extern long g(long,...);\n"
        "long f(int a,long b,long c) { return g(3,a,b,c); }",
        {0x198884: "g"},
        True,
    ),
    0x1986e4: (
        "tail_vararg4",
        "extern long g(long,...);\n"
        "long f(int a,long b,long c) { return g(4,a,b,c); }",
        {0x198884: "g"},
        True,
    ),
    # Indirect dispatchers: move the call target into rax and tail-jump.
    0x122ec2: (
        "dispatch2",
        "void f(void (*fn)(void *,void *), void *a, void *b) "
        "{ fn(a,b); }",
        {},
        False,
    ),
    0x122f14: (
        "dispatch3",
        "void f(void (*fn)(void *,void *,void *), void *a, void *b, "
        "void *c) { fn(a,b,c); }",
        {},
        False,
    ),
    # Guarded six-argument forwarder; the last argument is a 32-bit field.
    0x1022b5: (
        "guard_forward6",
        "extern long h(long,long,long,long,long,int);\n"
        "long f(long a,long *p) { if (!a) return 0; "
        "return h(a,p[0],p[2],p[1],0,*(int *)(p + 3)); }",
        {0x103c33: "h"},
        True,
    ),
    # Locked map range operation through three GOT-indirect entry points.
    0x103e16: (
        "locked_map3",
        "extern void (*h1)(long);\n"
        "extern int (*h2)(long,long,long);\n"
        "extern void (*h3)(long);\n"
        "int f(long a,long b,long c) { long s = *(long *)(a + 0x168); "
        "h1(s); int r = h2(s,b,((c + 0x3fff) & ~0x3fffUL) + b); "
        "h3(s); return r; }",
        {0x19c8e8: "h1", 0x19c908: "h2", 0x19c8e0: "h3"},
        True,
    ),
    # Same map operation with a retry that tail-calls the GOT slot.
    0x103e75: (
        "locked_map_retry",
        "extern int (*h)(long,long,long,unsigned,int);\n"
        "void f(long a,long b,long c,unsigned d) { "
        "long s = *(long *)(a + 0x168); "
        "long e = ((c + 0x3fff) & ~0x3fffUL) + b; "
        "if (h(s,b,e,d,1) == 0) h(s,b,e,d,0); }",
        {0x19c900: "h"},
        True,
    ),
    # Guarded three-stage map lookup through GOT-indirect entry points.
    0x10232f: (
        "guard_map3",
        "extern void *(*h0)(void);\nextern long h1(long);\n"
        "extern int h2(long,long,int);\n"
        "long f(long a) { if (!h0()) return 1; "
        "if (!*(long *)(a + 0x20)) return 1; "
        "long x = h1(a); if (!x) return 1; "
        "int r = h2(x,*(long *)(a + 0x20),0); "
        "*(long *)(a + 0x28) = (long)r; return 0; }",
        {0x19c950: "h0", 0x103965: "h1", 0x1046d5: "h2"},
        True,
    ),
    # One-shot flag clear with sentinel return.
    0x195318: (
        "flag_sentinel",
        "extern char g;\n"
        "int f(int a) { if (g && a == -1) { g = 0; return 0x7fffffff; } "
        "return -1; }",
        {0x196a8c: "g"},
        True,
    ),
    # LSTAR MSR read with the kernel-base bias.
    0x113604: (
        "rdmsr_lstar",
        "unsigned long f(void) { unsigned lo, hi; "
        "__asm__ volatile(\"rdmsr\" : \"=a\"(lo), \"=d\"(hi) "
        ": \"c\"(0xc0000082)); "
        "return (((unsigned long)hi << 32) | lo) - 0x1c0; }",
        {},
        True,
    ),
    # Guarded three-level dereference forwarding to a tail call.
    0x1385c9: (
        "guard_deref3",
        "extern void h(long,long *,long);\n"
        "void f(long *p,long a) { if (p && *p) { "
        "long x = *(long *)*p; if (x) h(x,p,a); } }",
        {0x13855f: "h"},
        True,
    ),
    # Float counter step with separate scale and bias globals.
    0x119118: (
        "float_counter",
        "extern float c1,c2;\n"
        "float f(int *p,char b) { float v = 0; "
        "if (b) { v = (float)*p * c1 + c2; (*p)++; } return v; }",
        {0x1856cc: "c1", 0x189744: "c2"},
        True,
    ),
    # Five-argument status call with a fifth-argument output pointer.
    0x1315c9: (
        "status_out5",
        "extern int h(long,long,long,long,int *);\n"
        "int f(long a,long b,long c,long d) { int x; "
        "if (h(a,b,c,d,&x)) return x; return -1; }",
        {0x131239: "h"},
        True,
    ),
    # Guarded three-level dereference with one extra forwarded argument.
    0x138534: (
        "guard_deref4",
        "extern void h(long,long *,long,long);\n"
        "void f(long *p,long a,long b) { if (p && *p) { "
        "long x = *(long *)*p; if (x) h(x,p,a,b); } }",
        {0x1381ec: "h"},
        True,
    ),
    0x138656: (
        "guard_deref4",
        "extern void h(long,long *,long,long);\n"
        "void f(long *p,long a,long b) { if (p && *p) { "
        "long x = *(long *)*p; if (x) h(x,p,a,b); } }",
        {0x1385f1: "h"},
        True,
    ),
    # Same guard chain with a byte-valued fourth argument.
    0x1386e0: (
        "guard_deref4b",
        "extern void h(long,long *,long,unsigned char);\n"
        "void f(long *p,long a,unsigned char b) { if (p && *p) { "
        "long x = *(long *)*p; if (x) h(x,p,a,b); } }",
        {0x138681: "h"},
        True,
    ),
    # Two allocations forming a 0x10-byte header plus 0xf0-byte body.
    0x195268: (
        "alloc_header_body",
        "extern void *(*alloc)(unsigned long);\n"
        "void **f(void) { void **p = alloc(0x10); "
        "*(unsigned *)(p + 1) = 0; *p = alloc(0xf0); return p; }",
        {0x196ab4: "alloc"},
        True,
    ),
    # Vector push_back for 24-byte elements: grow by ten, copy the string,
    # and allocate a 0xa0-byte payload.  The 0x19513c mirror is cloned.
    0x1179d0: (
        "vector_push24",
        "struct V { void *data; int count; };\n"
        "struct E { char *s; void *p; int z; };\n"
        "extern void *(*realloc_ptr)(void *, unsigned long);\n"
        "extern unsigned long (*strlen_ptr)(const char *);\n"
        "extern void *(*alloc_ptr)(unsigned long);\n"
        "extern char *(*strcpy_ptr)(char *, const char *);\n"
        "struct E *f(struct V *v, const char *s) {\n"
        " if (v->count % 10 == 0) v->data = realloc_ptr(v->data, "
        "(long)(v->count + 10) * 0x18);\n"
        " int idx = v->count; v->count = idx + 1;\n"
        " struct E *e = (struct E *)((char *)v->data + (long)idx * 0x18);\n"
        " e->z = 0; e->s = alloc_ptr(strlen_ptr(s) + 1);\n"
        " strcpy_ptr(e->s, s); e->p = alloc_ptr(0xa0); return e; }",
        {
            0x18a680: "realloc_ptr",
            0x18a628: "strlen_ptr",
            0x18a698: "alloc_ptr",
            0x18a620: "strcpy_ptr",
        },
        False,
    ),
    # Vector push_back for 16-byte elements: grow by ten, then copy two
    # strings.  The 0x1951c7 mirror is cloned with remapped call slots.
    0x117ae8: (
        "vector_push16",
        "struct V { void *pad; void *data; int count; };\n"
        "struct E { char *a; char *b; };\n"
        "extern void *(*realloc_ptr)(void *, unsigned long);\n"
        "extern unsigned long (*strlen_ptr)(const char *);\n"
        "extern void *(*alloc_ptr)(unsigned long);\n"
        "extern char *(*strcpy_ptr)(char *, const char *);\n"
        "void f(struct V *v, const char *s1, const char *s2) {\n"
        " if (v->count % 10 == 0) v->data = realloc_ptr(v->data, "
        "(long)(v->count + 10) << 4);\n"
        " int idx = v->count; v->count = idx + 1;\n"
        " struct E *e = (struct E *)((char *)v->data + (long)idx * 0x10);\n"
        " e->a = alloc_ptr(strlen_ptr(s1) + 1);\n"
        " e->b = alloc_ptr(strlen_ptr(s2) + 1);\n"
        " strcpy_ptr(e->a, s1); strcpy_ptr(e->b, s2); }",
        {
            0x18a680: "realloc_ptr",
            0x18a628: "strlen_ptr",
            0x18a698: "alloc_ptr",
            0x18a620: "strcpy_ptr",
        },
        False,
    ),
    # Bounded copy from a counted buffer; the null path returns the argument
    # in rax because the original has no explicit return statement there.
    0x129be9: (
        "bounded_memcpy",
        "struct B { void *p; unsigned long n; };\n"
        "extern void *(*memcpy_ptr)(void *, const void *, unsigned long);\n"
        "void *f(struct B *b, void *dst, unsigned long n) {\n"
        " if (b) { if (n > b->n) n = b->n;\n"
        " return memcpy_ptr(dst, b->p, n); } }",
        {0x18a658: "memcpy_ptr"},
        True,
    ),
    # Guard through a list header and its first node, then tail-call the
    # worker with the second node and the header.
    0x13850a: (
        "list_second_node",
        "struct N { struct N *next; };\n"
        "struct L { struct N *head; };\n"
        "extern void *target(struct N *, struct L *, void *);\n"
        "void *f(struct L *l, void *b) {\n"
        " if (!l) return 0; struct N *n = l->head;\n"
        " if (!n) return 0; n = n->next;\n"
        " if (!n) return 0; return target(n, l, b); }",
        {0x1384c3: "target"},
        True,
    ),
    # Same guard chain, void worker taking an extra integer.
    0x13876d: (
        "list_second_node_arg",
        "struct N { struct N *next; };\n"
        "struct L { struct N *head; };\n"
        "extern void target(struct N *, struct L *, void *, int);\n"
        "void f(struct L *l, void *b, int x) {\n"
        " if (!l) return; struct N *n = l->head;\n"
        " if (!n) return; n = n->next;\n"
        " if (!n) return; target(n, l, b, x); }",
        {0x13870b: "target"},
        True,
    ),
    # Temporarily clear CR0.WP, swap a dispatch-table slot to the local
    # trampoline, save the old slot, then restore write protection.
    0x1001dd: (
        "cr0_slot_patch",
        "extern unsigned char *g;\n"
        "extern void *saved;\n"
        "extern char handler[];\n"
        "static inline unsigned long read_cr0(void) {\n"
        " unsigned long v; __asm__ volatile(\"mov %%cr0,%0\" : \"=r\"(v));\n"
        " return v; }\n"
        "static inline void write_cr0(unsigned long v) {\n"
        " __asm__ volatile(\"mov %0,%%cr0\" :: \"r\"(v)); }\n"
        "int f(void) {\n"
        " unsigned long cr0 = read_cr0(); cr0 &= ~0x10000UL;\n"
        " write_cr0(cr0); unsigned char *p = g;\n"
        " void *old = *(void **)(p + 0x6ed8);\n"
        " *(void **)(p + 0x6ed8) = handler; saved = old;\n"
        " cr0 = read_cr0(); cr0 |= 0x10000UL; write_cr0(cr0);\n"
        " return 0; }",
        {
            0x19c780: "g",
            0x19c6c0: "saved",
            0x100005: "handler",
        },
        True,
    ),
    # Float scanline-opacity default from a four-entry mode table, then a
    # guarded list lookup.  Both paths return through xmm0.
    0x11a2d2: (
        "scanline_opacity",
        "extern float default_val;\n"
        "extern unsigned int mode;\n"
        "extern float table[];\n"
        "extern char str[];\n"
        "extern float target(long, long *, char *);\n"
        "float f(long *p) {\n"
        " float v = default_val; unsigned int m = mode;\n"
        " if (m - 2U < 4) v = table[m - 2U];\n"
        " if (p && *p) { long l = *(long *)*p;\n"
        "  if (l) return target(l, p, str); }\n"
        " return v; }",
        {
            0x1858cc: "default_val",
            0x18aa7c: "mode",
            0x182da8: "table",
            0x187eef: "str",
            0x13855f: "target",
        },
        True,
    ),
    # Pack a presence bitmask and three optional qwords into an unaligned
    # record starting at out+4; return the byte length written.
    0x12bdb6: (
        "pack_optional_qwords",
        "int f(unsigned int *out, unsigned long long *a,\n"
        "      unsigned long long *b, unsigned long long *c) {\n"
        " out[0] = 1;\n"
        " char *p = (char *)(out + 1);\n"
        " int len = 0;\n"
        " if (a) { *(unsigned long long *)p = *a; p += 8; len = 8; }\n"
        " if (b) { *(unsigned long long *)p = *b; p += 8; len += 8; }\n"
        " if (c) { *(unsigned long long *)p = *c; p += 8; len += 8; }\n"
        " *(char *)((char *)out + 2) = (char)len;\n"
        " *(char *)((char *)out + 3) = 0;\n"
        " return (int)(p - (char *)out); }",
        {},
        False,
    ),
    # Parse exactly eight decimal characters with an optional decimal point
    # into a float, dividing once per digit after the point.
    0x105f2a: (
        "parse_fixed_decimal",
        "extern const double c10;\n"
        "extern const float f10;\n"
        "float f(char *s) {\n"
        " float v = 0; int n = 0;\n"
        " for (int i = 0; i < 8; i++) {\n"
        "  if (s[i] == '.') n = 7 - i;\n"
        "  else v = v * c10 + (s[i] - '0');\n"
        " }\n"
        " while (n-- > 0) v /= f10;\n"
        " return v; }",
        {0x19afc8: "c10", 0x19afd0: "f10"},
        True,
    ),
    # Classify a small buffer as ELF, a MOV-prologue blob, a JMP thunk or
    # unknown.  A valid JMP displacement must be non-negative and in range.
    0x104a23: (
        "payload_classify",
        "int f(void *p, unsigned long n) {\n"
        " if (!p || n <= 4) return -1;\n"
        " unsigned int magic = *(unsigned int *)p;\n"
        " if (magic == 0x464c457fU) return 1;\n"
        " if (magic == 0xe5894855U) return 0;\n"
        " if (*(unsigned char *)p != 0xe9) return -1;\n"
        " int off = *(int *)((char *)p + 1) + 5;\n"
        " if (off < 0) return -1;\n"
        " return -(off > (int)n); }",
        {},
        True,
    ),
    # Nullable object teardown with an indirect two-argument callback.
    0x12d740: (
        "teardown_cb",
        "int f(long a) { if (!a) return -2; "
        "void *p = *(void **)(a + 0x38); "
        "if (p) { (*(void (**)(long,void *))(a + 0x48))"
        "(*(long *)(a + 0x50),p); *(long *)(a + 0x38) = 0; } "
        "return 0; }",
        {},
        True,
    ),
    # Two-stage lookup returning a field from the resolved object.
    0x11810b: (
        "lookup2_field",
        "extern long *h0(void);\nextern long *h1(long *,long);\n"
        "long f(long a,long b,long c) { long *p = h0(); "
        "if (!p) return 0; p = h1(p,c); if (!p) return 0; "
        "return *(long *)(p + 1); }",
        {0x117a5b: "h0", 0x117aa0: "h1"},
        True,
    ),
    # Failure path records state 0x18 before the common zero return.
    0x135123: (
        "state_guard",
        "extern long h(long,long,long);\n"
        "long f(long a,long b,long c) { if (!a) return 0; "
        "if (!*(long *)(a + 0x68) || !c || !*(long *)(a + 0x48)) "
        "{ *(unsigned *)(a + 0x1c) = 0x18; return 0; } "
        "return h(a,b,c); }",
        {0x134c41: "h"},
        True,
    ),
    # Two-call initializer storing results at +0x10 and +8.
    0x1288ac: (
        "init_two_calls",
        "extern long h0(long,long,char *);\nextern long h1(void);\n"
        "extern long g1,g2;\nextern char str[];\n"
        "void f(long *p) { *(long *)((char *)p + 0x10) = "
        "h0(g1,g2,str + 6); *(long *)((char *)p + 8) = h1(); }",
        {0x11e562: "h0", 0x11bfa7: "h1", 0x18a9b0: "g1",
         0x18a958: "g2", 0x188844: "str"},
        True,
    ),
    0x11b257: (
        "set_prop_wrap",
        "extern void *(*memsetp)(void*,int,unsigned long);\n"
        "extern void h(int,void*);\n"
        "void f(int x) { long buf; memsetp(&buf,0,8); buf=x; h(1,&buf); }",
        {0x18a650: "memsetp", 0x11b214: "h"},
        True,
    ),
    0x11b292: (
        "set_prop_wrap",
        "extern void *(*memsetp)(void*,int,unsigned long);\n"
        "extern void h(int,void*);\n"
        "void f(int x) { long buf; memsetp(&buf,0,8); buf=x; h(3,&buf); }",
        {0x18a650: "memsetp", 0x11b214: "h"},
        True,
    ),
    0x11b387: (
        "set_prop_wrap",
        "extern void *(*memsetp)(void*,int,unsigned long);\n"
        "extern void h(int,void*);\n"
        "void f(int x) { long buf; memsetp(&buf,0,8); buf=x; h(6,&buf); }",
        {0x18a650: "memsetp", 0x11b214: "h"},
        True,
    ),
    0x11b3c2: (
        "set_prop_wrap",
        "extern void *(*memsetp)(void*,int,unsigned long);\n"
        "extern void h(int,void*);\n"
        "void f(int x) { long buf; memsetp(&buf,0,8); buf=x; h(8,&buf); }",
        {0x18a650: "memsetp", 0x11b214: "h"},
        True,
    ),
    0x11b3fd: (
        "set_prop_wrap",
        "extern void *(*memsetp)(void*,int,unsigned long);\n"
        "extern void h(int,void*);\n"
        "void f(int x) { long buf; memsetp(&buf,0,8); buf=x; h(9,&buf); }",
        {0x18a650: "memsetp", 0x11b214: "h"},
        True,
    ),
    0x11b438: (
        "set_prop_wrap",
        "extern void *(*memsetp)(void*,int,unsigned long);\n"
        "extern void h(int,void*);\n"
        "void f(int x) { long buf; memsetp(&buf,0,8); buf=x; h(10,&buf); }",
        {0x18a650: "memsetp", 0x11b214: "h"},
        True,
    ),
    0x138095: (
        "guard_chain_dispatch",
        "extern void *(*a)(void*), *(*b)(void*), *(*c)(void*,void*);\n"
        "extern void *g;\n"
        "void *f(void*p){void*x;void*y;void*z;if(!p)return 0;x=*(void**)p;if(!x)return 0;"
        "y=*(void**)x;if(!y)return 0;y=a(y);if(!y)return 0;z=b(y);if(!z)return 0;"
        "z=c(g,z);if(!z)return 0;return ((void*(*)(void*))z)(p);}"
,
        {0x18a4a0: "a", 0x18a490: "b", 0x18a4c8: "c", 0x18a9d0: "g"},
        True,
    ),
    0x1380ed: (
        "guard_chain_dispatch",
        "extern void *(*a)(void*), *(*b)(void*), *(*c)(void*,void*);\n"
        "extern void *g;\n"
        "void *f(void*p){void*x;void*y;void*z;if(!p)return 0;x=*(void**)p;if(!x)return 0;"
        "y=*(void**)x;if(!y)return 0;y=a(y);if(!y)return 0;z=b(y);if(!z)return 0;"
        "z=c(g,z);if(!z)return 0;return ((void*(*)(void*))z)(p);}"
,
        {0x18a4a0: "a", 0x18a490: "b", 0x18a4c8: "c", 0x18a9d0: "g"},
        True,
    ),
    0x138251: (
        "guard_chain_dispatch",
        "extern void *(*a)(void*), *(*b)(void*), *(*c)(void*,void*);\n"
        "extern void *g;\n"
        "void *f(void*p){void*x;void*y;void*z;if(!p)return 0;x=*(void**)p;if(!x)return 0;"
        "y=*(void**)x;if(!y)return 0;y=a(y);if(!y)return 0;z=b(y);if(!z)return 0;"
        "z=c(g,z);if(!z)return 0;return ((void*(*)(void*))z)(p);}"
,
        {0x18a4a0: "a", 0x18a490: "b", 0x18a4c8: "c", 0x18a9d0: "g"},
        True,
    ),
    0x1383dc: (
        "guard_chain_dispatch",
        "extern void *(*a)(void*), *(*b)(void*), *(*c)(void*,void*);\n"
        "extern void *g;\n"
        "void *f(void*p){void*x;void*y;void*z;if(!p)return 0;x=*(void**)p;if(!x)return 0;"
        "y=*(void**)x;if(!y)return 0;y=a(y);if(!y)return 0;z=b(y);if(!z)return 0;"
        "z=c(g,z);if(!z)return 0;return ((void*(*)(void*))z)(p);}"
,
        {0x18a4a0: "a", 0x18a490: "b", 0x18a4c8: "c", 0x18a9d0: "g"},
        True,
    ),
    0x1382a9: (
        "guard_chain_dispatch_f",
        "extern void *(*a)(void*), *(*b)(void*), *(*c)(void*,void*);\n"
        "extern void *g;\n"
        "float f(void*p){void*x;void*y;void*z;if(!p)return 0.0f;x=*(void**)p;if(!x)return 0;"
        "y=*(void**)x;if(!y)return 0;y=a(y);if(!y)return 0;z=b(y);if(!z)return 0;"
        "z=c(g,z);if(!z)return 0;return ((float(*)(void*))z)(p);}"
,
        {0x18a4a0: "a", 0x18a490: "b", 0x18a4c8: "c", 0x18a9d0: "g"},
        True,
    ),
    0x11db07: (
        "alloc_register",
        "extern void *alloc(unsigned long);\n"
        "extern void *g;\n"
        "extern void reg(void*,void*,void*);\n"
        "struct S { int x; void *b; char flag; char pad[7]; void *e; void *fp; void *d; };\n"
        "void f(void*a,void*b,int c,void*d,void*e,void*fp){struct S*s=alloc(0x30);"
        "s->b=b;s->x=c;s->flag=1;s->e=e;s->fp=fp;s->d=d;reg(g,a,s);}"
,
        {0x11c085: "alloc", 0x18a948: "g", 0x11bd1f: "reg"},
        False,
    ),
    0x11db62: (
        "alloc_register",
        "extern void *alloc(unsigned long);\n"
        "extern void *g;\n"
        "extern void reg(void*,void*,void*);\n"
        "struct S { int x; void *b; char flag; char pad[7]; void *e; void *fp; void *d; };\n"
        "void f(void*a,void*b,int c,void*d,void*e,void*fp){struct S*s=alloc(0x30);"
        "s->b=b;s->x=c;s->flag=1;s->e=e;s->fp=fp;s->d=d;reg(g,a,s);}"
,
        {0x11c085: "alloc", 0x18a948: "g", 0x11bd1f: "reg"},
        False,
    ),
    0x11dbbd: (
        "alloc_register",
        "extern void *alloc(unsigned long);\n"
        "extern void *g;\n"
        "extern void reg(void*,void*,void*);\n"
        "struct S { int x; void *b; char flag; char pad[7]; void *e; void *fp; void *d; };\n"
        "void f(void*a,void*b,int c,void*d,void*e,void*fp){struct S*s=alloc(0x30);"
        "s->b=b;s->x=c;s->flag=1;s->e=e;s->fp=fp;s->d=d;reg(g,a,s);}"
,
        {0x11c085: "alloc", 0x18a948: "g", 0x11bd1f: "reg"},
        False,
    ),
    0x11d8a6: (
        "setting_sync_tail",
        "extern int get(unsigned char);\n"
        "extern void notify(char*);\n"
        "extern void next(void*,void*,void*);\n"
        "extern unsigned char g; extern char s[];\n"
        "void f(void*a,void*b,void*c){int v=get(g);int y=g;"
        "if(v!=y){g=v!=0;notify(s);}next(a,b,c);}"
,
        {0x11b438: "get", 0x18aa8c: "g", 0x1868a3: "s",
         0x1272e0: "notify", 0x122ca8: "next"},
        True,
    ),
    0x11d8f7: (
        "setting_sync_tail",
        "extern int get(unsigned char);\n"
        "extern void notify(char*);\n"
        "extern void next(void*,void*,void*);\n"
        "extern unsigned char g; extern char s[];\n"
        "void f(void*a,void*b,void*c){int v=get(g);int y=g;"
        "if(v!=y){g=v!=0;notify(s);}next(a,b,c);}"
,
        {0x11b3c2: "get", 0x18aa81: "g", 0x1868ce: "s",
         0x1272e0: "notify", 0x122ca8: "next"},
        True,
    ),
    0x11d948: (
        "setting_sync_tail",
        "extern int get(unsigned char);\n"
        "extern void notify(char*);\n"
        "extern void next(void*,void*,void*);\n"
        "extern unsigned char g; extern char s[];\n"
        "void f(void*a,void*b,void*c){int v=get(g);int y=g;"
        "if(v!=y){g=v!=0;notify(s);}next(a,b,c);}"
,
        {0x11b387: "get", 0x18aa80: "g", 0x1868fc: "s",
         0x1272e0: "notify", 0x122ca8: "next"},
        True,
    ),
    0x138934: (
        "overlay_stat_update",
        "extern float getf(int*,unsigned char);\n"
        "extern void *fmt(char*,int,...);\n"
        "extern void set(char*,char*,int,float,float);\n"
        "extern unsigned char enabled,value,override_flag,override_val;\n"
        "extern char fmtstr[],tag[]; extern int temp;\n"
        "void f(int*ctx){if(!enabled)return;unsigned char v=override_flag;"
        "if(v)v=override_val;value=v;float x=getf(ctx,v);"
        "void*s=fmt(fmtstr,temp);set(tag,s,value,x,0.0f);}"
,
        {0x119118: "getf", 0x11e5a2: "fmt", 0x119392: "set",
         0x18a2eb: "enabled", 0x18a2e4: "value", 0x18aa67: "override_flag",
         0x18aa6e: "override_val", 0x1855e2: "fmtstr", 0x185551: "tag",
         0x1e4d48: "temp"},
        True,
    ),
    0x1389a4: (
        "overlay_stat_update",
        "extern float getf(int*,unsigned char);\n"
        "extern void *fmt(char*,int,...);\n"
        "extern void set(char*,char*,int,float,float);\n"
        "extern unsigned char enabled,value,override_flag,override_val;\n"
        "extern char fmtstr[],tag[]; extern int temp;\n"
        "void f(int*ctx){if(!enabled)return;unsigned char v=override_flag;"
        "if(v)v=override_val;value=v;float x=getf(ctx,v);"
        "void*s=fmt(fmtstr,temp);set(tag,s,value,x,0.0f);}"
,
        {0x119118: "getf", 0x11e5a2: "fmt", 0x119392: "set",
         0x18a2eb: "enabled", 0x18a2e5: "value", 0x18aa67: "override_flag",
         0x18aa6d: "override_val", 0x1855f3: "fmtstr", 0x185548: "tag",
         0x1e4d18: "temp"},
        True,
    ),
    0x138a14: (
        "overlay_stat_update",
        "extern float getf(int*,unsigned char);\n"
        "extern void *fmt(char*,int,...);\n"
        "extern void set(char*,char*,int,float,float);\n"
        "extern unsigned char enabled,value,override_flag,override_val;\n"
        "extern char fmtstr[],tag[]; extern int temp;\n"
        "void f(int*ctx){if(!enabled)return;unsigned char v=override_flag;"
        "if(v)v=override_val;value=v;float x=getf(ctx,v);"
        "void*s=fmt(fmtstr,temp);set(tag,s,value,x,0.0f);}"
,
        {0x119118: "getf", 0x11e5a2: "fmt", 0x119392: "set",
         0x18a2eb: "enabled", 0x18a2e6: "value", 0x18aa67: "override_flag",
         0x18aa6c: "override_val", 0x185604: "fmtstr", 0x18553f: "tag",
         0x1e4d1c: "temp"},
        True,
    ),
    0x10586a: (
        "syscall_wrapper_tls",
        "extern int (*fn)(void*,void*);\n"
        "struct S { long a; long b; long c; };\n"
        "static inline __attribute__((always_inline)) void *get_tp(void){"
        " void *p; __asm__ volatile(\"movq %%gs:0,%0\":\"=r\"(p)); return p; }\n"
        "int f(int a,void*b,int c,void*td){struct S s={(long)a,(long)b,(long)c};"
        "if(!td)td=get_tp();*(long*)((char*)td+0x398)=0;int r=fn(td,&s);"
        "if(r)return -r;return *(int*)((char*)td+0x398);}"
,
        {0x19c6f0: "fn"},
        True,
    ),
    0x1058c6: (
        "syscall_wrapper_tls",
        "extern int (*fn)(void*,void*);\n"
        "struct S { long a; long b; long c; };\n"
        "static inline __attribute__((always_inline)) void *get_tp(void){"
        " void *p; __asm__ volatile(\"movq %%gs:0,%0\":\"=r\"(p)); return p; }\n"
        "int f(int a,void*b,int c,void*td){struct S s={(long)a,(long)b,(long)c};"
        "if(!td)td=get_tp();*(long*)((char*)td+0x398)=0;int r=fn(td,&s);"
        "if(r)return -r;return *(int*)((char*)td+0x398);}"
,
        {0x19c718: "fn"},
        True,
    ),
    0x105922: (
        "syscall_wrapper_tls",
        "extern int (*fn)(void*,void*);\n"
        "struct S { long a; long b; long c; };\n"
        "static inline __attribute__((always_inline)) void *get_tp(void){"
        " void *p; __asm__ volatile(\"movq %%gs:0,%0\":\"=r\"(p)); return p; }\n"
        "int f(void*a,int b,int c,void*td){struct S s={(long)a,(long)b,(long)c};"
        "if(!td)td=get_tp();*(long*)((char*)td+0x398)=0;int r=fn(td,&s);"
        "if(r)return -r;return *(int*)((char*)td+0x398);}"
,
        {0x19c708: "fn"},
        True,
    ),
    0x13870b: (
        "void_guard_chain",
        "extern void *(*fn1)(void*,void*);\n"
        "extern void *(*fn2)(void*);\n"
        "extern void *(*fn3)(void*,void*);\n"
        "extern void *g;\n"
        "void f(void*a,void*b,void*c,int d){\n if(!a)return;\n"
        " void*x=fn1(a,c); if(!x)return;\n"
        " void*y=fn2(x); if(!y)return;\n"
        " void*z=fn3(g,y); if(!z)return;\n"
        " if(b){((void(*)(void*,int))z)(b,d);return;}\n"
        " ((void(*)(int))z)(d);\n}"
,
        {0x18a4a0: "fn1", 0x18a488: "fn2", 0x18a4c8: "fn3",
         0x18a9d0: "g"},
        True,
    ),
    0x138797: (
        "void_guard_chain",
        "extern void *(*fn1)(void*,void*);\n"
        "extern void *(*fn2)(void*);\n"
        "extern void *(*fn3)(void*,void*);\n"
        "extern void *g;\n"
        "void f(void*a,void*b,void*c,int d){\n if(!a)return;\n"
        " void*x=fn1(a,c); if(!x)return;\n"
        " void*y=fn2(x); if(!y)return;\n"
        " void*z=fn3(g,y); if(!z)return;\n"
        " if(b){((void(*)(void*,int))z)(b,d);return;}\n"
        " ((void(*)(int))z)(d);\n}"
,
        {0x18a4a0: "fn1", 0x18a488: "fn2", 0x18a4c8: "fn3",
         0x18a9d0: "g"},
        True,
    ),
    0x138d8c: (
        "void_guard_chain",
        "extern void *(*fn1)(void*,void*);\n"
        "extern void *(*fn2)(void*);\n"
        "extern void *(*fn3)(void*,void*);\n"
        "extern void *g;\n"
        "void f(void*a,void*b,void*c,int d){\n if(!a)return;\n"
        " void*x=fn1(a,c); if(!x)return;\n"
        " void*y=fn2(x); if(!y)return;\n"
        " void*z=fn3(g,y); if(!z)return;\n"
        " if(b){((void(*)(void*,int))z)(b,d);return;}\n"
        " ((void(*)(int))z)(d);\n}"
,
        {0x18a4a0: "fn1", 0x18a488: "fn2", 0x18a4c8: "fn3",
         0x18a9d0: "g"},
        True,
    ),
    0x1390ff: (
        "void_guard_chain",
        "extern void *(*fn1)(void*,void*);\n"
        "extern void *(*fn2)(void*);\n"
        "extern void *(*fn3)(void*,void*);\n"
        "extern void *g;\n"
        "void f(void*a,void*b,void*c,int d){\n if(!a)return;\n"
        " void*x=fn1(a,c); if(!x)return;\n"
        " void*y=fn2(x); if(!y)return;\n"
        " void*z=fn3(g,y); if(!z)return;\n"
        " if(b){((void(*)(void*,int))z)(b,d);return;}\n"
        " ((void(*)(int))z)(d);\n}"
,
        {0x18a4a0: "fn1", 0x18a488: "fn2", 0x18a4c8: "fn3",
         0x18a9d0: "g"},
        True,
    ),
    0x1381ec: (
        "void_guard_chain_ptr",
        "extern void *(*fn1)(void*,void*);\n"
        "extern void *(*fn2)(void*);\n"
        "extern void *(*fn3)(void*,void*);\n"
        "extern void *g;\n"
        "void f(void*a,void*b,void*c,void*d){\n if(!a)return;\n"
        " void*x=fn1(a,c); if(!x)return;\n"
        " void*y=fn2(x); if(!y)return;\n"
        " void*z=fn3(g,y); if(!z)return;\n"
        " if(b){((void(*)(void*,void*))z)(b,d);return;}\n"
        " ((void(*)(void*))z)(d);\n}"
,
        {0x18a4a0: "fn1", 0x18a488: "fn2", 0x18a4c8: "fn3",
         0x18a9d0: "g"},
        True,
    ),
    0x1385f1: (
        "void_guard_chain_ptr",
        "extern void *(*fn1)(void*,void*);\n"
        "extern void *(*fn2)(void*);\n"
        "extern void *(*fn3)(void*,void*);\n"
        "extern void *g;\n"
        "void f(void*a,void*b,void*c,void*d){\n if(!a)return;\n"
        " void*x=fn1(a,c); if(!x)return;\n"
        " void*y=fn2(x); if(!y)return;\n"
        " void*z=fn3(g,y); if(!z)return;\n"
        " if(b){((void(*)(void*,void*))z)(b,d);return;}\n"
        " ((void(*)(void*))z)(d);\n}"
,
        {0x18a4a0: "fn1", 0x18a488: "fn2", 0x18a4c8: "fn3",
         0x18a9d0: "g"},
        True,
    ),
    0x1214fc: (
        "ftp_toggle_setting",
        "extern int (*lookup)(void*,char*);\n"
        "extern void *setp;\n"
        "extern void cleanup(void);\n"
        "extern void notify(char*);\n"
        "extern unsigned char flag;\n"
        "extern char s1[],s2[];\n"
        "void f(char on){\n void*h;\n"
        " if(lookup(&h,s1)<0){flag=0;cleanup();if(on)notify(s2);}\n"
        " else {void(*fn)(void*,long)=(void(*)(void*,long))setp;"
        "if(flag)fn(h,1);else fn(h,0x10);}\n}"
,
        {0x18a828: "lookup", 0x18a820: "setp", 0x121f44: "cleanup",
         0x1272e0: "notify", 0x18aa49: "flag", 0x187ce9: "s1",
         0x186bb4: "s2"},
        True,
    ),
    0x121578: (
        "ftp_toggle_setting",
        "extern int (*lookup)(void*,char*);\n"
        "extern void *setp;\n"
        "extern void cleanup(void);\n"
        "extern void notify(char*);\n"
        "extern unsigned char flag;\n"
        "extern char s1[],s2[];\n"
        "void f(char on){\n void*h;\n"
        " if(lookup(&h,s1)<0){flag=0;cleanup();if(on)notify(s2);}\n"
        " else {void(*fn)(void*,long)=(void(*)(void*,long))setp;"
        "if(flag)fn(h,1);else fn(h,0x10);}\n}"
,
        {0x18a828: "lookup", 0x18a820: "setp", 0x121f44: "cleanup",
         0x1272e0: "notify", 0x18aa48: "flag", 0x187cf9: "s1",
         0x186bca: "s2"},
        True,
    ),
    0x1273c4: (
        "vsh_menu_add_item",
        "extern void *DAT;\n"
        "extern char s1[],s2[],s3[],s4[],s5[];\n"
        "extern void *fn1(void*,char*,char*);\n"
        "extern void *fn2(void*,char*);\n"
        "extern char *fmt(char*,...);\n"
        "extern void fn3(void*,void*,void*,char*,void*,void*);\n"
        "void f(void*arg,char*name){\n"
        " void*o=fn1(DAT,s1,s2);\n"
        " void*i=fn2(o,s3);\n"
        " if(!i)return;\n"
        " if(!name)name=s5;\n"
        " char*m=fmt(name);\n"
        " fn3(DAT,o,i,s4,arg,m);\n}"
,
        {0x18a9c0: "DAT", 0x1876b9: "s1", 0x187768: "s2",
         0x18703d: "s3", 0x187790: "s4", 0x188e82: "s5",
         0x11e562: "fn1", 0x11e84e: "fn2", 0x11e5a2: "fmt",
         0x138fb3: "fn3"},
        True,
    ),
    0x127460: (
        "vsh_menu_add_item",
        "extern void *DAT;\n"
        "extern char s1[],s2[],s3[],s4[],s5[];\n"
        "extern void *fn1(void*,char*,char*);\n"
        "extern void *fn2(void*,char*);\n"
        "extern char *fmt(char*,...);\n"
        "extern void fn3(void*,void*,void*,char*,void*,void*);\n"
        "void f(void*arg,char*name){\n"
        " void*o=fn1(DAT,s1,s2);\n"
        " void*i=fn2(o,s3);\n"
        " if(!i)return;\n"
        " if(!name)name=s5;\n"
        " char*m=fmt(name);\n"
        " fn3(DAT,o,i,s4,arg,m);\n}"
,
        {0x18a9c0: "DAT", 0x1876b9: "s1", 0x187768: "s2",
         0x18703d: "s3", 0x187781: "s4", 0x188e82: "s5",
         0x11e562: "fn1", 0x11e84e: "fn2", 0x11e5a2: "fmt",
         0x138fb3: "fn3"},
        True,
    ),
    0x117bb9: (
        "nested_list_free",
        "extern void (*fn)(void*);\n"
        "struct E { void *a; void *b; int n; int pad; };\n"
        "struct O { void *base; int n; int pad; };\n"
        "void f(struct O*p){\n"
        " for(int i=0;i<p->n;i++){\n"
        "  struct E*n=(struct E*)((char*)p->base+i*0x18);\n"
        "  for(int j=0;j<n->n;j++){\n"
        "   void**q=(void**)((char*)n->b+j*0x10);\n"
        "   fn(q[0]);fn(q[1]);\n"
        "  }\n"
        "  fn(n->b);fn(n->a);\n"
        " }\n"
        " fn(p->base);fn(p);\n}"
,
        {0x18a690: "fn"},
        True,
    ),
    0x195298: (
        "nested_list_free",
        "extern void (*fn)(void*);\n"
        "struct E { void *a; void *b; int n; int pad; };\n"
        "struct O { void *base; int n; int pad; };\n"
        "void f(struct O*p){\n"
        " for(int i=0;i<p->n;i++){\n"
        "  struct E*n=(struct E*)((char*)p->base+i*0x18);\n"
        "  for(int j=0;j<n->n;j++){\n"
        "   void**q=(void**)((char*)n->b+j*0x10);\n"
        "   fn(q[0]);fn(q[1]);\n"
        "  }\n"
        "  fn(n->b);fn(n->a);\n"
        " }\n"
        " fn(p->base);fn(p);\n}"
,
        {0x196b4c: "fn"},
        True,
    ),
    0x13835e: (
        "lookup_dispatch_return_arg",
        "extern void *lookup(void*,void*,void*,long);\n"
        "void f(void*a,void*b,void*c,void*p4,int d,void*p6){\n"
        " void*fn=lookup(a,b,p4,1);\n"
        " if(!fn)return;\n"
        " if(c)((void(*)(void*,int))fn)(c,d);\n"
        " else ((void(*)(int))fn)(d);\n}"
,
        {0x11e7be: "lookup"},
        True,
    ),
    0x13839c: (
        "lookup_dispatch_return_arg",
        "extern void *lookup(void*,void*,void*,long);\n"
        "void f(void*a,void*b,void*c,void*p4,void*d,void*p6){\n"
        " void*fn=lookup(a,b,p4,1);\n"
        " if(!fn)return;\n"
        " if(c)((void(*)(void*,void*))fn)(c,d);\n"
        " else ((void(*)(void*))fn)(d);\n}"
,
        {0x11e7be: "lookup"},
        True,
    ),
    0x1390bf: (
        "lookup_dispatch_return_arg",
        "extern void *lookup(void*,void*,void*,long);\n"
        "void f(void*a,void*b,void*c,void*p4,void*d,void*p6){\n"
        " void*fn=lookup(a,b,p4,1);\n"
        " if(!fn)return;\n"
        " if(c)((void(*)(void*,void*))fn)(c,d);\n"
        " else ((void(*)(void*))fn)(d);\n}"
,
        {0x11e7be: "lookup"},
        True,
    ),
    0x138434: (
        "lookup_dispatch_return_null",
        "extern void *lookup(void*,void*,void*,long);\n"
        "void *f(void*a,void*b,void*c,void*p4,int d,void*p6){\n"
        " void*fn=lookup(a,b,p4,1);\n"
        " if(!fn)return 0;\n"
        " if(c)return ((void*(*)(void*,int))fn)(c,d);\n"
        " return ((void*(*)(int))fn)(d);\n}"
,
        {0x11e7be: "lookup"},
        True,
    ),
    0x138cbb: (
        "lookup_dispatch_return_null",
        "extern void *lookup(void*,void*,void*,long);\n"
        "void *f(void*a,void*b,void*c,void*p4,void*d,void*p6){\n"
        " void*fn=lookup(a,b,p4,1);\n"
        " if(!fn)return 0;\n"
        " if(c)return ((void*(*)(void*,void*))fn)(c,d);\n"
        " return ((void*(*)(void*))fn)(d);\n}"
,
        {0x11e7be: "lookup"},
        True,
    ),
    0x1272e0: (
        "vsh_menu_notify",
        "extern void *DAT;\n"
        "extern char s1[],s2[],s3[],s4[];\n"
        "extern void *fn1(void*,char*,char*);\n"
        "extern void *fn2(void*,char*);\n"
        "extern char *fmt(char*,...);\n"
        "extern void fn5(void*,void*,void*,char*,char*);\n"
        "void f(char*msg){\n"
        " void*o=fn1(DAT,s1,s2);\n"
        " void*i=fn2(o,s3);\n"
        " if(!i)return;\n"
        " char*m=fmt(msg);\n"
        " fn5(DAT,o,i,s4,m);\n}"
,
        {0x18a9c0: "DAT", 0x1876b9: "s1", 0x187768: "s2",
         0x18703d: "s3", 0x188c0b: "s4", 0x11e562: "fn1",
         0x11e84e: "fn2", 0x11e5a2: "fmt", 0x1390bf: "fn5"},
        True,
    ),
    0x127352: (
        "vsh_menu_notify",
        "extern void *DAT;\n"
        "extern char s1[],s2[],s3[],s4[];\n"
        "extern void *fn1(void*,char*,char*);\n"
        "extern void *fn2(void*,char*);\n"
        "extern char *fmt(char*,...);\n"
        "extern void fn5(void*,void*,void*,char*,char*);\n"
        "void f(char*msg){\n"
        " void*o=fn1(DAT,s1,s2);\n"
        " void*i=fn2(o,s3);\n"
        " if(!i)return;\n"
        " char*m=fmt(msg);\n"
        " fn5(DAT,o,i,s4,m);\n}"
,
        {0x18a9c0: "DAT", 0x1876b9: "s1", 0x187768: "s2",
         0x18703d: "s3", 0x187772: "s4", 0x11e562: "fn1",
         0x11e84e: "fn2", 0x11e5a2: "fmt", 0x1390bf: "fn5"},
        True,
    ),
    0x1381a0: (
        "lookup_dispatch_two_args",
        "extern void *lookup(void*,void*,void*,long);\n"
        "void f(void*a,void*b,void*c,void*p4,void*p5,void*p6){\n"
        " void*fn=lookup(a,b,p4,2);\n"
        " if(!fn)return;\n"
        " if(c)((void(*)(void*,void*,void*))fn)(c,p5,p6);\n"
        " else ((void(*)(void*,void*))fn)(p5,p6);\n}"
,
        {0x11e7be: "lookup"},
        True,
    ),
    0x138fb3: (
        "lookup_dispatch_two_args",
        "extern void *lookup(void*,void*,void*,long);\n"
        "void f(void*a,void*b,void*c,void*p4,void*p5,void*p6){\n"
        " void*fn=lookup(a,b,p4,2);\n"
        " if(!fn)return;\n"
        " if(c)((void(*)(void*,void*,void*))fn)(c,p5,p6);\n"
        " else ((void(*)(void*,void*))fn)(p5,p6);\n}"
,
        {0x11e7be: "lookup"},
        True,
    ),
    0x1140a4: (
        "thread_start_guard",
        "extern unsigned char flag;\n"
        "extern void *src;\n"
        "extern void *dst;\n"
        "extern void (*sched)(void*,long,void*,void*,char*);\n"
        "extern void thread(void) __attribute__((visibility(\"hidden\")));\n"
        "extern char name[];\n"
        "void f(void){\n"
        " if(flag)return;\n"
        " char local[8];\n"
        " flag=1;\n"
        " dst=src;\n"
        " sched(local,0,thread,&dst,name);\n}"
,
        {0x189d10: "flag", 0x189d08: "dst", 0x18aa5c: "src",
         0x18a7b8: "sched", 0x114124: "thread", 0x184cc8: "name"},
        True,
    ),
    0x11f260: (
        "thread_start_guard",
        "extern unsigned char flag;\n"
        "extern void *src;\n"
        "extern void *dst;\n"
        "extern void (*sched)(void*,long,void*,void*,char*);\n"
        "extern void thread(void) __attribute__((visibility(\"hidden\")));\n"
        "extern char name[];\n"
        "void f(void){\n"
        " if(flag)return;\n"
        " char local[8];\n"
        " flag=1;\n"
        " dst=src;\n"
        " sched(local,0,thread,&dst,name);\n}"
,
        {0x18a9e8: "flag", 0x18a9e0: "dst", 0x18aa84: "src",
         0x18a7b8: "sched", 0x11f2e0: "thread", 0x18743f: "name"},
        True,
    ),
    0x11d7fd: (
        "notify_then_call",
        "extern char s1[];\n"
        "extern void notify(char*);\n"
        "extern void fn(void*,void*,void*);\n"
        "void f(void*a,void*b,void*c){\n"
        " notify(s1);\n"
        " fn(a,b,c);\n}"
,
        {0x186879: "s1", 0x1272e0: "notify", 0x11a796: "fn"},
        True,
    ),
    0x11dad0: (
        "notify_then_call",
        "extern char s1[];\n"
        "extern void notify(char*);\n"
        "extern void fn(void*,void*,void*);\n"
        "void f(void*a,void*b,void*c){\n"
        " notify(s1);\n"
        " fn(a,b,c);\n}"
,
        {0x186b67: "s1", 0x1272e0: "notify", 0x122ca8: "fn"},
        True,
    ),
    # Wrappers whose target code relies on GCC's interprocedural register
    # allocation with a callee in the same translation unit.  The auxiliary
    # helper is emitted in its own section and linked at its shipped address;
    # only the wrapper's .text.f is compared and exported.
    0x105f0c: (
        "basename_after_last_slash",
        "__attribute__((section(\".text.aux\"))) char *aux_105ed7(char *s, int c)"
        " { char *r = 0; for (; *s; s++) if (*s == c) r = s; return r; }\n"
        "char *f(char *s) { char *p = aux_105ed7(s, '/'); return p ? p + 1 : s; }",
        {},
        True,
        0x105ED7,
    ),
    0x129a78: (
        "bounded_array_get",
        "__attribute__((section(\".text.aux\"))) unsigned long aux_129a61(char *p)"
        " { unsigned long i = 0; unsigned long *a = *(unsigned long **)(p + 0x18);"
        " while (a[i]) i++; return i; }\n"
        "void *f(char *s, unsigned long i) {\n"
        " if (i < aux_129a61(s)) { void **a = *(void ***)(s + 0x18);"
        " __asm__(\"\" : \"+r\"(a)); return a[i]; }\n"
        " return 0;\n}",
        {},
        True,
        0x129A61,
    ),
    0x114dca: (
        "read_byte_or_zero",
        "extern int fd;\n"
        "extern void *buf;\n"
        "extern int readfn(long, void *, unsigned char *, int, int);\n"
        "int f(void) { unsigned char c = 0; if (readfn(fd, buf, &c, 1, 0)) c = 0; return c; }",
        {0x189D68: "fd", 0x189D38: "buf", 0x11B1BB: "readfn"},
        True,
    ),
    0x1157c4: (
        "stack_buffer_init_and_fini",
        "extern void myinit(void *);\n"
        "extern void (*myfini)(void *);\n"
        "void f(void) { char b[256]; myinit(b); myfini(b); }",
        {0x114866: "myinit", 0x18A888: "myfini"},
        True,
    ),
    0x1173bc: (
        "init_big_then_use_by_value",
        "struct big { unsigned long v[4]; };\n"
        "extern void init(struct big *, const char *);\n"
        "extern unsigned char use(int, struct big);\n"
        "int f(const char *s) { struct big b; init(&b, s); return use(1, b); }",
        {0x11EBE8: "init", 0x1171A0: "use"},
        True,
    ),
    0x11bc08: (
        "djb2_hash_signed",
        "unsigned long f(const signed char *s) {\n"
        " unsigned long h = 0x1505;\n"
        " if (!s) return h;\n"
        " for (;;) {\n"
        "  unsigned int c = *s++;\n"
        "  if (!c) break;\n"
        "  h = h * 33 ^ c;\n"
        " }\n"
        " return h;\n}",
        {},
        True,
    ),
    0x11bbdf: (
        "crc_table_update",
        "extern unsigned long table[];\n"
        "unsigned long f(const unsigned char *p, unsigned n) {\n"
        " unsigned long h = 0;\n"
        " for (unsigned i = 0; i < n; i++)\n"
        "  h = table[(h ^ p[i]) & 0xff] ^ (h >> 8);\n"
        " return h;\n}",
        {0x182DC8: "table"},
        True,
    ),
    0x105cc6: (
        "copy_global_fields",
        "extern void *src;\n"
        "extern void *g0, *g1, *g2, *g3, *g4, *g5, *g6, *g7, *g8, *g9, *g10, *g11;\n"
        "void f(void) {\n"
        " char *p = src;\n"
        " g0 = *(void **)(p + 0x98);\n"
        " g1 = *(void **)(p + 0xc8);\n"
        " g2 = *(void **)(p + 0xf8);\n"
        " g3 = *(void **)(p + 0x128);\n"
        " g4 = *(void **)(p + 0x1238);\n"
        " g5 = *(void **)(p + 0x13e8);\n"
        " g6 = *(void **)(p + 0x1388);\n"
        " g7 = *(void **)(p + 0x5a8);\n"
        " g8 = *(void **)(p + 0x13b8);\n"
        " g9 = *(void **)(p + 0x1628);\n"
        " g10 = *(void **)(p + 0x59a8);\n"
        " g11 = *(void **)(p + 0x24c8);\n}",
        {0x19C780: "src", 0x19C6F0: "g0", 0x19C718: "g1", 0x19C708: "g2",
         0x19C6D0: "g3", 0x19C6E8: "g4", 0x19C6F8: "g5", 0x19C700: "g6",
         0x19C710: "g7", 0x19C6C8: "g8", 0x19C720: "g9", 0x19C6E0: "g10",
         0x19C6D8: "g11"},
        True,
    ),
    0x11c085: (
        "indirect_tail_call",
        "extern void (*g)(void);\nvoid f(void) { g(); }",
        {0x18A698: "g"},
        True,
    ),
    0x11e562: (
        "indirect_tail_call",
        "extern void (*g)(void);\nvoid f(void) { g(); }",
        {0x18A458: "g"},
        True,
    ),
    0x119832: (
        "get_check_flag_convert_finish",
        "extern void *get(void);\n"
        "extern char flag;\n"
        "extern void *(*convert)(void *);\n"
        "extern void finish(void *);\n"
        "void f(void) { void *p = get(); if (!p || flag) return; finish(convert(p)); }",
        {0x126794: "get", 0x18A2C1: "flag", 0x18A3F8: "convert", 0x119646: "finish"},
        True,
    ),
    0x11b2dd: (
        "zero_buffer_store_pointer_send",
        "extern void (*memsetp)(void *, int, unsigned long);\n"
        "extern void send(int, void *);\n"
        "void f(void *p) { void *b[1]; memsetp(b, 0, 8); b[0] = p; send(4, b); }",
        {0x18A650: "memsetp", 0x11B214: "send"},
        True,
    ),
    0x11a796: (
        "flag_select_then_finish",
        "extern char flag;\n"
        "extern void a(void);\n"
        "extern void b(void);\n"
        "extern void finish(void);\n"
        "void f(void) { if (flag) a(); else b(); finish(); }",
        {0x18AA78: "flag", 0x11A718: "a", 0x11A38C: "b", 0x121F44: "finish"},
        True,
    ),
    0x11ffaa: (
        "setup_by_strings_then_finish",
        "extern void *open2(const char *, const char *);\n"
        "extern void setup(void *);\n"
        "extern void finish(void *, int);\n"
        "extern const char s1[], s2[];\n"
        "void f(void *a) { setup(open2(s2, s1)); finish(a, 0); }",
        {0x126FFE: "open2", 0x127450: "setup", 0x11FDA4: "finish",
         0x1876F8: "s1", 0x187715: "s2"},
        True,
    ),
    0x11e90e: (
        "lookup_retry_sleep",
        "extern void *lookup(char *, const char *);\n"
        "extern const char s[];\n"
        "extern int (*usleepp)(unsigned int);\n"
        "void *f(char *a, int n) {\n"
        " while (n > 0) { void *p = lookup(a, s); if (p) return p; usleepp(500); n--; }\n"
        " return 0;\n}",
        {0x11E84E: "lookup", 0x18703D: "s", 0x18A890: "usleepp"},
        True,
    ),
    0x128357: (
        "lookup_bool_or_null",
        "extern char *lookup(char *, const char *);\n"
        "extern const char s[];\n"
        "char f(char *p) { if (!p) return 0; return lookup(p, s) != 0; }",
        {0x127E37: "lookup", 0x188D78: "s"},
        True,
    ),
    0x118137: (
        "lookup_call_store_bool",
        "extern void *lookup(void *, void *, void *);\n"
        "extern int (*fn)(void *);\n"
        "char f(void *a, void *b, void *c, int *out) {\n"
        " void *p = lookup(a, b, c);\n"
        " if (!p) return 0;\n"
        " *out = fn(p);\n"
        " return 1;\n}",
        {0x11810B: "lookup", 0x18A5D8: "fn"},
        True,
    ),
    0x129aab: (
        "bounded_array_get_indirect",
        "__attribute__((section(\".text.aux\"))) unsigned long aux_129a94(char *p)"
        " { unsigned long i = 0; unsigned long *a = *(unsigned long **)(p + 0x10);"
        " while (a[i]) i++; return i; }\n"
        "unsigned long f(char *s, unsigned long i) {\n"
        " if (i < aux_129a94(s)) { unsigned long **a = *(unsigned long ***)(s + 0x10);"
        " __asm__(\"\" : \"+r\"(a)); return *a[i]; }\n"
        " return 0;\n}",
        {},
        True,
        0x129A94,
    ),
    0x129aca: (
        "bounded_array_get_member",
        "__attribute__((section(\".text.aux\"))) unsigned long aux_129a94(char *p)"
        " { unsigned long i = 0; unsigned long *a = *(unsigned long **)(p + 0x10);"
        " while (a[i]) i++; return i; }\n"
        "unsigned long f(char *s, unsigned long i) {\n"
        " if (i < aux_129a94(s)) { unsigned long **a = *(unsigned long ***)(s + 0x10);"
        " __asm__(\"\" : \"+r\"(a)); return a[i][1]; }\n"
        " return 0;\n}",
        {},
        True,
        0x129A94,
    ),
    0x1292f3: (
        "get_value_if_type_2",
        "struct N { char pad[0x10]; void *value; char gap[8]; int type; };\n"
        "extern struct N *lookup(void *);\n"
        "void *f(void *a) { struct N *n = lookup(a);"
        " if (n && n->type == 2) return n->value; return 0; }",
        {0x1292BA: "lookup"},
        True,
    ),
    0x129312: (
        "get_value_if_type_gt_1",
        "struct N { char pad[0x10]; void *value; char gap[8]; int type; };\n"
        "extern struct N *lookup(void *);\n"
        "void *f(void *a) { struct N *n = lookup(a);"
        " if (n && n->type > 1) return n->value; return 0; }",
        {0x1292BA: "lookup"},
        True,
    ),
    0x1298cf: (
        "destroy_fields_then_free",
        "extern void destroy(void *);\n"
        "extern void (*freep)(void *);\n"
        "struct S { void *a; void *b; };\n"
        "void f(struct S *s) { destroy(s->a); destroy(s->b); freep(s); }",
        {0x129788: "destroy", 0x18A690: "freep"},
        False,
    ),
    0x127b12: (
        "open_close_probe",
        "extern int (*op)(const char *, int, int);\n"
        "extern int (*cl)(int);\n"
        "int f(const char *p) {\n"
        " int fd = op(p, 0, 0777);\n"
        " if (fd < 0) return 0;\n"
        " cl(fd);\n"
        " return 1;\n}",
        {0x18A8B8: "op", 0x18A8A0: "cl"},
        True,
    ),
    0x115388: (
        "memset_then_init_fields",
        "extern void (*memset_)(void *, int, unsigned long);\n"
        "struct S { char pad[0x100]; unsigned char a; char pad2[7];"
        " unsigned long b; unsigned char c; };\n"
        "void f(struct S *s) {\n"
        " if (!s) return;\n"
        " memset_(s, 0, 0x100);\n"
        " s->c = 0;\n"
        " s->b = 0;\n"
        " s->a = 0xff;\n}",
        {0x18A650: "memset_"},
        True,
    ),
    0x115356: (
        "strcmp_clear_ptr",
        "extern int (*strcmp_)(const char *, const char *);\n"
        "extern char str[];\n"
        "struct S { char pad[0x10]; void *p; };\n"
        "void f(struct S *s) {\n"
        " if (!s) return;\n"
        " if (!s->p) return;\n"
        " if (!strcmp_(s->p, str)) s->p = 0;\n}",
        {0x18A638: "strcmp_", 0x184FEB: "str"},
        True,
    ),
    0x1291e4: (
        "find_first_rejected_char",
        "extern int (*pred)(int);\n"
        "char *f(char *s) {\n"
        " while (*s) {\n"
        "  if (!pred(*s)) return s;\n"
        "  s++;\n"
        " }\n"
        " return 0;\n}",
        {0x18A4E8: "pred"},
        False,
    ),
    0x125bb0: (
        "conditional_two_calls",
        "__asm__(\".set a, f - 0xa0\\n.set b, f - 0x32\");\n"
        "extern char g;\n"
        "extern void a(void) __attribute__((visibility(\"hidden\")));\n"
        "extern void b(void) __attribute__((visibility(\"hidden\")));\n"
        "void f(void) { if (g) { a(); b(); } }",
        {0x18AA67: "g"},
        True,
    ),
    0x12a48c: (
        "lookup_field_then_call",
        "extern void *lookup(void *, int, int, ...);\n"
        "extern void *g(void *);\n"
        "void *f(void *a, int b) {\n"
        " void *p = lookup(a, b, 0);\n"
        " if (!p) return 0;\n"
        " return g(*(void **)((char *)p + 8));\n}",
        {0x129AEA: "lookup", 0x12A2E6: "g"},
        True,
    ),
    0x129229: (
        "find_first_char_outside_set",
        "__attribute__((section(\".text.aux\"))) char aux(char c, const char *s)"
        " { while (*s) if (*s++ == c) return 1; return 0; }\n"
        "extern char str[];\n"
        "char *f(char *s) { while (*s) { if (!aux(*s, str)) return s; s++; } return 0; }",
        {0x188E55: "str"},
        False,
        0x1291D2,
    ),
    0x1297ee: (
        "advance_while_predicate_below_len",
        "extern int (*pred)(int);\n"
        "struct S { unsigned char *buf; unsigned long pos, len; };\n"
        "void f(struct S *s) {\n"
        " for (;;) {\n"
        "  if (!pred(s->buf[s->pos])) break;\n"
        "  if (s->pos + 1 >= s->len) break;\n"
        "  s->pos++;\n"
        " }\n}",
        {0x18A4E0: "pred"},
        False,
    ),
    0x139098: (
        "lookup_then_context_or_default",
        "extern void *lookup(void *, void *, void *, int);\n"
        "void f(void *a, void *b, void *c, void *d) {\n"
        " void (*fn)(void) = lookup(a, b, d, 0);\n"
        " if (!fn) return;\n"
        " if (c) { ((void (*)(void *))fn)(c); return; }\n"
        " fn();\n}",
        {0x11E7BE: "lookup"},
        True,
    ),
    0x138f8a: (
        "lookup_then_context_or_default_ptr",
        "extern void *lookup(void *, void *, void *, int);\n"
        "void *f(void *a, void *b, void *c, void *d) {\n"
        " void *(*fn)(void) = lookup(a, b, d, 0);\n"
        " if (!fn) return 0;\n"
        " if (c) return ((void *(*)(void *))fn)(c);\n"
        " return fn();\n}",
        {0x11E7BE: "lookup"},
        True,
    ),
    0x11e84e: (
        "two_stage_convert_then_dispatch",
        "extern void *(*f1)(void *);\n"
        "extern void *(*f2)(void *);\n"
        "extern void *(*f3)(void *, int, int, int);\n"
        "void *f(void *a) {\n"
        " if (!a) return 0;\n"
        " void *p = f1(a);\n"
        " if (!p) return 0;\n"
        " void *q = f2(p);\n"
        " if (!q) return 0;\n"
        " return f3(q, 0, 0, 0);\n}",
        {0x18A4A0: "f1", 0x18A490: "f2", 0x18A480: "f3"},
        True,
    ),
    0x138d61: (
        "lookup_then_float_context_or_default",
        "extern void *lookup(void *, void *, void *, int);\n"
        "float f(void *a, void *b, void *c, void *d) {\n"
        " float (*fn)(void) = lookup(a, b, d, 0);\n"
        " if (!fn) return 0.0f;\n"
        " if (c) return ((float (*)(void *))fn)(c);\n"
        " return fn();\n}",
        {0x11E7BE: "lookup"},
        True,
    ),
    0x120fc8: (
        "format_then_consume",
        "extern int (*f1)(void *, int, void *, void *, char *);\n"
        "extern void (*f2)(void *);\n"
        "extern char str[];\n"
        "extern char cb[];\n"
        "void f(void *a) {\n"
        " void *buf;\n"
        " f1(&buf, 0, cb, a, str);\n"
        " f2(buf);\n}",
        {0x18A7B8: "f1", 0x18A7B0: "f2", 0x187AAF: "str", 0x120EAC: "cb"},
        True,
    ),
    0x11f5bc: (
        "field_guard_two_calls",
        "struct S { void *a; void *b; void *c; };\n"
        "extern int (*f1)(void *, void *, int);\n"
        "extern void (*f2)(void *, void *, void *);\n"
        "void f(struct S *p) {\n"
        " if (!p->b) return;\n"
        " f1(p->a, p->c, 7);\n"
        " f2(p->a, p->b, p->c);\n}",
        {0x18A900: "f1", 0x18A658: "f2"},
        True,
    ),
    0x12a2e6: (
        "duplicate_string_fields",
        "struct S { char *data; unsigned long len; };\n"
        "extern void *(*alloc)(unsigned long);\n"
        "extern void *(*copy)(void *, const void *, unsigned long);\n"
        "char *f(struct S *p) {\n"
        " char *r = alloc(p->len + 1);\n"
        " copy(r, p->data, p->len);\n"
        " r[p->len] = 0;\n"
        " return r;\n}",
        {0x18A698: "alloc", 0x18A658: "copy"},
        True,
    ),
    0x129a18: (
        "destroy_optional_member_then_free",
        "struct S { void *a; void *b; void *c; };\n"
        "extern void destroy(void *);\n"
        "extern void (*freep)(void *);\n"
        "void f(struct S *p, char flag) {\n"
        " destroy(p->c);\n"
        " if (flag) freep(p->a);\n"
        " freep(p);\n}",
        {0x12999E: "destroy", 0x18A690: "freep"},
        True,
    ),
    0x129c0d: (
        "duplicate_string_with_helper",
        "struct S { char *data; unsigned long len; };\n"
        "extern void *(*alloc)(unsigned long, int);\n"
        "extern void copy(struct S *, void *, unsigned long);\n"
        "char *f(struct S *p) {\n"
        " if (!p) return 0;\n"
        " char *r = alloc(p->len + 1, 1);\n"
        " copy(p, r, p->len);\n"
        " r[p->len] = 0;\n"
        " return r;\n}",
        {0x18A688: "alloc", 0x129BE9: "copy"},
        False,
    ),
    0x1292ba: (
        "find_node_matching_predicate",
        "struct N { struct N *next; void *key; };\n"
        "struct S { void *a; void *b; struct N *head; };\n"
        "extern int (*pred)(void *, void *);\n"
        "struct N *f(struct S *p, void *key) {\n"
        " struct N *n;\n"
        " for (n = p->head; n; n = n->next)\n"
        "  if (n->key && !pred(n->key, key)) return n;\n"
        " return 0;\n}",
        {0x18A638: "pred"},
        True,
    ),
    0x129794: (
        "scan_string_skipping_predicate",
        "struct S { char *data; unsigned long start; unsigned long len; };\n"
        "extern int (*pred)(unsigned char);\n"
        "char f(struct S *s, void *skip) {\n"
        " unsigned long i;\n"
        " for (i = s->start; i < s->len; i++) {\n"
        "  if (!pred(s->data[i])) {\n"
        "   if (!skip) return s->data[i];\n"
        "   skip = 0;\n"
        "  }\n"
        " }\n"
        " return 0;\n}",
        {0x18A4E0: "pred"},
        False,
    ),
    0x127da2: (
        "remove_char_in_place",
        "extern int (*len)(const char *);\n"
        "void f(char *s, char c) {\n"
        " int i, j, n;\n"
        " n = len(s);\n"
        " for (i = 0, j = 0; i < n; i++)\n"
        "  if (s[i] != c) s[j++] = s[i];\n"
        " s[j] = 0;\n}",
        {0x18A628: "len"},
        True,
    ),
    0x127130: (
        "alloc_and_dispatch",
        "extern void *slot;\n"
        "extern char s1[], s2[], s3[];\n"
        "extern void *alloc(void *, char *, char *);\n"
        "extern void handler(void *, void *, void *, void *);\n"
        "void f(void) {\n"
        " void *p = alloc(slot, s1, s2);\n"
        " if (!p) return;\n"
        " handler(slot, p, 0, s3);\n}",
        {0x11E562: "alloc", 0x139098: "handler", 0x18A9C0: "slot", 0x185585: "s1", 0x188A78: "s2", 0x188BD4: "s3"},
        True,
    ),
    0x12bf13: (
        "copy_string_bounded_no_terminator",
        "extern void *(*alloc)(unsigned long, int);\n"
        "char *f(char *src, unsigned long max) {\n"
        " char *r = alloc(max + 1, 1);\n"
        " if (!r) return 0;\n"
        " unsigned long i;\n"
        " __asm__(\"\" : \"=r\"(i) : \"0\"(0UL));\n"
        " while (i != max) {\n"
        "  char c = src[i];\n"
        "  if (!c) break;\n"
        "  r[i] = c;\n"
        "  i++;\n"
        " }\n"
        " return r;\n}",
        {0x18A688: "alloc"},
        False,
    ),
    0x13263a: (
        "dispatch_with_five_default_args",
        "extern int handler(void *, void *, void *, void *, void *, unsigned short,\n"
        " int, void *, int, int, int, int, int, int);\n"
        "int f(void *a, void *b, void *c, void *d, void *e, unsigned short f,\n"
        " int g, void *h, int i) {\n"
        " return handler(a, b, c, d, e, f, g, h, i, 0, 0, 0, 0, 0);\n}",
        {0x131DE4: "handler"},
        True,
    ),
    0x132ffc: (
        "dispatch_with_callback_and_shifted_args",
        "extern int handler(void *, void *, void *, void *, void *, void *, void *,\n"
        " unsigned short, int, int, void *, int, void *, int);\n"
        "extern char cb[];\n"
        "int f(void *a, void *b, void *c, void *d, void *e, void *f,\n"
        " unsigned short g, int h, int i, void *j, int k, void *l, int m) {\n"
        " return handler(a, b, cb, c, d, e, f, g, h, i, j, k, l, m);\n}",
        {0x132683: "handler", 0x12BEA8: "cb"},
        True,
    ),
    0x125B7E: (
        "register_atexit_after_flag_check",
        "extern char flag1, flag2;\n"
        "extern char dso[];\n"
        "extern void init(void);\n"
        "extern char cb[];\n"
        "extern int (*reg)(void (*)(void *), void *, void *);\n"
        "void f(void) {\n"
        " if (flag1) init();\n"
        " flag2 = 1;\n"
        " reg((void (*)(void *))cb, 0, dso);\n}",
        {0x125B58: "init", 0x18A6F0: "reg", 0x125B6E: "cb",
         0x1E4CE8: "dso", 0x18974C: "flag1", 0x1899B0: "flag2"},
        True,
    ),
    0x103306: (
        "init_calls_then_process_exec",
        "extern void f1();\n"
        "extern void f2();\n"
        "extern char cb[];\n"
        "extern char name[];\n"
        "extern long g(long, const char *, void *, long, long, long);\n"
        "void f(void) {\n"
        " f1();\n"
        " f2();\n"
        " g(0, name, cb, 0, 0, 20000);\n}",
        {0x102695: "f1", 0x1032F2: "f2", 0x1136CA: "g",
         0x1031D9: "cb", 0x19AE5E: "name"},
        True,
    ),
    0x12D54A: (
        "conditional_two_stage_with_got_targets",
        "struct sub { char pad[0x70]; void *p70; char pad2[8]; void *p80; };\n"
        "struct obj { void *p0; char pad0[0xc]; unsigned mode;\n"
        " char pad1[0x38]; void *fn; char pad2[0x10]; struct sub *s; };\n"
        "extern int (*const one)(void *);\n"
        "extern void (*const two)(int, void *);\n"
        "extern char cb[];\n"
        "void f(struct obj *o) {\n"
        " struct sub *s = o->s;\n"
        " if ((o->fn != (void *)cb || !s->p80) && o->mode == 3 && s->p70)\n"
        "  two(one(s->p70), *(void **)o);\n}",
        {0x18A540: "one", 0x18A878: "two", 0x12BAF6: "cb"},
        False,
    ),
    0x11908C: (
        "conditional_pthread_create_for_monitor",
        "extern unsigned long global1;\n"
        "extern unsigned char inited;\n"
        "extern unsigned char allow;\n"
        "extern int (*attr_init)(long *);\n"
        "extern int (*attr_setstack)(long *, unsigned long);\n"
        "extern int (*pthread_create)(unsigned long *, const long *, void *(*)(void *), void *, const char *);\n"
        "extern void *thread(void *) __attribute__((visibility(\"hidden\")));\n"
        "extern char name[];\n"
        "void f(void) {\n"
        " long a;\n"
        " unsigned long t;\n"
        " global1 = 0;\n"
        " inited = 1;\n"
        " attr_init(&a);\n"
        " attr_setstack(&a, 0x80000);\n"
        " if (allow)\n"
        "  pthread_create(&t, &a, thread, 0, name);\n}",
        {0x189730: "global1", 0x18972C: "inited", 0x18AA65: "allow", 0x18A7C8: "attr_init", 0x18A7C0: "attr_setstack", 0x18A7B8: "pthread_create", 0x118F98: "thread", 0x1854F2: "name"},
        True,
    ),
    0x125B10: (
        "pthread_create_with_stack_size",
        "typedef long pthread_attr_t;\n"
        "typedef unsigned long pthread_t;\n"
        "extern int (*pthread_attr_init)(pthread_attr_t *);\n"
        "extern int (*pthread_attr_setstacksize)(pthread_attr_t *, unsigned long);\n"
        "extern int (*pthread_create)(pthread_t *, const pthread_attr_t *, void *(*)(void *), void *, const char *);\n"
        "extern void *thread(void *) __attribute__((visibility(\"hidden\")));\n"
        "extern char name[];\n"
        "void f(void) {\n"
        " pthread_attr_t a;\n"
        " pthread_t t;\n"
        " pthread_attr_init(&a);\n"
        " pthread_attr_setstacksize(&a, 0x80000);\n"
        " pthread_create(&t, &a, thread, 0, name);\n}",
        {0x18A7C8: "pthread_attr_init", 0x18A7C0: "pthread_attr_setstacksize", 0x18A7B8: "pthread_create", 0x125866: "thread", 0x188795: "name"},
        True,
    ),
    0x11F08D: (
        "lazy_thread_create_with_byte_argument",
        "extern unsigned char inited;\n"
        "extern void *(*alloc)(unsigned long);\n"
        "extern int (*pc)(unsigned long *, void *, void *(*)(void *), void *, const char *);\n"
        "extern void *thread(void *) __attribute__((visibility(\"hidden\")));\n"
        "extern char name[];\n"
        "void f(unsigned char c) {\n"
        " unsigned long tid;\n"
        " if (inited) return;\n"
        " inited = 1;\n"
        " char *p = alloc(1);\n"
        " *p = c;\n"
        " pc(&tid, 0, thread, p, name);\n}",
        {0x18A9D8: "inited", 0x18A698: "alloc", 0x18A7B8: "pc", 0x11EF88: "thread", 0x187392: "name"},
        True,
    ),
    0x1366BB: (
        "zeroed_context_call_then_check",
        "struct S { int v[14]; };\n"
        "extern int f1(void *, void *, void *, void *, struct S *);\n"
        "extern int f2(void *);\n"
        "int f(void *a, void *b, void *c, void *d) {\n"
        " struct S s = {0};\n"
        " int r = f1(a, b, c, d, &s);\n"
        " if (!f2(a)) r = -25;\n"
        " return r;\n}",
        {0x136100: "f1", 0x1309F9: "f2"},
        False,
    ),
    0x121094: (
        "lazy_thread_create_with_name",
        "extern unsigned long arg;\n"
        "extern unsigned char inited;\n"
        "extern int (*pc)(unsigned long *, void *, void *(*)(void *), void *, const char *);\n"
        "extern void *thread(void *) __attribute__((visibility(\"hidden\")));\n"
        "extern char name[];\n"
        "void f(void) {\n"
        " unsigned long tid;\n"
        " if (inited) return;\n"
        " inited = 1;\n"
        " arg = 1UL << 32;\n"
        " pc(&tid, 0, thread, &arg, name);\n}",
        {0x18AA18: "arg", 0x18AA20: "inited", 0x18A7B8: "pc", 0x12125E: "thread", 0x187ACA: "name"},
        True,
    ),
    0x114866: (
        "format_cheat_path_with_saved_dir",
        "extern void f1(char *);\n"
        "extern int (*snprintf)(char *, unsigned long, const char *, ...);\n"
        "extern char saved[], fmt[];\n"
        "void f(char *out) {\n"
        " char buf[0x100];\n"
        " f1(buf);\n"
        " snprintf(out, 0x100, fmt, saved, buf);\n}",
        {0x1147FA: "f1", 0x18A668: "snprintf", 0x184F66: "saved", 0x184FC6: "fmt"},
        True,
    ),
    0x117AA0: (
        "linear_array_search_with_predicate",
        "struct Item { void *p0; void *p8; };\n"
        "struct Table { void *p0; struct Item *items; int count; };\n"
        "extern int (*pred)(void *, void *);\n"
        "struct Item *f(struct Table *t, void *key) {\n"
        " int i;\n"
        " for (i = 0; i < t->count; i++)\n"
        "  if (!pred(t->items[i].p0, key))\n"
        "   return &t->items[i];\n"
        " return 0;\n}",
        {0x18A638: "pred"},
        False,
    ),
    0x101A8A: (
        "tail_dispatch_after_field_barrier",
        "struct S { void *a; void *b; unsigned c; };\n"
        "extern void g(void *, void *, void *, unsigned);\n"
        "void f(void *x, struct S *s) {\n"
        " void *b = s->b;\n"
        " __asm__(\"\" : \"+r\"(b));\n"
        " g(x, s->a, b, s->c);\n}",
        {0x103E75: "g"},
        True,
    ),
    0x113CE1: (
        "jailbreak_process",
        "typedef unsigned long long u64;\n"
        "typedef unsigned int u32;\n"
        "extern u64 *prison0;\n"
        "extern u64 *rootvnode;\n"
        "void f(u64 param_1, u32 *param_2)\n"
        "{\n"
        "  u64 lVar1, lVar2;\n"
        "  u32 *puVar3;\n"
        "  u64 uVar4;\n"
        "  if (param_1 != 0) {\n"
        "    lVar1 = *(u64 *)(param_1 + 0x40);\n"
        "    lVar2 = *(u64 *)(param_1 + 0x48);\n"
        "    if ((lVar1 != 0) && (lVar2 != 0)) {\n"
        "      puVar3 = *(u32 **)(lVar1 + 0x118);\n"
        "      if (param_2 != 0) {\n"
        "        param_2[0] = *(u32 *)(lVar1 + 4);\n"
        "        param_2[1] = *(u32 *)(lVar1 + 8);\n"
        "        param_2[2] = *(u32 *)(lVar1 + 0x14);\n"
        "        param_2[3] = *puVar3;\n"
        "        *(u64 *)(param_2 + 4) = *(u64 *)(lVar1 + 0x58);\n"
        "        *(u64 *)(param_2 + 10) = *(u64 *)(lVar1 + 0x30);\n"
        "        *(u64 *)(param_2 + 6) = *(u64 *)(lVar1 + 0x60);\n"
        "        *(u64 *)(param_2 + 8) = *(u64 *)(lVar1 + 0x68);\n"
        "        *(u64 *)(param_2 + 0xc) = *(u64 *)(lVar2 + 0x10);\n"
        "        *(u64 *)(param_2 + 0xe) = *(u64 *)(lVar2 + 0x20);\n"
        "        *(u64 *)(param_2 + 0x10) = *(u64 *)(lVar2 + 0x18);\n"
        "      }\n"
        "      *(u64 *)(lVar1 + 4) = 0;\n"
        "      *(u32 *)(lVar1 + 0x14) = 0;\n"
        "      *puVar3 = 0;\n"
        "      *(u64 *)(lVar1 + 0x58) = 0x3801000000000013ULL;\n"
        "      uVar4 = *prison0;\n"
        "      *(u64 *)(lVar1 + 0x60) = 0xffffffffffffffffULL;\n"
        "      *(u64 *)(lVar1 + 0x68) = 0xffffffffffffffffULL;\n"
        "      *(u64 *)(lVar1 + 0x30) = uVar4;\n"
        "      uVar4 = *rootvnode;\n"
        "      *(u64 *)(lVar2 + 0x20) = uVar4;\n"
        "      *(u64 *)(lVar2 + 0x18) = uVar4;\n"
        "      *(u64 *)(lVar2 + 0x10) = uVar4;\n"
        "    }\n"
        "  }\n}",
        {0x19C798: "prison0", 0x19C790: "rootvnode"},
        True,
    ),
    0x11958C: (
        "call_chain_same_stack_slot",
        "extern void a(int *), b(int *), c(int *), d(int *), e(int *), f_(int *), g(int *), h(int *), i(void);\n"
        "void f(void) {\n"
        " int x = 0;\n"
        " a(&x); b(&x); c(&x); d(&x); e(&x); f_(&x); g(&x); h(&x); i();\n}",
        {0x138C3A: "a", 0x138BB8: "b", 0x138B06: "c", 0x138A84: "d",
         0x138A14: "e", 0x1389A4: "f_", 0x138934: "g", 0x1388A8: "h", 0x1387FA: "i"},
        True,
    ),
    0x12637E: (
        "cleanup_three_globals",
        "extern void *g1, *g2, *g3;\n"
        "extern void h(void *);\n"
        "extern void k(void *);\n"
        "void f(void) {\n"
        " void *p = g1;\n"
        " if (p) { h(p); k(p); }\n"
        " p = g2;\n"
        " if (p) { h(p); k(p); }\n"
        " p = g3;\n"
        " if (p) { h(p); k(p); }\n}",
        {0x1E4D98: "g1", 0x1E4D90: "g2", 0x1E4D88: "g3",
         0x118F40: "h", 0x11C095: "k"},
        True,
    ),
    0x18C824: (
        "tail_call_immediate_0x3",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $3,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x18C830: (
        "tail_call_immediate_0x4",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $4,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x18C83C: (
        "tail_call_immediate_0x5",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $5,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x18C848: (
        "tail_call_immediate_0x6",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $6,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x18C854: (
        "tail_call_immediate_0xa",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $10,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x18C86C: (
        "tail_call_immediate_0x3a",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $58,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x18C884: (
        "tail_call_immediate_0x15",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $21,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x18C890: (
        "tail_call_immediate_0x17a",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $378,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x18C89C: (
        "tail_call_immediate_0x80",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $128,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x18C8A8: (
        "tail_call_immediate_0x88",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $136,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x18C8B4: (
        "tail_call_immediate_0x89",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $137,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x18C8C0: (
        "tail_call_immediate_0xbc",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $188,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x18C8CC: (
        "tail_call_immediate_0xbd",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $189,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x18C8F0: (
        "tail_call_immediate_0x1de",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $478,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x192DF3: (
        "tail_call_immediate_0x1dd",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $477,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x192DFF: (
        "tail_call_immediate_0x49",
        'extern long FUN_00192e0e(void);\nlong f(void)\n{\n __asm__ volatile("mov $73,%rax");\n return FUN_00192e0e();\n}',
        {0x192E0E: "FUN_00192e0e"},
        False,
    ),
    0x194A37: (
        "syscall_stub",
        'long f(long a,long b,long c,long d)\n{\n register long rax __asm__("rax");\n __asm__ volatile("xor %%rax,%%rax\\n\\tmov %%rcx,%%r10\\n\\tsyscall" : "=a"(rax) :: "rcx","r10","r11","memory");\n return rax;\n}',
        {},
        False,
    ),
    0x19609C: (
        "syscall_stub",
        'long f(long a,long b,long c,long d)\n{\n register long rax __asm__("rax");\n __asm__ volatile("xor %%rax,%%rax\\n\\tmov %%rcx,%%r10\\n\\tsyscall" : "=a"(rax) :: "rcx","r10","r11","memory");\n return rax;\n}',
        {},
        False,
    ),
    0x19A00E: (
        "syscall_stub",
        'long f(long a,long b,long c,long d)\n{\n register long rax __asm__("rax");\n __asm__ volatile("xor %%rax,%%rax\\n\\tmov %%rcx,%%r10\\n\\tsyscall" : "=a"(rax) :: "rcx","r10","r11","memory");\n return rax;\n}',
        {},
        False,
    ),
    0x12565A: (
        "syscall_stub",
        'long f(long a,long b,long c,long d)\n{\n register long rax __asm__("rax");\n __asm__ volatile("xor %%rax,%%rax\\n\\tmov %%rcx,%%r10\\n\\tsyscall" : "=a"(rax) :: "rcx","r10","r11","memory");\n return rax;\n}',
        {},
        True,
    ),
    0x198884: (
        "syscall_stub",
        'long f(long a,long b,long c,long d)\n{\n register long rax __asm__("rax");\n __asm__ volatile("xor %%rax,%%rax\\n\\tmov %%rcx,%%r10\\n\\tsyscall" : "=a"(rax) :: "rcx","r10","r11","memory");\n return rax;\n}',
        {},
        True,
    ),
}



# b18.14 pair and init recoveries.
MANUAL.update({
    0x101A7A: ('tail_pair_args', 'typedef unsigned long long u64;\nextern long g(u64,u64,u64);\nlong f(u64 h,u64*p){return g(h,p[0],p[1]);}', {1064470: 'g'}, True),
    0x101D3E: ('tail_pair_args', 'typedef unsigned long long u64;\nextern long g(u64,u64,u64);\nlong f(u64 h,u64*p){return g(h,p[0],p[1]);}', {1069225: 'g'}, True),
    0x101D4E: ('tail_pair_args', 'typedef unsigned long long u64;\nextern long g(u64,u64,u64);\nlong f(u64 h,u64*p){return g(h,p[0],p[1]);}', {1068995: 'g'}, True),
    0x1022D8: ('load_prx', 'typedef unsigned long long u64; typedef long long s64;\nextern unsigned long (*strlen)(const char*); extern s64 FIND(char*); extern int LOAD(s64,char*,int);\nu64 f(s64 p){ if(!strlen((char*)p)) return 1; if(!strlen((char*)(p+0x20))) return 1; s64 q=FIND((char*)p); if(!q) return 1; int r=LOAD(q,(char*)(p+0x20),0); *(s64*)(p+0x84)=r; return 0; }\n', {1689936: 'strlen', 1063269: 'FIND', 1066021: 'LOAD'}, True),
    0x10217B: ('fill_app_info', 'typedef unsigned long long u64;\nextern void *ALLOC(u64); extern int EXTRACT(u64,void*,void*,int); extern void (*memcpy)(void*,void*,u64); extern void DEALLOC(void*);\nint f(u64 p){ register int ret __asm__("r12"); if(!p) ret=1; else if(!*(u64*)(p+0x440)) ret=1; else { void*m=ALLOC(0x114); if(!m) ret=1; else { int r=EXTRACT(p,(void*)(p+0x400),m,0); if(r) ret=1; else { memcpy(*(void**)(p+0x440),m,0x114); ret=0; } DEALLOC(m); } } return ret; }\n', {1130137: 'ALLOC', 1062404: 'EXTRACT', 1689968: 'memcpy', 1130161: 'DEALLOC'}, True),
    0x1025F8: ('goldhen_init', 'typedef unsigned long long u64;\nextern int KSDK(); extern void (*pause)(char*,int); extern int SYSCALL(); extern int FAKEPKG(); extern int FAKESELF(); extern int SHELLCORE(); extern int CUSTOM(); extern int INSTPAT(); extern void NOTIFY(char*,int); extern int KLOG(); extern int FTP(); extern int PAYLOAD(); extern int MENU(); extern int PRELOAD(); extern int (*printf)(char*,...);\nextern char GOLD[], LOADED[], DONE[];\nint f(){ KSDK(); pause(GOLD,500); SYSCALL(); FAKEPKG(); FAKESELF(); SHELLCORE(); CUSTOM(); INSTPAT(); NOTIFY(LOADED,0); KLOG(); FTP(); PAYLOAD(); MENU(); PRELOAD(); printf(DONE); return 0; }\n', {1129523: 'KSDK', 1689928: 'pause', 1072326: 'SYSCALL', 1050949: 'FAKEPKG', 1052562: 'FAKESELF', 1059405: 'SHELLCORE', 1057870: 'CUSTOM', 1061638: 'INSTPAT', 1129553: 'NOTIFY', 1061572: 'KLOG', 1061466: 'FTP', 1061519: 'PAYLOAD', 1061295: 'MENU', 1049053: 'PRELOAD', 1690000: 'printf', 1682601: 'GOLD', 1682609: 'LOADED', 1682652: 'DONE'}, True),
})

# Additional b18.14 exact recoveries.
MANUAL.update({
    0x101A8A: ('protect_process_memory_handler', "typedef unsigned long long u64;\nextern long g(u64,u64,u64,u64);\nlong f(u64 h,u64*p){ register u64 b __asm__(\"rdx\")=p[1]; __asm__(\"\":\"+r\"(b)); unsigned c=*(unsigned*)(p+2); return g(h,p[0],b,c); }", {0x103E75: 'g'}, True),
    0x100B26: ('is_fself', "typedef long long s64;\nextern int (*GETSELF)(int*,s64*);\nint f(int*p){ int r=0; if(p && *p==2){ s64 v; if(!GETSELF(p,&v)) r=*(s64*)(v+8)==1; } return r; }", {0x19C820: 'GETSELF'}, False),
    0x10244E: ('install_custom_syscalls', "typedef unsigned long long u64;\nextern void SET(int,u64,int); extern void* KEXEC; extern int STATE; extern char H1[],H2[],H3[],H4[],H5[],H6[];\nint f(){ register u64 x __asm__(\"rax\"); __asm__(\"mov %%cr0,%0\":\"=a\"(x)); x&=~0x10000UL; __asm__(\"mov %0,%%cr0\"::\"a\"(x)); STATE=1; SET(0xb,(u64)KEXEC,2); SET(0xc5,(u64)H1,8); SET(0xc6,(u64)H2,8); SET(0xc7,(u64)H3,8); SET(0xc8,(u64)H4,8); SET(0xc9,(u64)H5,8); SET(0x1f4,(u64)H6,8); __asm__(\"mov %%cr0,%0\":\"=a\"(x)); x|=0x10000UL; __asm__(\"mov %0,%%cr0\"::\"a\"(x)); return 0; }", {0x102410:'SET',0x19C760:'KEXEC',0x19C630:'STATE',0x101765:'H1',0x10182C:'H2',0x101EA9:'H3',0x101956:'H4',0x1021F7:'H5',0x102375:'H6'}, True),
    0x1033F2: ('read_pkg_entry_to_buffer', "typedef unsigned long long u64; typedef unsigned int u32;\nextern u64 ALLOC(u32); extern long LSEEK(u32,u64,int,u64); extern long READ(u32,void*,u32,u64);\nunsigned f(u64 d,u32 fd,u64*out,u64 off,u64 sz,u64 x){ if(!out) return -1; u64 p=ALLOC(sz); unsigned r=-1; if(p){ LSEEK(fd,off,0,d); READ(fd,(void*)p,sz,d); *out=p; r=0; } return r; }", {0x113E99:'ALLOC',0x105C09:'LSEEK',0x10586A:'READ'}, True),
    0x137EDA: ('linked_list_add', "typedef unsigned long long u64;\nextern void *alloc(u64);\nvoid f(u64 *h,u64 data){u64*n;if(!*h){n=alloc(0x18);*h=n;n[2]=data;n[0]=0;n[1]=0;}else if(*h==h[1]){n=alloc(0x18);u64*old=(u64*)*h;h[1]=n;n[2]=data;n[0]=0;n[1]=(u64)old;*old=(u64)n;return;}else{n=alloc(0x18);u64*old=(u64*)h[1];n[2]=data;n[0]=0;n[1]=(u64)old;*old=(u64)n;}h[1]=n;}", {0x11C085:'alloc'}, True),
    0x138F0A: ('linked_list_add', "typedef unsigned long long u64;\nextern void *alloc(u64);\nvoid f(u64 *h,u64 data){u64*n;if(!*h){n=alloc(0x18);*h=n;n[2]=data;n[0]=0;n[1]=0;}else if(*h==h[1]){n=alloc(0x18);u64*old=(u64*)*h;h[1]=n;n[2]=data;n[0]=0;n[1]=(u64)old;*old=(u64)n;return;}else{n=alloc(0x18);u64*old=(u64*)h[1];n[2]=data;n[0]=0;n[1]=(u64)old;*old=(u64)n;}h[1]=n;}", {0x11C085:'alloc'}, True),
})

# Exact clones generated by rapid.py.  The module is optional so a clean
# checkout still runs without any machine-generated cases.
try:
    from clones import CLONES as _CLONES
except ImportError:
    _CLONES = {}
MANUAL.update(_CLONES)


def bytes_for(f):
    raw = RAW.read_bytes()
    off = int(f["address"], 16) - BASE
    return raw[off : off + f["body_bytes"]]


# The 0x1084c5 family: build a fixed 0x1c8-byte parameter block in a local
# buffer, fill two short name fields with copy(), then copy the block to the
# caller.  Every member has the same frame (0x1d8), buffer base (rsp+8) and
# output register (r12); only the constants, strings and copy sites differ.
CONSTRUCTOR_ADDRS = {
    int(x, 16)
    for x in (
        "1084c5 108afd 109135 10976d 109da5 10a3dd 10aa15 10b04d 10b685 "
        "10bcbd 10c2f5 10c92d 10cf2d 10d54d 10db6d 10e194 10e7d8 10ee1c "
        "10f443 10fa64 1100a2 1106e0 110d1e 11135c 11197d 111fbb 1125f9 "
        "112c31 113269 106c2b 107246 107861 107e93"
    ).split()
}

_REG64 = {
    "eax": "rax", "ebx": "rbx", "ecx": "rcx", "edx": "rdx",
    "esi": "rsi", "edi": "rdi", "r8d": "r8", "r9d": "r9",
    "r10d": "r10", "r11d": "r11", "r12d": "r12", "r13d": "r13",
    "r14d": "r14", "r15d": "r15",
}


def constructor_src(data, addr):
    """Generate a family member from its exact immediate-store/copy sequence."""
    if addr not in CONSTRUCTOR_ADDRS:
        return None
    ins = insn_seq(data, addr)
    if (
        not ins
        or ins[0].mnemonic != "endbr64"
        or ins[-1].mnemonic != "ret"
        or not any(i.mnemonic == "rep movsd" for i in ins)
    ):
        return None
    base = 8
    size = 0x1c8
    lines = []
    pending = {}
    lea = {}
    strings = []
    for i in ins:
        m, o = i.mnemonic, i.op_str
        mm = re.match(r"(r[a-z0-9]+|e[a-z]{2}), (0x[0-9a-f]+|\d+)$", o)
        if m in ("mov", "movabs") and mm:
            reg = _REG64.get(mm.group(1), mm.group(1))
            pending[reg] = int(mm.group(2), 0)
            continue
        lm = re.match(r"(r[a-z0-9]+), \[rip \+ (0x[0-9a-f]+)\]$", o)
        if m == "lea" and lm:
            lea[lm.group(1)] = i.address + i.size + int(lm.group(2), 16)
            continue
        lm = re.match(r"(r[a-z0-9]+), \[rsp \+ (0x[0-9a-f]+)\]$", o)
        if m == "lea" and lm:
            lea[lm.group(1)] = int(lm.group(2), 16)
            continue
        sm = re.match(
            r"(qword|dword|byte) ptr \[rsp \+ (0x[0-9a-f]+)\], "
            r"(r[a-z0-9]+|0x[0-9a-f]+|\d+)$",
            o,
        )
        if m == "mov" and sm:
            width, off, val = sm.groups()
            off = int(off, 16) - base
            v = pending.get(val) if val.startswith("r") else int(val, 0)
            if v is None:
                return None
            if width == "qword":
                lines.append("*(unsigned long long*)(b+0x%x)=%dULL;" % (off, v))
            elif width == "dword":
                lines.append("*(unsigned int*)(b+0x%x)=%dU;" % (off, v))
            else:
                lines.append("b[0x%x]=%d;" % (off, v))
            continue
        if m == "call" and o == "0x105fe7":
            dst = lea.get("rdi")
            src = lea.get("rsi")
            count = pending.get("rdx")
            if dst is None or src is None or count is None:
                return None
            if src not in strings:
                strings.append(src)
            lines.append(
                "copy(b+0x%x,s%d,%d);" % (dst - base, strings.index(src), count)
            )
    decl = (
        "#include <string.h>\n"
        "extern void copy(void*,char*,unsigned long);"
    )
    for j in range(len(strings)):
        decl += "extern char s%d[];" % j
    src = "%s\nvoid *f(void*out){unsigned char b[0x%x];\n%s\n" \
          "memcpy(out,b,0x%x);return out;}\n" % (
              decl, size, "\n".join(lines), size
          )
    return "constructor", src, {0x105fe7: "copy", **{
        a: "s%d" % j for j, a in enumerate(strings)
    }}


def collect_cases():
    funcs = json.loads(FUNCS.read_text())["functions"]
    cases = []
    for f in funcs:
        addr = int(f["address"], 16)
        data = bytes_for(f)
        if addr in MANUAL:
            entry = MANUAL[addr]
            kind, src, symb, cet = entry[:4]
            case = {
                "addr": addr,
                "size": f["body_bytes"],
                "kind": kind,
                "src": src,
                "symb": symb,
                "cet": cet,
                "target": data,
            }
            if len(entry) > 4:
                case["aux"] = entry[4]
            cases.append(case)
            continue
        if addr in CONSTRUCTOR_ADDRS:
            c = constructor_src(data, addr)
            if c:
                kind, src, symb = c
                cases.append(
                    {
                        "addr": addr,
                        "size": f["body_bytes"],
                        "kind": kind,
                        "src": src,
                        "symb": symb,
                        "cet": True,
                        "target": data,
                    }
                )
                continue
        if not data.startswith(b"\xf3\x0f\x1e\xfa"):
            continue
        ins = insn_seq(data, int(f["address"], 16))
        if any(i.mnemonic == "call" for i in ins):
            continue
        if any(i.mnemonic == "jmp" for i in ins):
            c = classify_tail(ins)
        else:
            m = STRUCT_INIT_RE.fullmatch(data) if f["body_bytes"] == 41 else None
            c = (
                ("struct_init", struct_init_src(m), {})
                if m
                else (const_table(ins) or classify(ins))
            )
        if not c:
            continue
        kind, src, symb = c
        case = {
            "addr": int(f["address"], 16),
            "size": f["body_bytes"],
            "kind": kind,
            "src": src,
            "symb": symb,
            "cet": True,
            "target": data,
        }
        cases.append(case)
    return cases


def main():
    cases = collect_cases()

    if WORK.exists():
        shutil.rmtree(WORK)
    (WORK / "src").mkdir(parents=True)

    for idx, case in enumerate(cases):
        (WORK / "src" / ("%03d.c" % idx)).write_text(case["src"] + "\n")
        case["idx"] = idx

    # Run inside each gcc image; paths under /w.
    script = WORK / "run.sh"
    lines = ["#!/bin/bash", "set -u", "ok=0; tot=0"]
    for case in cases:
        i = case["idx"]
        defs = " ".join("--defsym %s=0x%x" % (n, a) for a, n in case["symb"].items())
        cet = "-fcf-protection=full" if case["cet"] else "-fcf-protection=none"
        lines.append(
            "gcc $CFLAGS %s -c /w/src/%03d.c -o /w/%03d.o 2>/dev/null || { echo '%03d COMPILE_FAIL'; continue; }"
            % (cet, i, i, i)
        )
        ldscript = "/w/%03d.ld" % i
        if "aux" in case:
            sections = ". = 0x%x; .aux : { *(.text.aux) } . = 0x%x; .f : { *(.text.f) } " % (
                case["aux"], case["addr"]
            )
        else:
            sections = ". = 0x%x; .f : { *(.text.f) } " % case["addr"]
        Path(WORK / ("%03d.ld" % i)).write_text(
            "SECTIONS { " + sections +
            "/DISCARD/ : { *(.text) *(.data) *(.bss) *(.comment) *(.note*) *(.eh_frame) } }\n"
        )
        lines.append(
            "ld -o /w/%03d.elf /w/%03d.o -T %s %s 2>/dev/null || { echo '%03d LINK_FAIL'; continue; }"
            % (i, i, ldscript, defs, i)
        )
        lines.append(
            "objcopy -O binary --only-section=.f /w/%03d.elf /w/%03d.bin 2>/dev/null || { echo '%03d OBJCOPY_FAIL'; continue; }"
            % (i, i, i)
        )
        lines.append("tot=$((tot+1))")
        lines.append(
            "if cmp -s /w/%03d.bin /w/target/%03d.bin; then ok=$((ok+1)); echo '%03d MATCH %s'; else echo '%03d DIFF %s'; fi"
            % (i, i, i, case["kind"], i, case["kind"])
        )
    lines.append('echo "SUMMARY $ok/$tot"')
    script.write_text("\n".join(lines) + "\n")
    script.chmod(0o755)

    (WORK / "target").mkdir()
    for case in cases:
        (WORK / "target" / ("%03d.bin" % case["idx"])).write_bytes(case["target"])

    print("classified %d functions" % len(cases))
    env = dict(os.environ)
    for ver in range(8, 14):
        print("#### gcc:%d" % ver)
        cmd = [
            "docker",
            "run",
            "--rm",
            "-e",
            "CFLAGS=" + " ".join(CFLAGS),
            "-v",
            "%s:/w" % WORK,
            "-w",
            "/w",
            "gcc:%d" % ver,
            "bash",
            "/w/run.sh",
        ]
        out = subprocess.run(cmd, capture_output=True, text=True)
        tail = [l for l in out.stdout.splitlines() if l.startswith("SUMMARY")]
        print(tail[0] if tail else "no summary")
        if out.returncode != 0:
            print(out.stderr[-500:], file=sys.stderr)


if __name__ == "__main__":
    main()
