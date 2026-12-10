#!/usr/bin/env python3
"""Extract GoldHEN offset tables from the real b18.14 kpayload.

The dispatchers build the table on their own stack. Several table slots are
never written, so a plain call leaks stack garbage into the result. Each call
here runs on a fresh, zero-filled mmap'd thread stack: unwritten slots read 0,
so only genuinely initialized fields survive.

Usage: python3 research/goldhen/zero_stack_extract.py
"""
import ctypes
import json
import pathlib
import struct

ROOT = pathlib.Path(__file__).resolve().parent
RAW = ROOT / "raw" / "kpayload_b18.14.bin"
BASE = 0x926200000

libc = ctypes.CDLL("libc.so.6", use_errno=True)
libc.mmap.restype = ctypes.c_void_p
libc.mmap.argtypes = [ctypes.c_void_p, ctypes.c_size_t, ctypes.c_int,
                      ctypes.c_int, ctypes.c_int, ctypes.c_long]
libc.memmove.argtypes = [ctypes.c_void_p, ctypes.c_void_p, ctypes.c_size_t]

libpthread = ctypes.CDLL("libpthread.so.0", use_errno=True)
libpthread.pthread_attr_init.argtypes = [ctypes.c_void_p]
libpthread.pthread_attr_setstack.argtypes = [ctypes.c_void_p, ctypes.c_void_p, ctypes.c_size_t]
libpthread.pthread_create.argtypes = [ctypes.POINTER(ctypes.c_ulong), ctypes.c_void_p,
                                      ctypes.c_void_p, ctypes.c_void_p]
libpthread.pthread_join.argtypes = [ctypes.c_ulong, ctypes.c_void_p]

STACK_SIZE = 1 << 20


def load_payload():
    raw = RAW.read_bytes()
    libc.mmap(ctypes.c_void_p(BASE), 0x100000, 7, 0x32 | 0x100000, -1, 0)
    ctypes.memmove(BASE, raw, len(raw))


def call_zero_stack(fn_addr, code, count):
    """Call fn(out, code) on a fresh zeroed stack; return count u32 values."""
    result = {}

    @ctypes.CFUNCTYPE(ctypes.c_void_p, ctypes.c_void_p)
    def worker(_arg):
        out = ctypes.create_string_buffer(count * 4)
        fn = ctypes.CFUNCTYPE(ctypes.c_void_p, ctypes.c_void_p, ctypes.c_uint16)(fn_addr)
        fn(out, code)
        result["v"] = list(struct.unpack(f"<{count}I", out.raw))
        return None

    attr = ctypes.create_string_buffer(64)
    libpthread.pthread_attr_init(attr)
    stack = libc.mmap(None, STACK_SIZE, 3, 0x22, -1, 0)  # PROT_READ|WRITE, MAP_PRIVATE|ANON
    if stack in (None, ctypes.c_void_p(-1).value):
        raise OSError("stack mmap failed")
    if libpthread.pthread_attr_setstack(attr, ctypes.c_void_p(stack), STACK_SIZE) != 0:
        raise OSError("pthread_attr_setstack failed")
    tid = ctypes.c_ulong()
    if libpthread.pthread_create(ctypes.byref(tid), attr, worker, None) != 0:
        raise OSError("pthread_create failed")
    libpthread.pthread_join(tid, None)
    libc.munmap(ctypes.c_void_p(stack), STACK_SIZE)
    return result["v"]


CODES = [
    0x1f9, 0x1fb, 0x29f, 0x2a0, 0x2bc, 0x2bd, 0x2be, 0x2ee, 0x2ef, 0x2f3,
    0x320, 0x321, 0x323, 0x352, 0x354, 0x384, 0x387, 0x388, 0x3b6, 0x3b7,
    0x3c0, 0x3e8, 0x3e9, 0x41a, 0x42e, 0x42f, 0x44c, 0x44e, 0x47e, 0x480,
    0x4b0, 0x4b2, 0x4e2, 0x4e4, 0x514, 0x516, 0x518, 0x546, 0x548, 0x578,
    0x57a,
]


def extract(name, fn_offset, count):
    load_payload()
    out = {}
    for code in CODES:
        out[f"{code:#x}"] = call_zero_stack(BASE + fn_offset, code, count)
    path = ROOT / "raw" / f"{name}_offsets_zerostack.json"
    path.write_text(json.dumps(out, indent=0) + "\n")
    print(f"{name}: {len(out)} firmwares -> {path.name}")
    return out


if __name__ == "__main__":
    g = extract("goldhen", 0x5ffe, 114)
    k = extract("ksdk", 0x6524, 77)
    p = extract("proc", 0x67b7, 4)
    print("13.00 goldhen first 8:", [hex(x) for x in g["0x514"][:8]])
    print("13.52 goldhen first 8:", [hex(x) for x in g["0x548"][:8]])
    print("13.52 proc:", [hex(x) for x in p["0x548"]])
