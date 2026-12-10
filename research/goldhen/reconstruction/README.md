# GoldHEN 2.4b18.14 reconstruction

Function-level reconstruction of the real, closed-source GoldHEN 2.4b18.14
kpayload, built only from the shipped binary. There is no source tree for this
release; the official project source is private. Everything here is derived
from the artifact with Ghidra/REA and is checked against the artifact's bytes.

Input: `../raw/kpayload_b18.14.elfwrap`, SHA-256
`6326af6018feb034e96ed2f9e3a844ea1983feb7864f56501306b150f7078fa0`
(the ELF wrapper around the decrypted kpayload; `vaddr = file offset + 0x100000`).

## Current state

| quantity | value |
| --- | ---: |
| functions | 894 |
| instructions | 57,843 |
| function body bytes | 249,011 |
| decoded instruction bytes | 249,012 |
| name grades (proven / supported / hypothesis) | 158 / 83 / 653 |
| instruction bytes matching the payload | 57,843 / 57,843 |
| byte-identical rebuild (byte-level) | 644,632 bytes, SHA-256 match |
| byte-identical rebuild (mnemonic tree) | 640,536 image bytes, SHA-256 match |
| C functions recompiled byte-identically | 420 / 894 (`../crecon/`) |

Every decoded instruction re-reads byte-exactly from the payload at the same
virtual address, no instruction address is claimed by two functions, and every
function body is accounted for. `VERIFICATION.md` is generated from the
measurement, not hand-written.

The accounted source reassembles into the shipped artifact byte-for-byte:
regenerating the ELF header from structured fields and assembling the
instruction/gap listing yields 644,632 bytes whose SHA-256 equals the shipped
`elfwrap` (see `rebuild/` below).

## Names and proof grades

The payload is stripped, so the original identifiers do not exist in it. The
reconstruction does not invent them and does not present guesses as original
symbols. Every function has a name and an explicit proof grade
(`NAME_PROOFS.md`, `name_proofs.json`); `verify_reconstruction.py` enforces
the rule:

- **proven** (158) — attribution follows from evidence only this function
  satisfies: native verification of an extracted table (the entry point and the
  three offset dispatchers), or a string referenced from exactly one function;
- **supported** (83) — weak observations agree (a string, a subsystem
  keyword) but none is exclusive to the function;
- **hypothesis** (653) — address-only (`sub_<address>`) or inherited from
  call-graph neighbours; recorded so no function is unnamed, not a claim.

Underlying evidence kinds recorded per function: `strings`,
`subsystem-keyword`, `call-graph-cluster` and `verified-analysis`.
`original_name` is `null` for every function; the verifier rejects a proven
grade without a strong proof and any claimed original name.

`symbols.json` records the evidence list, evidence kind, subsystem and
confidence for each function. `symbols.csv` is the flat review table and
`SYMBOLS.md` is the readable report. These names are analysis labels, not
recovered source identifiers.

## Outputs

| path | contents |
| --- | --- |
| `data/functions.json` | per function: address, Ghidra name/signature, body size, instruction/block counts, callers, callees, referenced strings, data refs, constants |
| `data/disassembly.txt` | every instruction with its exact bytes, address, and text |
| `symbols.json` | inferred name + evidence + confidence for all 894 functions |
| `source/functions/<addr>_<name>.c` | one annotated decompiled file per function |
| `source/goldhen_reconstruction.h` | Ghidra-compatible typedefs and a prototype for every function |
| `INDEX.md` | full function index |
| `SYMBOLS.md` | naming report by subsystem and confidence |
| `NAME_PROOFS.md`, `name_proofs.json` | per-function proof grade and the grading rule |
| `source_asm/` | **editable per-function mnemonic assembly**, data blocks, `symbols.inc`, `link.ld`, `Makefile`; `make` rebuilds the identical image |
| `decompile/lift_source.py` | emits `source_asm/` and runs the slot, whole-image and tree audits |
| `source_asm_report.json` | lift counts, demotions and tree verification result |
| `rebuild/` | accounted byte-level source and the byte-identical wrapper rebuild |
| `VERIFICATION.md` | measured structural verification |

`source/functions/*.c` are decompiler output with inferred names applied. They
are analysis artifacts, not original source, and are not claimed to compile to
the payload. The header exists so the recovered bodies share one consistent
type vocabulary.

## Reproduce

```sh
mkdir -p research/goldhen/reconstruction/ghidra_proj
/home/leo/ghidra_12.1.2_PUBLIC/support/analyzeHeadless \
  "$PWD/research/goldhen/reconstruction/ghidra_proj" GoldHENRecon \
  -import "$PWD/research/goldhen/raw/kpayload_b18.14.elfwrap" \
  -scriptPath "$PWD/research/goldhen/reconstruction/ghidra_scripts" \
  -postScript ExportReconstruction.java "$PWD/research/goldhen/reconstruction/data" \
  -postScript ExportDisassembly.java "$PWD/research/goldhen/reconstruction/data" \
  -deleteProject

.venv/bin/python research/goldhen/reconstruction/build_symbol_map.py
.venv/bin/python research/goldhen/reconstruction/decompile/lift_source.py
.venv/bin/python research/goldhen/reconstruction/verify_reconstruction.py
```

`verify_reconstruction.py` exits non-zero on any structural failure, so it can
be used as a gate. It runs the rebuild itself.

