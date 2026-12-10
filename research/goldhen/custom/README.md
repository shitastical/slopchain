# Custom GoldHEN base

This is the verified, modifiable base for the **real closed-source GoldHEN
2.4b18.14** payload. It is built from the shipped loader in
`slopbreak/host/legacy/includes/payloads/HEN/goldhen_v2.4b18.14.bin`, the
decrypted `raw/kpayload_b18.14.bin`, and the recovered `offsets.json` tables.

It deliberately does **not** use OpenGoldHEN as a base. OpenGoldHEN is only a
cross-check: its checked-in tables agree with ours wherever they overlap, but it
does not cover 13.52 and newer firmwares, and its payload/source has been
reported as broken. Nothing here is vendored from it.

## What is verified

- The shipped loader is 298,776 bytes, SHA-256
  `c5480587d99efc2e3cc132352d9b7cf052dd3068280f1686e7fbb37d57e9ba8b`.
- The decrypted kpayload is 640,536 bytes, SHA-256
  `15ea25d9a63a10a70959115ac42bcc6c08d4c656641e2aec3499009adea50edd`.
- `unpack_loader()` decrypts the loader to exactly that kpayload.
- `pack_loader(payload, loader, level=7)` reproduces the shipped loader
  **byte-for-byte**. `roundtrip_original()` asserts this.
- A one-byte-larger payload repacks with zlib level 9, decrypts back to the
  modified payload, and leaves spare ciphertext capacity.
- An oversized payload is refused instead of overwriting loader code.
- The pure-Python ChaCha20 implementation matches the RFC 8439 test vector.
- All 41 firmware entries (`5.05` … `14.02`) have all four tables with the
  expected lengths; `firmware.validate()` fails closed on any missing or
  malformed table.

Run the tests:

```sh
.venv/bin/python -m unittest discover -s research/goldhen/custom/tests -v
```

## Files

| file | purpose |
| --- | --- |
| `loader_crypto.py` | pure-Python ChaCha20, loader key derivation, decrypt/repack, exact roundtrip |
| `repack_loader.py` | CLI for inspecting the slot, proving the exact roundtrip, and packing a custom kpayload |
| `firmware.py` | loads and validates `offsets.json`, resolves firmware aliases, reads the four tables |
| `tests/test_custom_base.py` | crypto, capacity, refusal, and firmware-table tests |

## Build a custom loader

```sh
# Inspect the loader's payload slot and key metadata.
.venv/bin/python research/goldhen/custom/repack_loader.py --inspect

# Prove the shipped loader is byte-identical after a repack.
.venv/bin/python research/goldhen/custom/repack_loader.py --verify-exact

# Pack a modified kpayload.  Level 9 is the default because the original slot
# is exactly full at level 7 and level 9 frees about 0x226 bytes.
.venv/bin/python research/goldhen/custom/repack_loader.py \
  --payload /path/to/custom-kpayload.bin \
  --out research/goldhen/custom/out/goldhen_custom.bin
```

The packer keeps the shipped **nonce and tag**. It changes only the length field
at `0x486fc`, the ciphertext at `0x78a0`, and the unused tail of the ciphertext
slot. The loader key is derived from the loader's unchanged prefix
(`0x0..0x7894`), so custom payloads use the same key as the shipped image.

Capacity:

- original ciphertext slot: `0x40e5c` bytes;
- original compressed payload: exactly `0x40e5c` at zlib level 7;
- level 9 leaves about `0x226` bytes of headroom for small changes;
- a payload that still compresses larger than the slot is refused.

## Source fidelity and byte-perfect builds

`../decompiled/` is a complete Ghidra decompilation of the payload: 894
functions, one file per function, plus `index.json`, `case_map.json`, and
`all_functions.c`. It is the best available source-level view and is fully
editable.

It is **not compilable C**. Ghidra emits pseudo-types such as `undefined1` and
`undefined8`, unresolved register-derived values, and calls through generated
names. The shipped payload has no symbols, and the original GoldHEN source and
build flags are private. There is therefore no honest way to compile that C
tree into a byte-identical payload today.

Two different claims must not be mixed:

| claim | status |
| --- | --- |
| Repack the shipped or a custom **kpayload** into a byte-perfect loader | **Yes**, verified |
| Compile the decompiled C into a byte-perfect **payload** | **No**, not from the available artifacts |
| Reproduce the shipped payload **bytes** when no payload change is made | **Yes**, via the shipped loader/kpayload |
| A perfect C source build of GoldHEN | Requires the private original source or a full binary-matching reconstruction with the original toolchain; decompiler output alone is insufficient |

A future source build would need, at minimum:

1. real prototypes and types for every function and global;
2. the original compiler, linker, optimization level, and section layout;
3. every relocation and data reference resolved to the same addresses;
4. byte-level comparison of every function against the shipped payload.

Until those are available, the safe customization path is to patch a raw
kpayload and repack it with this base. That path preserves the loader's crypto
and is tested end to end without claiming a source build that does not exist.

## Firmware tables

`firmware.py` reads the 41 recovered firmware entries and their four tables:

| table | length |
| --- | --- |
| `goldhen` | 114 |
| `ksdk` | 77 |
| `installer` | 5 |
| `proc` | 4 |

Lookups accept both dotted names and system-version aliases, so `13.52`,
`1352`, and the stored alias all resolve to the same entry. The module is used
by tests and can be imported by custom tooling; it does not patch the loader.
