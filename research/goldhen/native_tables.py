#!/usr/bin/env python3
"""Dump ksdk/proc/installer tables by calling the real dispatchers natively.

ksdk   : void(out, code)          at kpayload + 0x6524, 77 u32
proc   : u64 Pair(code)          at kpayload + 0x67b7, 4 u32 returned in RAX:RDX
installer: void(out, code)       at loader + 0x1ede, 5 u32 (u16 + pad in slot 1)
"""
import ctypes, json, pathlib, struct

ROOT = pathlib.Path(__file__).resolve().parent
LOADER = ROOT.parent.parent / "slopbreak/host/legacy/includes/payloads/HEN/goldhen_v2.4b18.14.bin"
KPAYLOAD = ROOT / "raw" / "kpayload_b18.14.bin"
BASE = 0x926200000
LOADER_BASE = 0x926200000

CODES = [0x1f9, 0x1fb, 0x29f, 0x2a0, 0x2bc, 0x2bd, 0x2be, 0x2ee, 0x2ef, 0x2f3,
         0x320, 0x321, 0x323, 0x352, 0x354, 0x384, 0x387, 0x388, 0x3b6, 0x3b7,
         0x3c0, 0x3e8, 0x3e9, 0x41a, 0x42e, 0x42f, 0x44c, 0x44e, 0x47e, 0x480,
         0x4b0, 0x4b2, 0x4e2, 0x4e4, 0x514, 0x516, 0x518, 0x546, 0x548, 0x578, 0x57a]

libc = ctypes.CDLL("libc.so.6", use_errno=True)
libc.mmap.restype = ctypes.c_void_p
libc.mmap.argtypes = [ctypes.c_void_p, ctypes.c_size_t, ctypes.c_int,
                      ctypes.c_int, ctypes.c_int, ctypes.c_long]

CF = ctypes.CFUNCTYPE


class Pair(ctypes.Structure):
    _fields_ = [("a", ctypes.c_uint64), ("b", ctypes.c_uint64)]


def map_blob(path, base):
    data = path.read_bytes()
    libc.mmap(ctypes.c_void_p(base), 0x100000, 7, 0x32 | 0x100000, -1, 0)
    ctypes.memmove(base, data, len(data))


def main():
    map_blob(KPAYLOAD, BASE)
    ksdk_out = CF(ctypes.c_void_p, ctypes.c_void_p, ctypes.c_uint16)(BASE + 0x6524)
    proc_fn = CF(Pair, ctypes.c_uint16)(BASE + 0x67b7)
    ksdk, proc = {}, {}
    for code in CODES:
        out = ctypes.create_string_buffer(77 * 4)
        ksdk_out(out, code)
        ksdk[f"{code:#x}"] = list(struct.unpack("<77I", out.raw))
        r = proc_fn(code)
        proc[f"{code:#x}"] = [r.a & 0xFFFFFFFF, r.a >> 32, r.b & 0xFFFFFFFF, r.b >> 32]

    map_blob(LOADER, LOADER_BASE)
    inst_fn = CF(ctypes.c_void_p, ctypes.c_void_p, ctypes.c_uint16)(LOADER_BASE + 0x1EDE)
    installer = {}
    for code in CODES:
        out = ctypes.create_string_buffer(5 * 4)
        inst_fn(out, code)
        installer[f"{code:#x}"] = list(struct.unpack("<5I", out.raw))

    for name, table in (("ksdk", ksdk), ("proc", proc), ("installer", installer)):
        path = ROOT / "raw" / f"{name}_offsets_native.json"
        path.write_text(json.dumps(table, indent=0) + "\n")
        print(name, len(table), "firmwares ->", path.name)
    print("13.52 ksdk proc installer:",
          hex(ksdk["0x548"][0]), [hex(x) for x in proc["0x548"]],
          [hex(x) for x in installer["0x548"]])


if __name__ == "__main__":
    main()
