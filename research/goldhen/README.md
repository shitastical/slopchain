# GoldHEN 2.4b18.14 — real closed-source payload recovery

This directory contains offsets and a full decompilation recovered from the
**real, closed-source GoldHEN payload**, not from OpenGoldHEN. The shipped
payload in `slopbreak/host/legacy/includes/payloads/HEN/goldhen_v2.4b18.14.bin`
is a loader with an encrypted, compressed kpayload embedded in it.

## Sources (verified)

| file | size | SHA-256 |
| --- | --- | --- |
| `goldhen_v2.4b18.14.bin` (loader) | 298,776 | `c5480587d99efc2e3cc132352d9b7cf052dd3068280f1686e7fbb37d57e9ba8b` |
| `kpayload_b18.14.bin` (decrypted kernel payload) | 640,536 | `15ea25d9a63a10a70959115ac42bcc6c08d4c656641e2aec3499009adea50edd` |
| `kpayload_b18.14.elfwrap` (Ghidra wrapper) | — | `6326af6018feb034e96ed2f9e3a844ea1983feb7864f56501306b150f7078fa0` |

The kpayload plaintext is zlib (`78 da`), decompresses to 640,536 bytes and
its Adler-32 is `f50f6aea`. The flat payload begins with `jmp 0x25f8` and
contains the string `"GoldHEN v2.4b18.14 loaded!"`.

## Loader crypto pipeline (reproducible)

`decrypt_payload.py` performs and checks all of this:

- loader maps at `0x926200000`, entry `0x9262016ab`, main `0x92620157c`;
- encrypted length = u32 at loader `0x486fc` = `0x40e5c`;
- key = `table_decode(0x48d40/0x48d60/0x48d80) XOR SHA256(image[0:0x7894])`,
  i.e. `7e742119c3a277562c716f5ee349be64c4e57b7e02a97e68e4dc1ca4964d5923`
  (the decoder is the function at loader `0x16db`; plain SHA256 of the prefix
  is `d70a2cca...`, the table decode alone is `a97e0dd3...`, and the XOR of
  the two is the real key);
- 12-byte nonce at loader `0x48dc0` = `cf7e71918128a41a2a12ccc8`;
- ChaCha20 at loader `0x55b(key, nonce, 1, buf, len)`;
- the loader's integrity decoder at `0x1724` checks the tag at `0x48da0`
  (`65ec21d69e820ad74767e91b9bd310dd33d760658486f747a3bb668596c42b47`)
  against an HMAC-SHA256 of the nonce with a key schedule built from the
  `GoldHEN\0` seed at `0x48d30`; the decryption above works with the
  shipped tag and does not need to recompute it;
- output is standard zlib, so any zlib implementation decompresses it.

`native_tables.py` calls the payload's own dispatchers natively (ctypes):

- GoldHEN offsets: `kpayload + 0x105ffe` — `void(out, u16 code)`, 114 u32;
- KSDK offsets: `kpayload + 0x106524` — `void(out, u16 code)`, 77 u32;
- proc offsets: `kpayload + 0x1067b7` — `u64 Pair(u16 code)`, 4 u32 in RAX:RDX;
- installer offsets: `loader + 0x1ede` — `void(out, u16 code)`, 5 u32.

The ELF wrapper maps the flat payload at vaddr `0x100000`, so
**vaddr = file offset + 0x100000**.

## Tables and validation

`offsets.json` holds every firmware (41 codes, `505`…`1402`) with four tables
per firmware:

| table | length | source |
| --- | --- | --- |
| `goldhen` | 114 | decompiled per-firmware case functions (static) |
| `ksdk` | 77 | native dispatcher |
| `installer` | 5 | loader dispatcher |
| `proc` | 4 | native return-value dispatcher |

Validation:

- OpenGoldHEN's checked-in tables match **exactly** wherever they overlap:
  **120/120 table files** verified (44 tables absent from OpenGoldHEN;
  13.52 and the newer firmwares are not in it).
- Naive raw calls leak stack garbage into uninitialized slots. The static
  reconstruction parses the decompiled case functions, so every field comes
  from an actual store; no reserved GoldHEN slots remain.
- 13.52 sample: goldhen starts `0x6428bc, 0x642a0e, ...`, ksdk `0x1c0, 0x2e0510, ...`,
  installer `0x2e05f7, 0x3beb, 0x46635c, 0x466364, 0x2bd5ad`,
  proc `0x390, 0x3d4, 0x454, 0x474`.

Reproduce everything with:

```
python3 research/goldhen/extract_offsets.py --verify /path/to/OpenGoldHEN
```

(`decrypt_payload.py` and `static_tables.py` write the intermediate JSON, and
`native_tables.py` dumps the native tables.)

## Decompilation

`decompiled/` is a full Ghidra 12.1.2 decompilation of the recovered kpayload:

- `all_functions.c` — all 894 functions in one file (1.3 MB);
- `functions/<addr>_<name>.c` — one file per function;
- `index.json` — address, name, signature, body size, file, callers, callees;
- `case_map.json` maps firmware code → per-firmware case function vaddr.

Regenerate with:

```
mkdir -p research/goldhen/ghidra_proj
/home/leo/ghidra_12.1.2_PUBLIC/support/analyzeHeadless \
  research/goldhen/ghidra_proj GoldHEN \
  -import research/goldhen/raw/kpayload_b18.14.elfwrap \
  -scriptPath research/goldhen/ghidra_scripts \
  -postScript ExportGoldHEN.java research/goldhen/decompiled \
  -readOnly -deleteProject
```

