#!/usr/bin/env python3
"""Lift the shipped GoldHEN kpayload into editable assembly source.

Deliverable: ``source_asm/`` -- one file per function, real mnemonics, symbolic
branch targets, named rip-relative data symbols, a generated linker script and
a Makefile.  ``make`` reproduces the shipped image byte-for-byte.

Verification:
1. slot audit -- each non-branch instruction is assembled alone in a fixed
   16-byte slot so a wrong encoding cannot hide behind its neighbour;
2. whole-image audit -- the symbolic source is assembled, linked at the
   original virtual address and compared with the shipped image;
3. tree audit -- the delivered per-function tree is built with make and the
   output hash is compared with the shipped image.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import struct
import subprocess
import tempfile
from pathlib import Path

from capstone import CS_ARCH_X86, CS_MODE_64, Cs
from capstone.x86 import X86_OP_IMM, X86_OP_MEM, X86_REG_RIP

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
DATA = ROOT / "data"
OUT = ROOT / "source_asm"
ORIGINAL = ROOT.parent / "raw" / "kpayload_b18.14.elfwrap"
IMAGE_BASE = 0x100000

BRANCH = {
    "call", "jmp", "je", "jz", "jne", "jnz", "ja", "jae", "jb", "jbe",
    "jc", "jcxz", "jecxz", "jrcxz", "jg", "jge", "jl", "jle", "jna",
    "jnae", "jnb", "jnbe", "jnc", "jng", "jnge", "jnl", "jnle", "jno",
    "jnp", "jns", "jo", "jp", "jpe", "jpo", "js",
}
JCC_SHORT = set(range(0x70, 0x80)) | {0xE3}
JCC_NEAR = set(range(0x80, 0x90))


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def load_image() -> tuple[bytes, bytes, int]:
    raw = ORIGINAL.read_bytes()
    (e_phoff,) = struct.unpack_from("<Q", raw, 0x20)
    e_phentsize, e_phnum = struct.unpack_from("<HH", raw, 0x36)
    phdrs = [
        struct.unpack_from("<IIQQQQQQ", raw, e_phoff + i * e_phentsize)
        for i in range(e_phnum)
    ]
    _ptype, _flags, off, vaddr, _paddr, filesz, _memsz, _align = phdrs[0]
    return raw, raw[off:off + filesz], vaddr


def parse_disassembly() -> tuple[list[dict], dict[int, tuple[bytes, str]]]:
    functions: list[dict] = []
    current: dict | None = None
    seen: dict[int, tuple[bytes, str]] = {}
    for line in (DATA / "disassembly.txt").read_text(errors="replace").splitlines():
        if not line or line.startswith("#"):
            continue
        if line.startswith("FUNC "):
            _, address, body_bytes, block_count, name = line.split(maxsplit=4)
            current = {
                "address": int(address, 16),
                "body_bytes": int(body_bytes),
                "block_count": int(block_count),
                "ghidra_name": name,
                "instructions": [],
            }
            functions.append(current)
            continue
        if line.startswith("END "):
            current = None
            continue
        if current is None or "\t" not in line:
            continue
        address, raw_bytes, text = line.split("\t", 2)
        addr = int(address, 16)
        code = bytes.fromhex(raw_bytes)
        if addr in seen:
            if seen[addr][0] != code:
                raise SystemExit(f"conflicting duplicate instruction at 0x{addr:x}")
            current["instructions"].append((addr, code, text))
            continue
        seen[addr] = (code, text)
        current["instructions"].append((addr, code, text))
    return functions, seen


def build_symbols(functions: list[dict], symbols: dict) -> dict[int, str]:
    by_address = {int(s["address"], 16): s for s in symbols["symbols"]}
    names: dict[int, str] = {}
    used: set[str] = set()
    for fn in functions:
        addr = fn["address"]
        record = by_address.get(addr) or {}
        name = re.sub(r"[^0-9A-Za-z_]", "_", record.get("inferred_name") or f"sub_{addr:x}")
        candidate = f"f_{name}"
        suffix = 1
        while candidate in used:
            suffix += 1
            candidate = f"f_{name}_{suffix}"
        used.add(candidate)
        names[addr] = candidate
    return names


def function_ranges(functions, seen) -> list[tuple[int, int, dict]]:
    out = []
    for fn in functions:
        addrs = [a for a, _, _ in fn["instructions"]]
        if addrs:
            out.append((min(addrs), max(addrs) + len(seen[max(addrs)][0]), fn))
    out.sort()
    return out


def gap_ranges(ranges, base, end) -> list[tuple[int, int]]:
    gaps = []
    cursor = base
    for start, stop, _ in ranges:
        if start > cursor:
            gaps.append((cursor, start))
        cursor = max(cursor, stop)
    if cursor < end:
        gaps.append((cursor, end))
    return gaps


class Lifter:
    def __init__(self, image: bytes, base: int):
        self.image = image
        self.base = base
        self.end = base + len(image)
        self.cs = Cs(CS_ARCH_X86, CS_MODE_64)
        self.cs.detail = True
        self.demoted: dict[int, str] = {}
        self.data_labels: set[int] = set()
        self.owner: dict[int, int] = {}
        self.split_sections = False

    def in_image(self, address: int) -> bool:
        return self.base <= address < self.end

    def decode(self, address: int, code: bytes):
        insns = list(self.cs.disasm(code, address))
        if len(insns) != 1 or insns[0].size != len(code):
            return None
        return insns[0]

    def demote(self, address: int, reason: str) -> None:
        self.demoted.setdefault(address, reason)

    def text(self, address: int, code: bytes, symbolic: bool) -> tuple[str, str]:
        if address in self.demoted:
            return self.byte_form(code), "byte"
        insn = self.decode(address, code)
        if insn is None:
            self.demote(address, "capstone-decode")
            return self.byte_form(code), "byte"
        mnem = insn.mnemonic
        if mnem in BRANCH and insn.operands and insn.operands[0].type == X86_OP_IMM:
            if not symbolic:
                return self.byte_form(code), "branch"
            target = insn.operands[0].imm
            if not self.in_image(target):
                return self.byte_form(code), "branch-external"
            same = (not self.split_sections) or self.owner.get(target) == self.owner.get(address)
            near = (code[0] == 0x0F and len(code) > 1 and code[1] in JCC_NEAR) or code[0] in (0xE9, 0xE8)
            if near and same:
                return self.explicit_near(mnem, target), "branch-near"
            if near:
                return f"    {mnem} a_{target:x}", "branch-near-external"
            if same:
                return self.explicit_short(mnem, target, code[0]), "branch-short"
            disp = target - (address + len(code))
            return (
                f"    .byte 0x{code[0]:02x}, 0x{disp & 0xff:02x}  # a_{target:x}",
                "branch-short-external",
            )
        if mnem.startswith(("rep", "repne")):
            self.demote(address, "string-prefix")
            return self.byte_form(code), "byte"
        operands = insn.op_str
        if symbolic:
            rip_ops = [
                op for op in insn.operands
                if op.type == X86_OP_MEM and op.mem.base == X86_REG_RIP
            ]
            if rip_ops:
                target = address + insn.size + rip_ops[0].mem.disp
                if target in self.data_labels:
                    operands = re.sub(
                        r"\[rip[^\]]*\]", f"[rip + d_{target:x}]", operands, count=1
                    )
                    return f"    {mnem} {operands}", "mnemonic-rip-symbolic"
        return f"    {mnem} {operands}".rstrip(), "mnemonic"

    def explicit_near(self, mnem: str, target: int) -> str:
        opcode = {
            "call": "0xe8", "jmp": "0xe9", "jz": "0x0f, 0x84", "je": "0x0f, 0x84",
            "jnz": "0x0f, 0x85", "jne": "0x0f, 0x85", "ja": "0x0f, 0x87",
            "jae": "0x0f, 0x83", "jb": "0x0f, 0x82", "jbe": "0x0f, 0x86",
            "jc": "0x0f, 0x82", "jg": "0x0f, 0x8f", "jge": "0x0f, 0x8d",
            "jl": "0x0f, 0x8c", "jle": "0x0f, 0x8e", "jna": "0x0f, 0x86",
            "jnae": "0x0f, 0x82", "jnb": "0x0f, 0x83", "jnbe": "0x0f, 0x87",
            "jnc": "0x0f, 0x83", "jng": "0x0f, 0x8e", "jnge": "0x0f, 0x8c",
            "jnl": "0x0f, 0x8d", "jnle": "0x0f, 0x8f", "jno": "0x0f, 0x81",
            "jnp": "0x0f, 0x8b", "jns": "0x0f, 0x89", "jo": "0x0f, 0x80",
            "jp": "0x0f, 0x8a", "jpe": "0x0f, 0x8a", "jpo": "0x0f, 0x8b",
            "js": "0x0f, 0x88",
        }[mnem]
        return f"    .byte {opcode}\n    .long a_{target:x} - . - 4"

    def explicit_short(self, mnem: str, target: int, opcode: int) -> str:
        return (
            f"    .byte 0x{opcode:02x}\n"
            f"    .byte (a_{target:x} - . - 1) & 0xff"
        )

    @staticmethod
    def byte_form(code: bytes) -> str:
        return "    .byte " + ", ".join(f"0x{b:02x}" for b in code)


def data_targets(seen, image, base, lifter: Lifter, gaps) -> set[int]:
    targets = set()
    for address, (code, _) in seen.items():
        insn = lifter.decode(address, code)
        if insn is None:
            continue
        for op in insn.operands:
            if op.type == X86_OP_MEM and op.mem.base == X86_REG_RIP:
                target = address + insn.size + op.mem.disp
                if any(lo <= target < hi for lo, hi in gaps):
                    targets.add(target)
    return targets


def emit_gap(lines, start, stop, image, base, targets) -> None:
    points = sorted(t for t in targets if start <= t < stop)
    if start not in points:
        points.insert(0, start)
    for index, point in enumerate(points):
        end = points[index + 1] if index + 1 < len(points) else stop
        lines.append(f".globl d_{point:x}")
        lines.append(f"d_{point:x}:")
        block = image[point - base:end - base]
        for i in range(0, len(block), 16):
            lines.append("    .byte " + ", ".join(f"0x{b:02x}" for b in block[i:i + 16]))


def symbol_defs(targets) -> str:
    return "# data labels are defined at their exact offsets by the source tree\n"


def slot_audit(seen, image, base, lifter: Lifter, work: Path) -> list[int]:
    lines = [
        "    .intel_syntax noprefix",
        '    .section .payload, "awx"',
        "audit:",
    ]
    for index, address in enumerate(sorted(seen)):
        code, _ = seen[address]
        lines.append(f"    .org 0x{index * 16:x}")
        asm, _ = lifter.text(address, code, symbolic=False)
        lines.append(asm)
    source = work / "slots.S"
    source.write_text("\n".join(lines) + "\n")
    obj = work / "slots.o"
    elf = work / "slots.elf"
    binary = work / "slots.bin"
    script = work / "slots.ld"
    script.write_text(
        "SECTIONS {\n"
        f"  . = 0x{base:x};\n"
        "  .payload : { *(.payload) }\n"
        "  /DISCARD/ : { *(*) }\n"
        "}\n"
    )
    subprocess.run(["as", "--64", "-I", str(work), "-o", str(obj), str(source)], check=True)
    subprocess.run(["ld", "-T", str(script), "-o", str(elf), str(obj)], check=True)
    subprocess.run(
        ["objcopy", "-O", "binary", "--only-section=.payload", str(elf), str(binary)],
        check=True,
    )
    built = binary.read_bytes()
    bad = []
    for index, address in enumerate(sorted(seen)):
        code, _ = seen[address]
        start = index * 16
        if built[start:start + len(code)] != code:
            bad.append(address)
    return bad


def run_slot_audit(seen, image, base, lifter: Lifter, verbose: bool) -> None:
    with tempfile.TemporaryDirectory(prefix="gh-slots-") as tmp:
        work = Path(tmp)
        for attempt in range(1, 40):
            bad = slot_audit(seen, image, base, lifter, work)
            if verbose:
                print(f"slot pass {attempt}: {len(bad)} instruction(s) differ", flush=True)
            if not bad:
                return
            for address in bad[:30]:
                if verbose:
                    print(f"  slot 0x{address:x}: {seen[address][1]}", flush=True)
            for address in bad:
                if address in lifter.demoted:
                    raise SystemExit(f"0x{address:x} still differs after demotion")
                lifter.demote(address, "slot-encoding")
        raise SystemExit("slot audit did not converge")


def symbolic_source(functions, seen, names, image, base, lifter: Lifter, targets) -> str:
    func_names = {fn["address"]: names[fn["address"]] for fn in functions}
    lines = [
        '    .include "symbols.inc"',
        "    .intel_syntax noprefix",
        '    .section .payload, "awx"',
        "    .globl payload_image",
        "payload_image:",
    ]
    cursor = base
    for address in sorted(seen):
        code, _ = seen[address]
        if address > cursor:
            emit_gap(lines, cursor, address, image, base, targets)
        if address in func_names:
            lines.append(f"    .globl {func_names[address]}")
            lines.append(f"{func_names[address]}:")
        lines.append(f"a_{address:x}:")
        asm, _ = lifter.text(address, code, symbolic=True)
        lines.append(asm)
        cursor = max(cursor, address + len(code))
    if cursor < base + len(image):
        emit_gap(lines, cursor, base + len(image), image, base, targets)
    return "\n".join(lines) + "\n"


def build_one(source: Path, work: Path, name: str, base: int) -> bytes:
    obj = work / f"{name}.o"
    elf = work / f"{name}.elf"
    binary = work / f"{name}.bin"
    script = work / f"{name}.ld"
    script.write_text(
        "SECTIONS {\n"
        f"  . = 0x{base:x};\n"
        "  .payload : { *(.payload) }\n"
        "  /DISCARD/ : { *(*) }\n"
        "}\n"
    )
    subprocess.run(["as", "--64", "-I", str(work), "-o", str(obj), str(source)], check=True)
    subprocess.run(["ld", "-T", str(script), "-o", str(elf), str(obj)], check=True)
    subprocess.run(
        ["objcopy", "-O", "binary", "--only-section=.payload", str(elf), str(binary)],
        check=True,
    )
    return binary.read_bytes()


def whole_image(functions, seen, names, image, base, lifter: Lifter, verbose: bool) -> None:
    ranges = function_ranges(functions, seen)
    gaps = gap_ranges(ranges, base, base + len(image))
    targets = data_targets(seen, image, base, lifter, gaps)
    lifter.data_labels = targets
    with tempfile.TemporaryDirectory(prefix="gh-whole-") as tmp:
        work = Path(tmp)
        (work / "symbols.inc").write_text(symbol_defs(targets))
        for attempt in range(1, 40):
            source = work / "symbolic.S"
            source.write_text(symbolic_source(functions, seen, names, image, base, lifter, targets))
            built = build_one(source, work, "symbolic", base)
            if built == image:
                if verbose:
                    print(f"whole-image pass {attempt}: byte-identical", flush=True)
                return
            diff = next(
                (i for i in range(min(len(built), len(image))) if built[i] != image[i]),
                min(len(built), len(image)),
            )
            address = base + diff
            if verbose:
                print(
                    f"whole-image pass {attempt}: first diff 0x{address:x}"
                    f" ({len(built)} vs {len(image)} bytes)",
                    flush=True,
                )
            owner = next(
                ((lo, hi) for lo, hi, _ in ranges if lo <= address < hi), None
            )
            if owner is None:
                raise SystemExit(f"diff 0x{address:x} outside functions")
            candidates = [
                a for a, (code, _) in seen.items()
                if owner[0] <= a <= address < a + len(code)
            ]
            if not candidates:
                raise SystemExit(f"diff 0x{address:x} not inside an instruction")
            lifter.demote(candidates[0], "whole-image")
            if verbose:
                original = image[address - base:address - base + 8].hex()
                produced = built[diff:diff + 8].hex() if diff < len(built) else ""
                print(f"  original {original} produced {produced}", flush=True)
                print(f"  demoted 0x{candidates[0]:x}: {seen[candidates[0]][1]}", flush=True)
        raise SystemExit("whole-image audit did not converge")


def emit_tree(functions, seen, names, image, base, lifter: Lifter, targets) -> dict:
    lifter.split_sections = True
    OUT.mkdir(exist_ok=True)
    for stale in OUT.glob("*.S"):
        stale.unlink()
    header = (
        "/* GoldHEN 2.4b18.14 -- lifted assembly.\n"
        " * Generated from the shipped payload by decompile/lift_source.py.\n"
        " * Edit instructions here; labels and data symbols are symbolic.\n"
        " */\n"
        '    .include "symbols.inc"\n'
        "    .intel_syntax noprefix\n"
    )
    ranges = function_ranges(functions, seen)
    gaps = gap_ranges(ranges, base, base + len(image))
    owner = {}
    for lo, hi, _ in ranges:
        for address in sorted(seen):
            if lo <= address < hi:
                owner[address] = (lo, hi)
    cross_targets = set()
    for address, (code, _) in seen.items():
        insn = lifter.decode(address, code)
        if insn is None:
            continue
        if insn.operands and insn.operands[0].type == X86_OP_IMM and insn.mnemonic in BRANCH:
            target = insn.operands[0].imm
            if lifter.in_image(target) and owner.get(target) != owner.get(address):
                cross_targets.add(target)
    files = []
    for start, stop, fn in ranges:
        name = names[fn["address"]]
        body = [header, f'    .section .k_{start:x}, "ax"', f"    .globl {name}", f"{name}:"]
        cursor = start
        for address in sorted(a for a in seen if start <= a < stop):
            if address > cursor:
                block = image[cursor - base:address - base]
                for i in range(0, len(block), 16):
                    body.append("    .byte " + ", ".join(f"0x{b:02x}" for b in block[i:i + 16]))
            code, _ = seen[address]
            if address in cross_targets:
                body.append(f"    .globl a_{address:x}")
            body.append(f"a_{address:x}:")
            asm, _ = lifter.text(address, code, symbolic=True)
            body.append(asm)
            cursor = max(cursor, address + len(code))
        if cursor < stop:
            block = image[cursor - base:stop - base]
            for i in range(0, len(block), 16):
                body.append("    .byte " + ", ".join(f"0x{b:02x}" for b in block[i:i + 16]))
        path = OUT / f"{fn['address']:08x}_{name}.S"
        path.write_text("\n".join(body) + "\n")
        files.append({"file": path.name, "address": start, "bytes": stop - start})

    (OUT / "symbols.inc").write_text(symbol_defs(targets))
    data_entries = []
    for index, (start, stop) in enumerate(gaps):
        section = f".k_{start:x}"
        body = [header, f'    .section {section}, "a"']
        emit_gap(body, start, stop, image, base, targets)
        name = f"{start:08x}_d.S"
        (OUT / name).write_text("\n".join(body) + "\n")
        data_entries.append((section, start))
        files.append({"file": name, "address": start, "bytes": stop - start})

    script = [
        "SECTIONS {",
        f"  . = 0x{base:x};",
        "  .payload : { *(.k_*) }",
        "  /DISCARD/ : { *(*) }",
        "}",
    ]
    (OUT / "link.ld").write_text("\n".join(script) + "\n")

    makefile = """# Rebuild the GoldHEN 2.4b18.14 kpayload image from lifted source.
