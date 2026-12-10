#!/usr/bin/env python3
"""Reconstruct GoldHEN's 114-dword offset table statically from the
decompiled per-firmware case functions (no execution, no stack garbage)."""
import re, pathlib, struct, json

ROOT = pathlib.Path(__file__).resolve().parent
DEC = ROOT / "decompiled" / "functions"
RAW = (ROOT / "raw" / "kpayload_b18.14.bin").read_bytes()
BASE = 0x100000

TYPE_SIZE = {"undefined1":1, "undefined2":2, "undefined4":4, "undefined8":8,
             "undefined *":8, "char *":8, "long":8, "int":4, "uint":4, "byte":1}

DECL = re.compile(r'^\s*(undefined[1248]|undefined\s*\*|char\s*\*|long|int|uint|byte)\s*(local_[0-9a-f]+)(?:\s*\[(\d+)\])?;', re.M)
ASSIGN = re.compile(r'^\s*(local_[0-9a-f]+)\s*=\s*([^;]+);', re.M)
MEMCPY = re.compile(r'FUN_00105fe7\(\s*(local_[0-9a-f]+)\s*,\s*&?(?:DAT|s)_([0-9a-f]+)(?:\s*\+\s*(0x[0-9a-f]+|\d+))?\s*,\s*(\d+)\s*\);')

def decls(text):
    out = {}
    for typ, name, arr in DECL.findall(text):
        t = re.sub(r'\s+', ' ', typ)
        size = TYPE_SIZE[t]
        if arr: size *= int(arr)
        out[name] = size
    return out

def parse_case(addr):
    path = DEC / f"{addr:08x}_FUN_{addr:08x}.c"
    text = path.read_text()
    sizes = decls(text)
    buf = bytearray(0x1c8)
    base = 0x1e0
    warnings = []
    for name, expr in ASSIGN.findall(text):
        if name not in sizes:
            warnings.append(f"no decl {name}"); continue
        expr = expr.strip()
        off = base - int(name[6:], 16)
        size = sizes[name]
        m = re.fullmatch(r'&?DAT_([0-9a-f]+)', expr)
        if m:
            val = int(m.group(1), 16)
            buf[off:off+8] = val.to_bytes(8, 'little'); continue
        m = re.match(r'&?s_[A-Za-z0-9_]*_([0-9a-f]+)\s*\+\s*(0x[0-9a-f]+|\d+)', expr)
        if m:
            val = int(m.group(1), 16) + int(m.group(2), 0)
            buf[off:off+8] = val.to_bytes(8, 'little'); continue
        try:
            val = int(expr, 0)
        except ValueError:
            warnings.append(f"expr {name} = {expr}"); continue
        buf[off:off+size] = (val & ((1 << (size*8))-1)).to_bytes(size, 'little')
    for name, sym, extra, n in MEMCPY.findall(text):
        off = base - int(name[6:], 16)
        src = int(sym, 16) + (int(extra, 0) if extra else 0)
        n = int(n)
        buf[off:off+n] = RAW[src-BASE:src-BASE+n]
    vals = list(struct.unpack("<114I", bytes(buf)))
    return vals, warnings

if __name__ == "__main__":
    for code, addr in (("0x514", 0x10a3dd), ("0x548", 0x10b685), ("0x1f9", 0x10c92d)):
        vals, warn = parse_case(addr)
        print(code, "first8", [hex(x) for x in vals[:8]])
        print("  indices 21,24,42,65:", [hex(vals[i]) for i in (21,24,42,65)])
        print("  68-71:", [hex(vals[i]) for i in (68,69,70,71)])
        print("  warnings:", warn)
        json.dump(vals, open(ROOT/"raw"/f"goldhen_static_{code}.json","w"), indent=0)

CASE = {
    0x1f9: 0x10c92d, 0x1fb: 0x10c92d,
    0x29f: 0x10cf2d, 0x2a0: 0x10d54d,
    0x2bc: 0x10db6d, 0x2bd: 0x10db6d, 0x2be: 0x10db6d,
    0x2ee: 0x10e194, 0x2ef: 0x10e7d8, 0x2f3: 0x10ee1c,
    0x320: 0x10f443, 0x321: 0x10fa64, 0x323: 0x1100a2,
    0x352: 0x1106e0, 0x354: 0x110d1e, 0x384: 0x11135c,
    0x387: 0x11197d, 0x388: 0x111fbb, 0x3b6: 0x1125f9,
    0x3b7: 0x112c31, 0x3c0: 0x113269, 0x3e8: 0x106c2b,
    0x3e9: 0x107246, 0x41a: 0x107861, 0x42e: 0x107e93,
    0x42f: 0x107e93, 0x44c: 0x1084c5, 0x44e: 0x108afd,
    0x47e: 0x109135, 0x480: 0x109135, 0x4b0: 0x10976d,
    0x4b2: 0x10976d, 0x4e2: 0x109da5, 0x4e4: 0x109da5,
    0x514: 0x10a3dd, 0x516: 0x10aa15, 0x518: 0x10aa15,
    0x546: 0x10b04d, 0x548: 0x10b685, 0x578: 0x10bcbd,
    0x57a: 0x10c2f5,
}


def build_all():
    out = {}
    for code, addr in CASE.items():
        vals, warn = parse_case(addr)
        if warn:
            raise SystemExit(f"unparsed fields for {code:#x}: {warn}")
        out[f"{code:#x}"] = vals
    (ROOT / "raw" / "goldhen_offsets_static.json").write_text(
        json.dumps(out, indent=0) + "\n")
    return out