This is decompiler output (C-like), not original source. It is useful for
analysis and patching but is not directly compilable as-is.

## Reconstruction

`reconstruction/` turns the decompilation into a checked, editable
reconstruction of the payload. `source_asm/` is real per-function mnemonic
assembly: 894 functions, 57,843 instructions, symbolic branch targets and
rip-relative data labels, plus a generated linker script and Makefile. `make`
there rebuilds the 640,536-byte kpayload image byte-for-byte (SHA-256
`15ea25d9…a50edd`), so the tree is a usable base for a modified payload. Only
112 instructions remain `.byte` (91 `rep` string operations and 21 padding NOP
encodings gas spells differently).

Every name has a proof grade (158 proven, 83 supported, 653 hypothesis), and
the verifier enforces the grading rule. It also proves structurally that every
decoded instruction re-reads byte-exactly from the shipped payload, that every
function body is fully accounted for, that the accounted byte-level source
reassembles into the byte-identical wrapper file (644,632 bytes), and that the
mnemonic tree rebuilds the identical image.

```sh
.venv/bin/python research/goldhen/reconstruction/build_symbol_map.py
.venv/bin/python research/goldhen/reconstruction/decompile/lift_source.py
.venv/bin/python research/goldhen/reconstruction/verify_reconstruction.py
```

See `reconstruction/README.md` for the pipeline, outputs, and the explicit
boundary between what is proven (structure, code bytes, byte-identical
assembly-level rebuild) and what is not (C-source recompilation and runtime
equivalence). `VERIFICATION.md` in that directory is generated from the
measurement.

## Making a custom GoldHEN

The kpayload is decrypted by the loader at boot with a key derived from the
loader image itself. `custom/` now contains the verified repacker, pure-Python
ChaCha20, and firmware-table loader. To ship a modified payload you must either:

1. **Patch at runtime** with GoldHEN's own payload reload (port 9090) or a
   kpayload patcher, or
2. **Repack the loader**: modify a raw kpayload, compress it with zlib, encrypt
   it with the derived key, and patch only the loader's length field, ciphertext
   slot, and unused tail. The shipped nonce and tag are retained; changing the
   nonce would require reversing the tag's HMAC key schedule, which is not
   recovered here.

```sh
.venv/bin/python research/goldhen/custom/repack_loader.py --inspect
.venv/bin/python research/goldhen/custom/repack_loader.py --verify-exact
.venv/bin/python research/goldhen/custom/repack_loader.py \
  --payload /path/to/custom-kpayload.bin \
  --out research/goldhen/custom/out/goldhen_custom.bin
.venv/bin/python -m unittest discover -s research/goldhen/custom/tests -v
```

The original compressed payload exactly fills the `0x40e5c` slot at zlib level
7. The repacker defaults to level 9, which frees about `0x226` bytes, and it
refuses a payload that still compresses larger than the slot.

## Source fidelity

`decompiled/` is complete Ghidra output, not original source. It is editable and useful for analysis, but it is **not compilable C**: it contains Ghidra pseudo-types (`undefined1`, `undefined8`), register-derived values, and no real prototypes. The official source is private.

The build toolchain has been recovered empirically (`crecon/README.md`):
GCC 11 (Docker `gcc:11`; exact 11.x minor unproven), `-Os -march=btver2
-mtune=btver2 -m64 -mabi=sysv -mcmodel=small -fpie -fno-stack-protector
-fno-asynchronous-unwind-tables -fno-unwind-tables`. Evidence: 420/420
byte-identical functions on GCC 11 only, 1,070 `endbr64` occurrences with CET
mixed across functions, AVX/BMI1-only codegen and no legacy SSE (`btver2`),
`-Os` function packing and `rep movsd`, `-fpie` `lea` address materialisation
with linker-relaxed direct global loads, and two GCC `r10`
dynamic-stack-realignment prologues.

- A byte-perfect **loader repack** of the shipped or a custom kpayload is
  verified (`roundtrip_original()` reproduces the shipped loader exactly).
- `crecon/` now recompiles **420 of the 894 functions byte-identically from
  real C**. The largest families are 33 struct initializers, 33 constant-pair
  returns, 33 constant-table builders and 33 fixed-template constructors; the
  rest is a long tail of forwarders, read wrappers, tail-call adapters,
  setting-sync tails, stat updates, TLS syscall wrappers, guard chains,
  lookup dispatchers, property setters, allocation/registration wrappers,
  individual leaf helpers and wrappers recovered by pairing a caller with its
  callee for GCC interprocedural register allocation. All 420 match on GCC 11;
  GCC 9/10/12/13 match 406/402/303/297, and GCC 8 matches 211, which is how the
  major version was pinned. `export_c.py` re-verifies every exported file. This is a verified
  base, not a complete C rebuild: 474 functions are still assembly-only, and
  decompiled C is still not claimed to compile to the payload.

See `crecon/README.md` for the compiler evidence and match harness, and
`custom/README.md` for the repack status table and its tests.

Notes and caveats:

- Official GoldHEN support ends at 13.00. 13.50/13.52/14.00/14.02 come from
  this custom b18.14 build.
- OpenGoldHEN is a cross-check only. Its tables match wherever they overlap,
  but it is not a source or payload base and is reported as broken. Do not
  vendor or build from it.
- The notification work (`slopbreak/host/relapse/jb.js`) is unrelated and was
  already tested (41 tests); do not re-enable GoldHEN's own notification.
- Address translation for the wrapper: `vaddr = raw + 0x100000`.
