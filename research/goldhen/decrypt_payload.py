#!/usr/bin/env python3
"""Decrypt + decompress the embedded GoldHEN kpayload from the real loader.

Verified against the shipped b18.14 loader:
  loader maps at 0x926200000, entry 0x9262016ab
  key    = table_decode(0x48d40 dwords, 0x48d60 masks, 0x48d80 bytes)
           XOR SHA256(loader[0:0x7894])   (decoder at loader+0x16db)
  nonce  = loader[0x48dc0:0x48dc0+12]
  length = u32 at loader+0x486fc (0x40e5c)
  ChaCha20 at loader+0x55b(key, nonce, 1, buf, len)
  plaintext starts with zlib 78da -> 640536 bytes, adler f50f6aea
"""
import ctypes, hashlib, pathlib, struct, zlib

ROOT = pathlib.Path(__file__).resolve().parent
LOADER = ROOT.parent.parent / "slopbreak/host/legacy/includes/payloads/HEN/goldhen_v2.4b18.14.bin"
BASE = 0x926200000
OUT = ROOT / "raw" / "kpayload_b18.14.bin"

libc = ctypes.CDLL("libc.so.6", use_errno=True)
libc.mmap.restype = ctypes.c_void_p
libc.mmap.argtypes = [ctypes.c_void_p, ctypes.c_size_t, ctypes.c_int,
                      ctypes.c_int, ctypes.c_int, ctypes.c_long]


def main():
    blob = LOADER.read_bytes()
    print("loader", len(blob), hashlib.sha256(blob).hexdigest())
    libc.mmap(ctypes.c_void_p(BASE), 0x80000, 7, 0x32 | 0x100000, -1, 0)
    ctypes.memmove(BASE, blob, len(blob))

    length = struct.unpack_from("<I", blob, 0x486FC)[0]
    nonce = bytes(blob[0x48DC0:0x48DC0 + 12])
    # The loader decodes its key from tables at 0x48d40/0x48d60/0x48d80
    # (function at loader+0x16db), then XORs it with SHA256(image[:0x7894])
    # before ChaCha20. This reproduces the key used by the shipped payload.
    dwords = struct.unpack_from("<8I", blob, 0x48D40)
    mask = blob[0x48D60:0x48D60 + 32]
    data = blob[0x48D80:0x48D80 + 32]
    base = bytes(((dwords[i >> 2] >> (8 * (i & 3))) & 0xFF) ^ data[i] ^ mask[i]
                 for i in range(32))
    seed = hashlib.sha256(blob[:0x7894]).digest()
    key = bytes(x ^ y for x, y in zip(base, seed))
    ct = bytes(blob[0x78A0:0x78A0 + length])
    print("length", hex(length), "key", key.hex(), "nonce", nonce.hex())

    buf = ctypes.create_string_buffer(ct, len(ct))
    fn = ctypes.CFUNCTYPE(ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p,
                         ctypes.c_uint64, ctypes.c_void_p, ctypes.c_size_t)(BASE + 0x55B)
    fn(key, nonce, 1, buf, length)
    plain = buf.raw[:length]
    print("zlib header", plain[:2].hex())
    data = zlib.decompress(plain)
    print("kpayload", len(data), hashlib.sha256(data).hexdigest(),
          "adler", hex(zlib.adler32(data)))

    OUT.write_bytes(data)
    if OUT.read_bytes() != data:
        raise SystemExit("kpayload writeback mismatch")
    print("wrote", OUT)


if __name__ == "__main__":
    main()