AS      := as
LD      := ld
OBJCOPY := objcopy
SRC     := $(sort $(wildcard *.S))
OBJ     := $(SRC:.S=.o)

all: payload.bin

%.o: %.S
\t$(AS) --64 -o $@ $<

payload.elf: $(OBJ) link.ld
\t$(LD) -T link.ld -o $@ $(OBJ)

payload.bin: payload.elf
\t$(OBJCOPY) -O binary --only-section=.payload $< $@

clean:
\trm -f $(OBJ) payload.elf payload.bin

.PHONY: all clean
"""
    (OUT / "Makefile").write_text(makefile)
    return {"files": files, "gaps": len(gaps)}


def verify_tree() -> dict:
    subprocess.run(["make", "-s", "clean"], cwd=OUT, check=False, capture_output=True)
    proc = subprocess.run(["make", "-s", "-j4"], cwd=OUT, capture_output=True, text=True)
    if proc.returncode:
        raise SystemExit(f"tree build failed:\n{proc.stdout}\n{proc.stderr}")
    built = (OUT / "payload.bin").read_bytes()
    _raw, image, base = load_image()
    if built != image:
        diff = next((i for i in range(min(len(built), len(image))) if built[i] != image[i]), None)
        raise SystemExit(
            f"tree build differs: {len(built)} vs {len(image)} bytes"
            + (f", first diff 0x{base + diff:x}" if diff is not None else "")
        )
    return {"tree_sha256": sha256(built), "bytes": len(built)}


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--quiet", action="store_true")
    args = parser.parse_args()
    raw, image, base = load_image()
    functions, seen = parse_disassembly()
    symbols = json.loads((ROOT / "symbols.json").read_text())
    ranges = function_ranges(functions, seen)
    owner = {}
    for lo, hi, _ in ranges:
        for address in seen:
            if lo <= address < hi:
                owner[address] = lo
    names = build_symbols(functions, symbols)
    lifter = Lifter(image, base)
    lifter.owner = owner
    run_slot_audit(seen, image, base, lifter, not args.quiet)
    whole_image(functions, seen, names, image, base, lifter, not args.quiet)

    methods = {"mnemonic": 0, "mnemonic-rip-symbolic": 0, "branch": 0,
               "branch-near": 0, "branch-short": 0, "byte": 0}
    for address in sorted(seen):
        _, method = lifter.text(address, seen[address][0], symbolic=True)
        methods[method] = methods.get(method, 0) + 1
    report = {
        "source_sha256": sha256(raw),
        "image_sha256": sha256(image),
        "image_bytes": len(image),
        "functions": len(functions),
        "instructions": len(seen),
        "methods": methods,
        "demotions": {f"0x{a:x}": r for a, r in sorted(lifter.demoted.items())},
    }
    if not args.check:
        ranges = function_ranges(functions, seen)
        gaps = gap_ranges(ranges, base, base + len(image))
        targets = data_targets(seen, image, base, lifter, gaps)
        lifter.data_labels = targets
        report["tree"] = emit_tree(functions, seen, names, image, base, lifter, targets)
        report["verify"] = verify_tree()
        (ROOT / "source_asm_report.json").write_text(json.dumps(report, indent=1) + "\n")
    if not args.quiet:
        print(json.dumps({k: report[k] for k in ("instructions", "methods")}, indent=1))
        print("demotions:", len(report["demotions"]))
        print("image sha256:", report["image_sha256"])
        print("tree verify:", report.get("verify"))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