## Byte-identical rebuilds

Two independent rebuilds reproduce the shipped artifact.

### Mnemonic source tree (`source_asm/`)

This is the editable deliverable. `decompile/lift_source.py` emits one `.S`
file per function (and one per data block) containing real instructions:
capstone mnemonics, `a_<address>` labels at every instruction, symbolic
`call`/`jmp`/`jcc` targets, symbolic `[rip + d_<address>]` data references, and
`.byte` only where no faithful mnemonic form exists.

Coverage: 44,130 plain mnemonics, 4,715 symbolic rip-relative references,
4,431 near branches, 4,455 short branches, and 112 `.byte` instructions (91
`rep movs/stos` string operations, which gas cannot express with the original
prefix placement, and 21 padding NOP encodings whose segment/operand prefixes
gas spells differently). The verifier records these as demotions; nothing is
silently dropped.

Three audits back the tree:

1. **slot audit** — every non-branch instruction is assembled alone in a
   16-byte slot, so a wrong encoding cannot be hidden by its neighbour;
2. **whole-image audit** — the symbolic source is assembled and linked at
   `0x100000`; the result must equal the 640,536-byte image on the first pass
   (it does);
3. **tree audit** — `make` in `source_asm/` builds all 1,220 files with plain
   `as`/`ld`/`objcopy`; the output SHA-256 must equal the shipped image
   (`15ea25d9…a50edd`).

Files are named `<address>_<symbol>.S` (functions) and `<address>_d.S` (data);
the linker script places them in address order into one `.payload` section at
`0x100000`. `symbols.inc` documents the data-label convention. Editing an
instruction and running `make` produces a new payload image directly, which is
the intended base for a modified GoldHEN build; the loader repack in `../custom/`
then packages it.

### Byte-level rebuild (`rebuild/`)

`rebuild/build_rebuild.py` regenerates the artifact instead of copying it:

1. the 0x1000-byte ELF header and program header table are regenerated from
   parsed fields (`rebuild/ehdr.json`);
2. `rebuild/payload.S` is emitted from `data/disassembly.txt` — one `.byte`
   directive per instruction, commented with its address and mnemonic, plus
   `.byte` data directives for every byte the disassembly does not claim. The
   two sets tile the 640,536-byte image exactly once;
3. `cc`/`ld`/`objcopy` assemble it into `payload.bin`;
4. header + payload are concatenated and hashed.

Result: 640,536 image bytes and 644,632 file bytes, both with SHA-256 equal
to the shipped payload (`15ea25d9…` image, `6326af60…` file).

This proves the accounted source reproduces the shipped artifact's exact
bytes. It is not a claim that the C decompilation compiles to that.

## What is proven, and what is not

Proven:

- the function inventory is complete (894 functions) and non-overlapping;
- every one of the 57,843 decoded instructions matches the shipped payload
  byte-for-byte at the same address;
- every function body is fully decoded, with one documented Ghidra
  chunk-boundary difference of one byte;
- every byte of the single RWE load segment is either inside a function or in
  a listed non-code range;
- the accounted assembly source reassembles into the byte-identical payload
  file: 644,632 bytes with the same SHA-256, from a regenerated ELF header
  plus every instruction and gap byte (`rebuild/`);
- the editable per-function mnemonic tree in `source_asm/` rebuilds the
  640,536-byte image with the same SHA-256 using plain `as`/`ld`/`objcopy`;
  every instruction is a mnemonic, a symbolic branch, or one of 112 documented
  `.byte` cases;
- the loader repack is byte-perfect (see `../custom/`): compressing the shipped
  kpayload at zlib level 7 and re-encrypting reproduces the shipped loader
  exactly.

Not proven:

- that recompiling the decompiled C reproduces the payload. The byte-identical
  rebuild is assembly-level. The toolchain is now recovered (GCC 11,
  `-Os -march=btver2 -mtune=btver2 -fpie`), and 420 functions have been
  written as real C that recompiles byte-identically (`../crecon/`), but 474
  functions still lack a compilable C form and the decompiled bodies are not
  claimed to recompile;
- that runtime behavior matches. That needs a differential oracle: run the
  original and the reconstruction on the same inputs and compare outputs,
  side effects and timing. No such oracle exists yet for the kernel-facing
  functions; the pure functions and the four firmware-table dispatchers are
  the tractable first targets.

## Firmware dumps

The dumps in `~/Desktop/Firmwares` (`<code>.elf`) are single-segment RWE
images with no sections and no symbols (for example 13.52: vaddr `0x680000`,
entry `0x6ffff0`). No linear shift of the recovered table offsets produced
function-entry alignment in those files (best rate around 10% over a +-8 KiB
shift scan, versus the expected near-100%), so they cannot act as an
independent offset or name oracle without the firmware's virtual-to-physical
mapping. They were inspected, not used as proof.

## Next work

1. Extend the byte-matching C reconstruction beyond the 420 functions already
   in `../crecon/`; each candidate must pass the same address-pinned byte
   comparison.
2. Differential oracle for pure functions and the firmware dispatchers
   (native execution on x86-64 is possible for the latter).
3. Reviewed name overrides for the low-confidence cluster, recorded with
   evidence in the same format instead of rewriting the heuristic output.
4. Type recovery for the 894 prototypes (currently Ghidra `undefinedN`), which
   is a prerequisite for any source-level rebuild.
