# HANDOFF — GoldHEN 2.4b18.14 kpayload C reconstruction

**Last updated:** 2026-12-10
**Repository:** `/home/leo/Desktop/Kernel Research/slopchain`
**Branch:** `main`
**Latest commit at handoff:** `615a814 Tighten the automatic boot path and document the latest run`
**Current verified C reconstruction:** **420 / 894 functions byte-identical**
**Current remaining:** **474 functions**
**Current GCC 11 result:** **420 / 420 exact**
**Current triage:** **454 actionable, 20 glue/split, 0 new clone candidates, 7 duplicate groups**

This document is written for an agent that knows nothing about this repository,
this payload, or the work already done. Read it top to bottom before touching
anything. The short version is in §0; the details that prevent wasted days are
in §6, §8, §9, and §11.

---

## 0. Read this first

The task is **not** to write a decompiler dump, an assembly rebuild, or a
"close enough" C approximation. The task is to express individual functions of
the shipped, stripped, closed-source **GoldHEN 2.4b18.14 kpayload** as real C
that GCC 11 compiles into the **exact original bytes** at the function's
original virtual address.

The repository already contains:

- a complete Ghidra decompilation of all 894 functions (analysis aid, not
  compilable C);
- a complete per-function mnemonic assembly reconstruction that rebuilds the
  payload byte-for-byte (proof/fallback, **not** the endpoint);
- a byte-matching C harness (`research/goldhen/crecon/`);
- **420** functions already expressed as C and verified byte-identical under
  GCC 11;
- **474** functions still lacking a verified C form.

The immediate work is to increase the 420 without lowering the bar. A function
counts only when the harness compiles it, links it at the original address, and
`cmp` reports identical bytes. Near misses are research notes, not deliverables.

Do not start over. Do not re-decompile the payload unless you need a specific
function's pseudocode. Do not replace the C work with assembly. Do not import
OpenGoldHEN source as if it were the b18.14 source.

---

## 1. What this repository is

`slopchain` is a private, unfinished PS4 jailbreak package. The top-level
pieces are:

| Piece | Path | Role |
| --- | --- | --- |
| `slopvisor` | `slopvisor.py` | Bridge CLI: discovery, setup, watch loop, pairing, OCR, service control |
| dashboard | `slopvisor_tui.py` | Curses front end over the same CLI |
| `slopbreak` | `slopbreak/` | Firmware routing, HTTP host, XMB automation, browser-tile patch, GoldHEN detection |
| `slopkit` | `slopkit/` | On-console payload and Python client: pad, screenshots, FTP, installs, MCP |
| GoldHEN research | `research/goldhen/` | Reverse engineering of the real GoldHEN 2.4b18.14 payload |

The proven end-to-end firmware is **13.52** on a PS4 Slim. Other firmware
ranges are upstream-supported but not verified on this hardware. The slopkit
payload is compiled against 13.52 kernel offsets and is 13.52-only. That is
background, not the current task.

The current task lives entirely under:

```
research/goldhen/crecon/
```

The other GoldHEN subdirectories are inputs and proof:

```
research/goldhen/raw/                 shipped loader, decrypted kpayload, ELF wrapper
research/goldhen/decompiled/          Ghidra output for all 894 functions
research/goldhen/reconstruction/      checked assembly reconstruction + verifier
research/goldhen/custom/              byte-perfect loader repack and firmware tables
research/goldhen/crecon/              byte-matching C reconstruction (the work)
```

---

## 2. Non-negotiable constraints

These are not preferences. Violating them invalidates the deliverable.

1. **The deliverable is C, not assembly.**
   `source_asm/` is a complete, byte-identical assembly reconstruction. It is a
   proof and a fallback, not the endpoint. Do not "solve" a function by adding
   a `.byte` blob, an `.S` file, or inline assembly that merely reproduces the
   bytes. Inline assembly is acceptable only as a register barrier or explicit
   register local when C cannot otherwise express the allocation; the body must
   still be real C statements.

2. **Only GoldHEN-derived reconstruction counts.**
   The target is the shipped b18.14 kpayload. OpenGoldHEN b18.9 is a
   cross-reference only. Do not vendor, build, or copy OpenGoldHEN source into
   the deliverable. Do not use ps4-hen or unrelated source. If a b18.9 section
   helps identify a function, use it as evidence, then write the b18.14 body
   from the b18.14 bytes.

3. **Exact bytes only.**
   A function is solved only when the compiled, linked `.text.f` bytes equal
   the target bytes exactly. Same length, same shape, same instruction count,
   or "only scheduling differs" is **not** solved. Keep near misses in notes;
   never export them.

4. **Names are graded, never invented.**
   The payload is stripped. The original identifiers do not exist in it. The
   reconstruction uses analysis labels with proof grades:
   - **proven** — evidence only this function satisfies (native table
     verification, or a string referenced from exactly one function);
   - **supported** — weak observations agree but are not exclusive;
   - **hypothesis** — address-only or inherited from call-graph neighbours.

   `original_name` is `null` for every function. Do not claim a recovered
   original identifier. `verify_reconstruction.py` enforces this.

5. **Toolchain is GCC 11.**
   The matching compiler is GCC 11 in Docker (`gcc:11`). The exact 11.x minor
   and distribution patch level are unproven. GCC 8/9/10/12/13 do not match the
   full set. Do not "fix" a mismatch by switching compilers.

6. **Flags are fixed.**
   ```
   -Os -march=btver2 -mtune=btver2 -fno-stack-protector
   -fno-asynchronous-unwind-tables -fno-unwind-tables
   -fpie -ffunction-sections
   ```
   The harness adds `-fcf-protection=full` or `-fcf-protection=none`
   **per function**, based on whether the shipped body starts with `endbr64`
   (`f3 0f 1e fa`). CET is mixed in the payload; there is no single global CET
   flag that reproduces every body.

7. **Do not hand-edit `c/`.**
   `c/` is generated by `export_c.py`. It deletes and regenerates the
   directory. Add cases to `match_leaves.py` (usually `MANUAL`) and re-export.

8. **Do not lower verification to make progress.**
   Do not skip a failing function, weaken the byte comparison, suppress a
   compiler error, or add a type/lint suppression to claim a match. A failed
   candidate is information, not a reason to change the gate.

---

## 3. Current verified state

### 3.1 Headline numbers

| Quantity | Value |
| --- | ---: |
| Functions in payload | 894 |
| Functions with byte-identical C | **420** |
| Remaining functions | **474** |
| GCC 11 match rate on the C set | **420 / 420** |
| GCC 9 match rate | 406 / 420 |
| GCC 10 match rate | 402 / 420 |
| GCC 12 match rate | 303 / 420 |
| GCC 13 match rate | 297 / 420 |
| GCC 8 match rate | 211 / 420 |
| Triage actionable | **454** |
| Triage glue/split | **20** (1 inline syscall, 19 split bodies) |
| New clone candidates | 0 |
| Duplicate groups | 7 (15 functions) |
| C source files in `c/` | 420 |
| CET / non-CET in the C set | 373 / 47 |
| Total bytes covered by the C set | 66,214 |

The authoritative count is `research/goldhen/crecon/c/MANIFEST.json`. The
`MANUAL` dictionary in `match_leaves.py` can contain more entries than the
manifest if a case fails; always trust the manifest and the export report.

### 3.2 Region distribution

Computed from `functions.json` and the current manifest:

| Address range | Total | Solved | Remaining |
| --- | ---: | ---: | ---: |
| `0x100000`–`0x10ffff` | 198 | 137 | 61 |
| `0x110000`–`0x11ffff` | 254 | 126 | 128 |
| `0x120000`–`0x12ffff` | 201 | 70 | 131 |
| `0x130000`–`0x13ffff` | 118 | 44 | 74 |
| `0x180000`–`0x18ffff` | 47 | 14 | 33 |
| `0x190000`–`0x19ffff` | 76 | 29 | 47 |

The `0x120000` and `0x130000` regions are the densest remaining clusters.

### 3.3 What was verified in this handoff session

Run from the repository root:

```sh
.venv/bin/python research/goldhen/crecon/match_leaves.py
# classified 420 functions
# gcc:8  SUMMARY 211/420
# gcc:9  SUMMARY 406/420
# gcc:10 SUMMARY 402/420
# gcc:11 SUMMARY 420/420
# gcc:12 SUMMARY 303/420
# gcc:13 SUMMARY 297/420

.venv/bin/python research/goldhen/crecon/export_c.py
# exported 420 functions, byte-identical: 420/420

.venv/bin/python research/goldhen/crecon/rapid.py triage
# solved 420, remaining 474 (454 actionable, 20 glue/split),
# clone candidates 0, duplicate groups 7

.venv/bin/python research/goldhen/reconstruction/verify_reconstruction.py
# overall=PASS

.venv/bin/python -m unittest discover -s research/goldhen/custom/tests -v
# Ran 12 tests ... OK
```

The reconstruction verifier's ten checks all pass:

- 894 metadata / 894 disassembly entries, 0 size mismatches;
- 57,843 instructions re-read byte-exactly, 0 mismatches;
- instruction addresses ascend and are claimed once;
- 893/894 function bodies exact, 1 documented chunk-boundary difference;
- 894 unique lowercase C identifiers;
- recovered code lies inside the loaded image;
- 894/894 source files match the symbol map;
- 158 proven / 83 supported / 653 hypothesis names, 0 ungraded;
- 644,632-byte wrapper rebuild matches SHA-256;
- 640,536-byte mnemonic tree rebuild matches SHA-256.

### 3.4 What changed in this session

- Added `0x137eda` and `0x138f0a` (`LinkedList<CheatCredit>::add`) to
  `MANUAL` in `match_leaves.py`.
- Re-ran `match_leaves.py` and `export_c.py`; the set moved from 418 to 420.
- Updated stale counts in:
  - `research/goldhen/crecon/README.md`
  - `research/goldhen/README.md`
  - `research/goldhen/reconstruction/README.md`
- Wrote this `HANDOFF.md`.

No commit was made. See §13 for the uncommitted state.

---

## 4. Artifacts and identities

### 4.1 The three important files

| File | Size | SHA-256 |
| --- | ---: | --- |
| `slopbreak/host/legacy/includes/payloads/HEN/goldhen_v2.4b18.14.bin` (shipped loader) | 298,776 | `c5480587d99efc2e3cc132352d9b7cf052dd3068280f1686e7fbb37d57e9ba8b` |
| `research/goldhen/raw/kpayload_b18.14.bin` (decrypted flat kpayload) | 640,536 | `15ea25d9a63a10a70959115ac42bcc6c08d4c656641e2aec3499009adea50edd` |
| `research/goldhen/raw/kpayload_b18.14.elfwrap` (Ghidra wrapper) | 644,632 | `6326af6018feb034e96ed2f9e3a844ea1983feb7864f56501306b150f7078fa0` |

The flat payload is zlib (`78 da`), decompresses to 640,536 bytes, Adler-32
`f50f6aea`, and begins with `jmp 0x25f8`. It contains the string
`"GoldHEN v2.4b18.14 loaded!"`.

### 4.2 Address translation

The ELF wrapper maps the flat payload at virtual address `0x100000`:

```
vaddr = file_offset + 0x100000
file_offset = vaddr - 0x100000
```

`match_leaves.py` uses `BASE = 0x100000` and slices the raw image at
`addr - BASE`.

### 4.3 Loader crypto pipeline

`research/goldhen/decrypt_payload.py` performs and checks:

- loader maps at `0x926200000`, entry `0x9262016ab`, main `0x92620157c`;
- encrypted length = u32 at loader `0x486fc` = `0x40e5c`;
- key = `table_decode(0x48d40/0x48d60/0x48d80) XOR SHA256(image[0:0x7894])`
  = `7e742119c3a277562c716f5ee349be64c4e57b7e02a97e68e4dc1ca4964d5923`;
- 12-byte nonce at loader `0x48dc0` = `cf7e71918128a41a2a12ccc8`;
- ChaCha20 at loader `0x55b(key, nonce, 1, buf, len)`;
- loader integrity decoder at `0x1724` checks the tag at `0x48da0`
  (`65ec21d69e820ad74767e91b9bd310dd33d760658486f747a3bb668596c42b47`)
  against an HMAC-SHA256 of the nonce with a key schedule built from the
  `GoldHEN\0` seed at `0x48d30`;
- output is standard zlib.

### 4.4 Custom loader repack

`research/goldhen/custom/` is verified:

- `unpack_loader()` decrypts the shipped loader to exactly the kpayload;
- `pack_loader(payload, loader, level=7)` reproduces the shipped loader
  byte-for-byte;
- a one-byte-larger payload repacks at zlib level 9 and round-trips;
- oversized payloads are refused;
- pure-Python ChaCha20 matches RFC 8439;
- all 41 firmware entries (`5.05` … `14.02`) have all four tables with expected
  lengths.

The original compressed payload exactly fills the `0x40e5c` slot at zlib level
7. Level 9 frees about `0x226` bytes. The packer keeps the shipped nonce and
tag and changes only the length field at `0x486fc`, the ciphertext at `0x78a0`,
and the unused tail.

Firmware tables:

| Table | Length |
| --- | ---: |
| `goldhen` | 114 |
| `ksdk` | 77 |
| `installer` | 5 |
| `proc` | 4 |

`offsets.json` holds all 41 firmware codes. OpenGoldHEN's checked-in tables
match exactly wherever they overlap: 120/120 table files verified. That is a
cross-check, not a source base.

---

## 5. Toolchain and environment

### 5.1 Required tools

- Docker with images `gcc:8`, `gcc:9`, `gcc:10`, `gcc:11`, `gcc:12`, `gcc:13`.
  `match_leaves.py` uses all six. `export_c.py` and `rapid.py test` use
  `gcc:11`.
- Python 3 with the repository virtualenv at `.venv/`.
- `capstone` (used by `match_leaves.py` and `rapid.py`).
- GNU `as`, `ld`, `objcopy` inside the GCC containers.
- Ghidra 12.1.2 only if you need to regenerate the decompilation. The existing
  `decompiled/` and `reconstruction/data/` are checked in; you do not need
  Ghidra for ordinary C matching.

Host versions observed: GCC 13.3.0, Clang 18.1.3. Host GCC is **not** the
matching compiler. Always use the Docker `gcc:11` path.

### 5.2 Recovered flags

```
-Os -march=btver2 -mtune=btver2 -m64 -mabi=sysv -mcmodel=small
-fpie -fno-stack-protector
-fno-asynchronous-unwind-tables -fno-unwind-tables
-ffunction-sections
```

`match_leaves.py` defines the subset it uses:

```python
CFLAGS = (
    "-Os -march=btver2 -mtune=btver2 -fno-stack-protector "
    "-fno-asynchronous-unwind-tables -fno-unwind-tables "
    "-fpie -ffunction-sections"
).split()
```

### 5.3 Why these flags

- 1,070 `endbr64` occurrences, but many entries have none → mixed CET.
- Matching requires GCC's exact register allocation and scheduling → GCC 11.
- The struct-initializer family matches GCC 9–13 and fails GCC 8 → GCC 9+.
- 315 VEX instructions, zero legacy SSE, 3 `andn`, no AVX2, no FMA →
  `-march=btver2 -mtune=btver2` (PS4 Jaguar: AVX + BMI1 only).
- Unaligned function starts and `rep movsd` copies → `-Os`.
- Direct RIP-relative global loads, not GOT → `-fpie` plus GNU ld relaxation in
  the monolithic link.
- Two functions realign the stack through `r10` before passing a 32-byte
  aligned struct by value → GCC dynamic realignment, reproduced by GCC 8–13,
  not Clang 18.
- No `.eh_frame`, no stack-canary references → the unwind and stack-protector
  flags above.

The public Scene-Collective ps4-hen kpayload Makefile (GoldHEN's lineage)
independently confirms the flags: `-Os -std=gnu11 ... -march=btver2
-mtune=btver2 -m64 -mabi=sysv -mcmodel=small -fpie`.

### 5.4 Linker details

Each candidate is compiled to a single function section `.text.f`, linked at
the target address with a generated script:

```
SECTIONS {
  . = 0xADDR;
  .f : { *(.text.f) }
  /DISCARD/ : { *(.text) *(.data) *(.bss) *(.comment) *(.note*) *(.eh_frame) }
}
```

`rapid.py` additionally forces 1-byte alignment:

```sh
objcopy --set-section-alignment .text.f=1 candidate.o candidate.a.o
```

Without that, GCC can give an optimized or CET body 16-byte section alignment,
silently moving the candidate past the target address and making every `rel32`
call look wrong.

Symbols are supplied with `--defsym name=0xADDRESS`. The harness convention is
`address -> symbol name` in Python, and `--defsym name=0xADDRESS` on the
command line.

---

## 6. How the matching harness works

### 6.1 `match_leaves.py`

Path: `research/goldhen/crecon/match_leaves.py`

It:

1. Loads all 894 functions from
   `research/goldhen/reconstruction/data/functions.json`.
2. Slices each function's target bytes from
   `research/goldhen/raw/kpayload_b18.14.bin` at `addr - 0x100000`.
3. Emits cases from:
   - `MANUAL` — hand-written exact sources keyed by address;
   - `CONSTRUCTOR_ADDRS` — generated fixed-template constructors;
   - automatic leaf/struct/tail classifiers for simple bodies.
4. Writes one C file per case under `research/goldhen/crecon/build/src/`.
5. Generates `build/run.sh`, which compiles each case with the per-function CET
   flag, links at the original address, `objcopy`s `.f`, and `cmp`s against the
   target.
6. Runs the script in `gcc:8` … `gcc:13` and prints a `SUMMARY ok/total` line
   for each.

`MANUAL` starts around line 226. It is a dictionary:

```python
0xADDR: (
    "kind_name",
    "C source",
    {0xSYMBOL_ADDR: "symbol_name", ...},
    True,   # CET: True => -fcf-protection=full, False => none
)
```

Some entries have a fifth element `aux` for a second section at another
address. `collect_cases()` copies it into `case["aux"]`; `export_c.py` emits a
linker script with `.aux` before `.f`.

`CONSTRUCTOR_ADDRS` is the 0x1084c5 family. `constructor_src()` reconstructs a
fixed 0x1c8-byte parameter block from the exact immediate stores and `copy()`
calls in the target. Do not hand-write those 33 functions; the generator is
already exact.

Automatic classification only handles bodies that start with `endbr64`, have
no calls, and have no jumps other than a tail call. It covers struct
initializers, constant tables, constant pairs, and simple leaf shapes. Anything
with calls, loops, or multiple basic blocks needs `MANUAL`.

### 6.2 `export_c.py`

Path: `research/goldhen/crecon/export_c.py`

It:

1. Calls `match_leaves.collect_cases()`.
2. Deletes and recreates `c/`.
3. Writes `c/<addr>_<kind>.c` with a header comment.
4. Writes `c/MANIFEST.json` with address, size, kind, source filename, symbols,
   CET flag, and target SHA-256.
5. Builds every case in `gcc:11` with the same linker/CET logic.
6. Writes `c/verify_report.json` with `matched`, `total`, compiler, flags, and
   per-function status.
7. Exits non-zero if any case mismatches.

`c/` currently has 420 `.c` files plus `MANIFEST.json` and
`verify_report.json`. The manifest is the authoritative solved set.

### 6.3 `rapid.py`

Path: `research/goldhen/crecon/rapid.py`

Subcommands:

```sh
# Rank the remaining functions, find duplicate families and clone candidates.
.venv/bin/python research/goldhen/crecon/rapid.py triage

# Test one hand-written source against one address.
.venv/bin/python research/goldhen/crecon/rapid.py test 0x138bb8 trial.c \
    --defsym enabled=0x18a2eb --defsym getf=0x119118

# Compile every clone candidate and emit only exact matches to clones.py.
.venv/bin/python research/goldhen/crecon/rapid.py clone --test --emit
```

`triage` writes `triage.json` and `clone_candidates.json`. It categorizes each
remaining function as `c_function`, `split_body`, `inline_syscall`,
`syscall_stub`, or `import_thunk`. Only `c_function` is actionable.

`test` copies the source to `build_rapid/src/0.c`, compiles with `gcc:11`,
links at the address, and compares. On failure it prints the target
disassembly (first ~80 instructions) so you can see the shape.

`clone` normalizes instruction shape, register allocation, instruction
lengths, non-symbol immediates, and CET mode. It only proposes a clone when
every differing address maps one-to-one onto a symbol in a solved template.
`--test` still byte-compares every candidate before `--emit` writes
`clones.py`. `match_leaves.py` imports `clones.py` automatically.

Current `clones.py` has three exact cross-address clones:

- `0x117b89` from `0x195268` (`alloc_header_body_clone`);
- `0x19513c` (`vector_push24_clone`);
- `0x1951c7` (`vector_push16_clone`).

A fresh `triage` currently reports **0 new clone candidates**. Do not expect
the cloner to carry the remaining work; most remaining bodies have calls,
control flow, or different shapes.

### 6.4 The exact add-a-function loop

1. Pick a target from `rapid.py triage` (duplicate group first, then a small
   single).
2. Inspect its target bytes and disassembly:

   ```sh
   grep -n "FUNC 00137eda" research/goldhen/reconstruction/data/disassembly.txt
   sed -n '49101,49140p' research/goldhen/reconstruction/data/disassembly.txt
   ```

3. Read the Ghidra body if useful:

   ```sh
   ls research/goldhen/reconstruction/source/functions/ | grep 00137eda
   cat research/goldhen/reconstruction/source/functions/00137eda_*.c
   ```

   Treat it as a hint, not source. Ghidra pseudo-types and register-derived
   values are not compilable.

4. Write a minimal C body in `/tmp/w/name.c`. Use explicit types (`unsigned
   long long`, `unsigned int`, `char`) and explicit symbol declarations.
5. Test:

   ```sh
   .venv/bin/python research/goldhen/crecon/rapid.py test 0xADDR /tmp/w/name.c \
       --defsym symbol=0xADDRESS
   ```

   Add `--no-cet` if the target does not start with `endbr64`. Add
   `--flag=-f...` only for a deliberate experiment; do not change the global
   flags.

6. If it matches, add the same source to `MANUAL` in `match_leaves.py` with the
   correct kind, symbol map, and CET flag.
7. Run the full gate:

   ```sh
   .venv/bin/python research/goldhen/crecon/match_leaves.py
   .venv/bin/python research/goldhen/crecon/export_c.py
   ```

8. Confirm `c/MANIFEST.json` grew by exactly the number of new cases and
   `verify_report.json` says `matched == total`.
9. Update the counts in the three READMEs if the headline number changed.
10. Do not edit `c/` by hand.

### 6.5 Debugging a near miss

- If the length differs, the C shape is wrong. Look for a missing/extra
  argument, a different return type, or a guard that GCC folded.
- If the length is right but bytes differ, compare the disassembly of the
  candidate and target. The harness prints the target; compile the candidate
  manually to see its bytes:

  ```sh
  docker run --rm -v "$PWD/research/goldhen/crecon/build_rapid:/w" -w /w \
    -e CFLAGS="-Os -march=btver2 -mtune=btver2 -fno-stack-protector \
    -fno-asynchronous-unwind-tables -fno-unwind-tables -fpie \
    -ffunction-sections" gcc:11 \
    bash -lc 'gcc $CFLAGS -fcf-protection=full -c /w/src/0.c -o /w/0.o && \
    objdump -dr /w/0.o'
  ```

- `rapid.py test` suppresses compiler stderr as `COMPILE_FAIL` or
  `LINK_FAIL`. If you need the actual error, run the Docker command manually.
- `rapid.py test` copies the input to `f.c`/`0.c`. A C++ source with
  `extern "C"` will fail there. Use a C source, or compile manually with
  `g++`.
- If a call target is outside the function body, add it as a symbol. If the
  callee must be linked in the same object for interprocedural register
  allocation, use the `allfunc` linker option in `rapid.py` (it adds
  `*(.text.*)` to the output section).

---

## 7. What is already solved

### 7.1 Families

The 420 are not 420 unrelated hand-written functions. The largest families are:

| Kind | Count |
| --- | ---: |
| `const_table` | 33 |
| `pair` | 33 |
| `constructor` | 33 |
| `struct_init` | 33 |
| `set_prop_wrap` | 6 |
| `syscall_stub` | 5 |
| `void` | 4 |
| `guard_chain_dispatch` | 4 |
| `void_guard_chain` | 4 |
| `tail_pair_args` | 3 |
| `syscall_wrapper_tls` | 3 |
| `tail_two_ptrs` | 3 |
| `setting_sync_tail` | 3 |
| `alloc_register` | 3 |
| `lookup_dispatch_return_arg` | 3 |
| `overlay_stat_update` | 3 |

The rest is a long tail: call wrappers, tail adapters, lookup dispatchers,
property setters, allocation/registration wrappers, list helpers, string
helpers, hash/CRC helpers, read wrappers, guard chains, and individual leaf
helpers. `c/MANIFEST.json` is the authoritative per-kind list.

### 7.2 Newly solved in this session

`0x137eda` and `0x138f0a` are the same 128-byte function:
`LinkedList<CheatCredit>::add`. Both are CET, both call `alloc` at `0x11c085`,
and both match exactly.

Exact source (also in `MANUAL` and `c/0x137eda_linked_list_add.c`):

```c
typedef unsigned long long u64;
extern void *alloc(u64);
void f(u64 *h,u64 data){u64*n;if(!*h){n=alloc(0x18);*h=n;n[2]=data;n[0]=0;n[1]=0;}else if(*h==h[1]){n=alloc(0x18);u64*old=(u64*)*h;h[1]=n;n[2]=data;n[0]=0;n[1]=(u64)old;*old=(u64)n;return;}else{n=alloc(0x18);u64*old=(u64*)h[1];n[2]=data;n[0]=0;n[1]=(u64)old;*old=(u64)n;}h[1]=n;}
```

Target SHA-256:

- `0x137eda`: `7ef8b6c27b1a50260631e17588dd46140b991f7825562478f207dfcbe78a2a8e`
- `0x138f0a`: `64df18207d92df42894965306691221841972805b60324f143d7b8a77b9eb4cd`

### 7.3 Why `void` matters

For the userland list functions, `void` return is essential. A `void*` return
caused GCC to use `r12` instead of the target's `push rdx` / `pop rax` shape.
If a list/update function is a near miss with a register-allocation difference,
check the return type before changing the body.

---

## 8. What remains

### 8.1 Triage summary

```
solved 420, remaining 474 (454 actionable, 20 glue/split),
clone candidates 0, duplicate groups 7
  excluded inline_syscall 1
  excluded split_body     19
```

The 20 excluded are not "hard C"; they are glue:

- **1 inline syscall** — `0x192e0b`, 46 bytes. Raw `syscall` wrapper; not
  honest C and stays out of the C set.
- **19 split bodies** — a conditional branch targets outside the recorded body
  range. Most are hot/cold splits. Recover by merging the adjacent range before
  testing, not by guessing a separate function.

### 8.2 Duplicate groups

These are the highest-leverage targets: solve one representative, then use
`rapid.py clone --test --emit` to propagate.

| Count | Bytes | Addresses |
| ---: | ---: | --- |
| 3 | 149 | `0x11400e`, `0x11f0da`, `0x120ffe` |
| 2 | 93 | `0x1928b4`, `0x1987e4` |
| 2 | 129 | `0x138bb8`, `0x138c3a` |
| 2 | 157 | `0x137f5a`, `0x137ff8` |
| 2 | 304 | `0x130b22`, `0x130c60` |
| 2 | 659 | `0x105ffe`, `0x106524` |
| 2 | 1562 | `0x10114b`, `0x193e4d` |

The 149-byte parser trio and the 93-byte memset-style pair are the most
approachable. The 659-byte pair are the two firmware-table dispatchers; they
are large but structurally identical and already have named b18.9 analogues.

### 8.3 Next singles (from current triage)

```
0x100e48   39 bytes  14 insns  0 calls  4 jumps
0x128b41   55 bytes  17 insns  0 calls  2 jumps
0x134588   56 bytes  19 insns  0 calls  5 jumps
0x130e81   60 bytes  21 insns  0 calls  4 jumps
0x118ea8   75 bytes  14 insns  0 calls  0 jumps
0x118ef4   75 bytes  15 insns  0 calls  0 jumps
0x130f27   81 bytes  28 insns  0 calls  6 jumps
0x18c6b4   90 bytes  21 insns  0 calls  2 jumps
0x1928b4   93 bytes  32 insns  0 calls 10 jumps
0x18c304   99 bytes  29 insns  0 calls  6 jumps
0x114cda  102 bytes  26 insns  0 calls  3 jumps
0x130ebd  106 bytes  32 insns  0 calls 10 jumps
0x12e7eb  109 bytes  37 insns  0 calls  7 jumps
0x113e55  131 bytes  26 insns  0 calls  5 jumps
0x12d66b  161 bytes  52 insns  0 calls  4 jumps
0x128a8e  179 bytes  50 insns  0 calls  5 jumps
0x126a8e  184 bytes  36 insns  0 calls 11 jumps
0x119140  197 bytes  36 insns  0 calls  6 jumps
0x127937  204 bytes  63 insns  0 calls 14 jumps
0x12d58e  221 bytes  75 insns  0 calls  7 jumps
```

### 8.4 Known near misses

These are research notes, not solved functions. Do not add them to `MANUAL`
until the bytes match exactly.

| Address(es) | Size | Status / difference |
| --- | ---: | --- |
| `0x137f5a`, `0x137ff8` | 157 | `LinkedList<CheatOffset>::add` / `<CheatItem>::add`. Generated code differs only in branch-1 store scheduling: generated `lea rdi; rep movs; mov [rbx],rax` vs target `lea rdi; mov [rbx],rax; rep movs`. |
| `0x1007f0` | 116 vs 115 | `decrypt_self_header`. Symbols: `ENTER=0x19c8d0`, `CTX=0x19c778`, `AES=0x19c850`, `KEY=0x19a7a0`, `LEAVE=0x19c8c8`. |
| `0x1002eb` | 153/153 | `compute_hmac_sha256`. Length matches; prologue move order differs. Symbols: `CTX=0x19c778`, `ENTER=0x19c8d0`, `SHA=0x19c870`, `LEAVE=0x19c8c8`, `memset=0x19c968`, `memcpy=0x19c970`. |
| `0x1928b4`, `0x1987e4` | 93 | `memset_s`-like. Exact length but different layout. |
| `0x100e48` | 39 vs 36 | Near miss; 36-byte generated body. |
| `0x130e81` | 60 vs 59 | Near miss; 59-byte generated body. |
| `0x101e4b` | 94 | Registers swapped. |

### 8.5 Split bodies

The 19 `split_body` functions, from `triage.json`:

| Address | Bytes | Insns | Calls | Jumps |
| --- | ---: | ---: | ---: | ---: |
| `0x191ec4` | 15 | 5 | 0 | 1 |
| `0x198764` | 117 | 39 | 0 | 10 |
| `0x1918c4` | 205 | 67 | 0 | 10 |
| `0x123304` | 132 | 34 | 5 | 4 |
| `0x191e14` | 168 | 43 | 4 | 4 |
| `0x191174` | 238 | 63 | 5 | 5 |
| `0x18e9d4` | 302 | 79 | 9 | 7 |
| `0x18f564` | 385 | 109 | 7 | 10 |
| `0x197184` | 488 | 120 | 16 | 15 |
| `0x196ad4` | 538 | 138 | 21 | 12 |
| `0x190c34` | 541 | 139 | 18 | 15 |
| `0x18db34` | 583 | 134 | 17 | 15 |
| `0x190e74` | 733 | 186 | 23 | 24 |
| `0x199adc` | 743 | 159 | 25 | 11 |
| `0x18fc5c` | 774 | 196 | 21 | 24 |
| `0x18de24` | 1077 | 238 | 16 | 23 |
| `0x1919a4` | 1103 | 276 | 42 | 30 |
| `0x18eea4` | 1646 | 401 | 14 | 41 |
| `0x197384` | 1849 | 440 | 59 | 48 |

`0x197384` is also the one documented body-size discrepancy: body 1849 bytes,
decoded 1850 bytes, due to a Ghidra chunk boundary. That is an artifact, not
missing code.

### 8.6 Inline syscall

`0x192e0b` is 46 bytes, 14 instructions, 1 call, 2 jumps, and contains a raw
`syscall`. It is excluded from the C set. Do not add a `.byte` wrapper and call
it solved.

---

## 9. b18.9 OpenGoldHEN cross-reference

This was a major prior research thread. It is useful for names and shapes, but
it is **not** a source base for b18.14.

### 9.1 What was obtained

- `/tmp/OG2/assets/kpayload/kpayload.elf` — OpenGoldHEN b18.9 kernel payload
  with **133 named `.text.*` sections**.
- `/tmp/OG2/assets/kpayload/goldhen_userland.elf` — b18.9 userland ELF with
  **39 named C++ sections**.
- `/tmp/OG2/src/kpayload/*.c` — OpenGoldHEN b18.9 C, with markers like
  `/* name @ 0xADDR size=N */`.
- `/tmp/gh1814.7z` and `/tmp/gh1814/goldhen.bin` — official b18.14 archive.
  It contains only the binary and docs, **no source**.
- `/tmp/GH` — official GoldHEN repo clone. It has no b18.14 source; that
  release is private.

These `/tmp` paths may not survive a reboot. The findings are recorded here so
they do not need to be re-derived. If you need the files again, re-download
OpenGoldHEN b18.9 and the official b18.14 archive.

### 9.2 Kernel payload findings

- b18.9 `kpayload.elf` has 133 `.text.*` sections with names.
- Normalized instruction-shape matching found **699 target address instances**
  covered by those sections.
- **All 699 were already solved** by the existing C set. The b18.9 kernel
  sections did not add new targets; they confirmed names/shapes.
- The b18.9 mapping is **not a uniform address shift**. Do not apply a constant
  delta. Match by normalized instruction shape and symbol remapping.

### 9.3 Userland findings

- b18.9 `goldhen_userland.elf` has 39 named C++ sections.
- Target `0x13xxxx` functions are userland code. Many are byte-identical to
  b18.9.
- **29 target functions** match b18.9 userland sections.
- **19 target functions** remain unsolved from named sections.

Known section mappings:

| b18.9 section | Address | Size | Target |
| --- | ---: | ---: | --- |
| `_ZN10LinkedListI11CheatCreditE3addES0_` | `0x22f10` | 128 | `0x137eda`, `0x138f0a` |
| `_ZN10LinkedListI11CheatOffsetE3addES0_` | `0x22f90` | 157 | `0x137f5a` |
| `_ZN10LinkedListI9CheatItemE3addES0_` | `0x2302e` | 157 | `0x137ff8` |
| `_ZN12Game_Overlay23Update_VRAM_USAGE_LabelEPi` | `0x23a42` | 129 | `0x138bb8`, `0x138c3a` pair |
| `_ZN12Game_Overlay22Update_RAM_USAGE_LabelEPi` | `0x23ac4` | 129 | `0x138bb8`, `0x138c3a` pair |

The two `LinkedList` 157-byte functions are the known near miss in §8.4. The
two `Game_Overlay` 129-byte functions are a duplicate group; solving one should
propagate to the other.

### 9.4 What b18.9 does and does not prove

It proves a name/shape correspondence where the normalized instruction shape
matches exactly. It does **not** prove the b18.14 source is identical, and it
does not excuse copying OpenGoldHEN code. Use it to identify a function, then
write the b18.14 body from the b18.14 bytes and pass the byte gate.

---

## 10. Important addresses and symbols

These recur across the solved set and the remaining work.

| Symbol | Address | Notes |
| --- | ---: | --- |
| `allproc` | `0x19c788` | process list |
| `SBL` | `0x19c758` | security bypass list / global |
| `sysents` | `0x19c780` | sysent table |
| `memset` | `0x19c968` | import slot |
| `memcpy` | `0x19c970` | import slot |
| `strlen` | `0x19c950` | import slot |
| `memcmp` | `0x19c960` | import slot |
| `GETFW` | `0x113620` | firmware getter |
| `GETOFF` | `0x1067b7` | proc offset pair |
| `ALLOC` | `0x113e99` | allocator |
| `DEALLOC` | `0x113eb1` | deallocator |
| `EXTRACT` | `0x103604` | extract |
| `MAP` | `0x103d45` | map |
| `SETNAME` | `0x103b13` | set name |
| `EVENT` | `0x1136ca` | event |
| `WRITE` | `0x103d36` | write |
| `LOADER` | `0x103ee0` | loader |
| `alloc` (list add) | `0x11c085` | `LinkedList` node allocator |
| `ENTER` | `0x19c8d0` | crypto enter |
| `CTX` | `0x19c778` | crypto context |
| `AES` | `0x19c850` | AES dispatch |
| `KEY` | `0x19a7a0` | key |
| `LEAVE` | `0x19c8c8` | crypto leave |
| `SHA` | `0x19c870` | SHA dispatch |

The `0x19c7xx`/`0x19c8xx`/`0x19c9xx` region is the payload's global/import
area. `0x19a7a0` is a key/data address. These are data addresses, not function
entries.

---

## 11. Pitfalls and lessons

### 11.1 Return type changes register allocation

`void` vs `void*` is not cosmetic. The userland list/update functions only
match with `void`. A pointer return caused GCC to use `r12` instead of the
target's `push rdx` / `pop rax` shape. Check the target's prologue/epilogue
before assuming the body is wrong.

### 11.2 `rapid.py test` is not a C++ compiler

It copies the input to `f.c`/`0.c` and compiles as C. A source with
`extern "C"` will fail. Use a C source, or compile manually with `g++` and the
same flags.

### 11.3 Compiler errors are hidden

`rapid.py test` redirects compiler stderr to `/dev/null` and reports
`COMPILE_FAIL` / `LINK_FAIL`. If a candidate fails to compile, run the Docker
command manually (see §6.5) to see the error.

### 11.4 Section alignment can fake a mismatch

GCC may align `.text.f` to 16 bytes. The target function starts at an unaligned
address. `rapid.py` forces 1-byte alignment with
`objcopy --set-section-alignment .text.f=1`. If you write your own harness, do
the same.

### 11.5 CET is per function

Do not set one global `-fcf-protection` flag. Check the first four bytes:
`f3 0f 1e fa` means CET (`endbr64`); otherwise no CET. `MANUAL` entries carry
the flag explicitly.

### 11.6 `MANUAL` count is not the solved count

`collect_cases()` includes every `MANUAL` entry, even if it later fails to
compile or mismatches. `export_c.py` writes the manifest from all cases, but
`verify_report.json` marks mismatches. The manifest count is only trustworthy
after `matched == total`. Always run the export gate.

### 11.7 `c/` is disposable

`export_c.py` deletes `c/` before regenerating. Any hand edit is lost. Put the
source in `MANUAL` (or a generator) instead.

### 11.8 Near misses are seductive

The 157-byte list insert differs only in store scheduling. It is still not
solved. Do not add it to `MANUAL` "temporarily" to raise the count. The gate
will fail and the manifest will be wrong.

### 11.9 Range-split bodies are not separate functions

A conditional branch outside the recorded body range usually means Ghidra split
a hot/cold body. Merge the adjacent range before testing. Do not invent a new
function at the branch target.

### 11.10 Raw syscall stubs are excluded

`mov rax,imm; jmp` stubs and inline `syscall` wrappers are not honest C. They
stay out of the C set. The assembly reconstruction still covers them.

### 11.11 The payload is one RWE segment

There are no sections or symbols in the flat image. Every address is a virtual
address in the wrapper's single load segment. `vaddr = file offset + 0x100000`.

### 11.12 Ghidra body sizes can differ by one byte

Ghidra models a function body as an address set, so a body can cross a chunk
boundary. `0x197384` is body 1849, decoded 1850. That is documented in
`VERIFICATION.md`; it is not missing code.

### 11.13 Do not use host GCC

Host GCC 13.3.0 will not reproduce the payload. Use Docker `gcc:11`. The exact
11.x minor is unproven, but the pinned image is the working reference.

### 11.14 Do not use OpenGoldHEN as a build base

OpenGoldHEN b18.9 is a cross-check. Its tables match where they overlap, but it
does not cover 13.52 and newer, and its payload/source has been reported as
broken. Nothing in `custom/` or `crecon/` is vendored from it.

---

## 12. Verification gates

Run these before claiming progress:

```sh
# 1. Full multi-compiler match. Expect gcc:11 420/420 (or the new total).
.venv/bin/python research/goldhen/crecon/match_leaves.py

# 2. Export and re-verify with the pinned compiler.
#    Expect "exported N functions, byte-identical: N/N" and exit 0.
.venv/bin/python research/goldhen/crecon/export_c.py

# 3. Triage. Expect solved == manifest count, remaining == 894 - solved.
.venv/bin/python research/goldhen/crecon/rapid.py triage

# 4. Structural reconstruction. Expect overall=PASS.
.venv/bin/python research/goldhen/reconstruction/verify_reconstruction.py

# 5. Loader/custom tests. Expect 12 tests OK.
.venv/bin/python -m unittest discover -s research/goldhen/custom/tests -v
```

Additional checks:

```sh
# Manifest count and per-kind breakdown.
python3 - <<'PY'
import json
from collections import Counter
m = json.load(open("research/goldhen/crecon/c/MANIFEST.json"))
print(len(m))
print(Counter(x["kind"] for x in m).most_common())
PY

# Export report must say matched == total.
python3 - <<'PY'
import json
r = json.load(open("research/goldhen/crecon/c/verify_report.json"))
print(r["matched"], r["total"], r["compiler"])
assert r["matched"] == r["total"]
PY
```

Do not report a function as solved based on `rapid.py test` alone. It must be in
`MANUAL` (or a generator), pass `match_leaves.py` under `gcc:11`, and appear in
the exported manifest with `status: ok`.

---

## 13. Repository state and git hygiene

At handoff:

- Branch: `main`
- Latest commit: `615a814 Tighten the automatic boot path and document the latest run`
- The work tree is **dirty**. Many files were already modified before this
  task; do not revert them blindly.
- `research/` is **untracked**. It contains the entire GoldHEN research tree,
  including the 420 C files, the 894-function decompilation, the assembly
  reconstruction, and the raw payloads.
- `slopvisor_tui.py` and `slopbreak/tests/test_tui.py` are also untracked.
- No commit was made in this session.

`git status --short` currently shows (abridged):

```
 M README.md
 M TECHNICAL.md
 M slopbreak/PROOF.md
 M slopbreak/README.md
 M slopbreak/autojb.py
 M slopbreak/config.example.toml
 M slopbreak/docs/architecture.md
 M slopbreak/docs/troubleshooting.md
 M slopbreak/docs/tuning.md
 M slopbreak/docs/verification.md
 M slopbreak/host/relapse/cache.appcache
 M slopbreak/host/relapse/index.html
 M slopbreak/host/relapse/jb.js
 M slopbreak/tests/test_router.py
 M slopvisor.py
?? research/
?? slopbreak/tests/test_tui.py
?? slopvisor_tui.py
```

The modified root `README.md` and `TECHNICAL.md` are pre-existing changes, not
part of the C reconstruction. Do not discard them. If you commit, stage only
the files you intentionally changed and review `git diff` first. The user did
not ask for a commit; do not push or rewrite history.

---

## 14. Recommended next steps

In order:

1. **Solve the 149-byte parser trio** (`0x11400e`, `0x11f0da`, `0x120ffe`).
   One representative plus `rapid.py clone --test --emit` can add three.
2. **Solve the 93-byte memset-style pair** (`0x1928b4`, `0x1987e4`). The
   length already matches; the layout is the only issue.
3. **Solve the 129-byte overlay pair** (`0x138bb8`, `0x138c3a`). The b18.9
   names are `Game_Overlay::Update_VRAM_USAGE_Label` and
   `Update_RAM_USAGE_Label`; the pair is a duplicate group.
4. **Solve the 157-byte list insert pair** (`0x137f5a`, `0x137ff8`). The only
   difference is branch-1 store scheduling. Try source-order variants that
   make GCC emit `mov [rbx],rax` before `rep movs`.
5. **Solve the 304-byte pair** (`0x130b22`, `0x130c60`).
6. **Solve the 659-byte firmware-table dispatchers** (`0x105ffe`, `0x106524`).
   They are large but structurally identical and have named b18.9 analogues.
7. **Solve the 1562-byte pair** (`0x10114b`, `0x193e4d`).
8. **Work the next singles** from §8.3, smallest first.
9. **Handle split bodies** by merging adjacent ranges, starting with
   `0x191ec4` (15 bytes) and `0x198764` (117 bytes).
10. **Leave the inline syscall** (`0x192e0b`) out of the C set.

Do not chase the 500 target by adding near misses. The count is only meaningful
if every entry passes the byte gate.

---

## 15. Handoff checklist

Before you start:

- [ ] Read §0–§6.
- [ ] Run `rapid.py triage` and confirm `solved 420, remaining 474`.
- [ ] Run `export_c.py` and confirm `420/420`.
- [ ] Confirm Docker `gcc:11` is available.
- [ ] Confirm `.venv/bin/python` has `capstone`.

Before you finish a work session:

- [ ] New functions are in `MANUAL` (or a generator), not hand-edited `c/`.
- [ ] `match_leaves.py` reports `gcc:11` equal to the new total.
- [ ] `export_c.py` reports `matched == total` and exits 0.
- [ ] `c/MANIFEST.json` count matches the claimed solved count.
- [ ] README counts are updated if the headline changed.
- [ ] No near misses were exported.
- [ ] No OpenGoldHEN source was vendored.
- [ ] No `.byte`/assembly shortcut was added to the C set.
- [ ] `git status` is understood; unrelated dirty files were not reverted.

---

## Appendix A — exact commands

### A.1 Full gate

```sh
cd "/home/leo/Desktop/Kernel Research/slopchain"

.venv/bin/python research/goldhen/crecon/match_leaves.py
.venv/bin/python research/goldhen/crecon/export_c.py
.venv/bin/python research/goldhen/crecon/rapid.py triage
.venv/bin/python research/goldhen/reconstruction/verify_reconstruction.py
.venv/bin/python -m unittest discover -s research/goldhen/custom/tests -v
```

### A.2 Test one function

```sh
.venv/bin/python research/goldhen/crecon/rapid.py test 0x137eda /tmp/w/list_append3.c \
    --defsym alloc=0x11c085
```

### A.3 Test a non-CET function

```sh
.venv/bin/python research/goldhen/crecon/rapid.py test 0xADDR /tmp/w/name.c \
    --defsym symbol=0xADDRESS --no-cet
```

### A.4 Test with an extra flag (experiment only)

```sh
.venv/bin/python research/goldhen/crecon/rapid.py test 0xADDR /tmp/w/name.c \
    --defsym symbol=0xADDRESS --flag=-fno-optimize-sibling-calls
```

### A.5 Manual Docker compile

```sh
docker run --rm \
  -v "$PWD/research/goldhen/crecon/build_rapid:/w" \
  -w /w \
  -e CFLAGS="-Os -march=btver2 -mtune=btver2 -fno-stack-protector \
  -fno-asynchronous-unwind-tables -fno-unwind-tables -fpie \
  -ffunction-sections" \
  gcc:11 \
  bash -lc 'gcc $CFLAGS -fcf-protection=full -c /w/src/0.c -o /w/0.o && \
  objdump -dr /w/0.o'
```

### A.6 Rebuild the assembly reconstruction

```sh
cd research/goldhen/reconstruction/source_asm
make
sha256sum payload.bin
# expect 15ea25d9a63a10a70959115ac42bcc6c08d4c656641e2aec3499009adea50edd
```

### A.7 Repack the loader

```sh
.venv/bin/python research/goldhen/custom/repack_loader.py --inspect
.venv/bin/python research/goldhen/custom/repack_loader.py --verify-exact
.venv/bin/python research/goldhen/custom/repack_loader.py \
  --payload /path/to/custom-kpayload.bin \
  --out research/goldhen/custom/out/goldhen_custom.bin
```

---

## Appendix B — file map

### B.1 The work tree

```
research/goldhen/
├── raw/
│   ├── kpayload_b18.14.bin          # decrypted flat payload, 640,536 bytes
│   ├── kpayload_b18.14.elfwrap      # Ghidra wrapper, 644,632 bytes
│   ├── kpayload_b18.14.elf
│   ├── loader_b18.14.elf
│   └── ... offsets JSON
├── decompiled/
│   ├── all_functions.c              # all 894 Ghidra bodies
│   ├── functions/                   # one .c per function
│   └── index.json
├── reconstruction/
│   ├── data/functions.json          # 894 functions: address, size, calls, refs
│   ├── data/disassembly.txt         # every instruction with bytes
│   ├── source/functions/            # Ghidra C per function
│   ├── source_asm/                  # 1,220 .S files + Makefile + link.ld
│   ├── rebuild/                     # byte-level rebuild
│   ├── verify_reconstruction.py
│   ├── VERIFICATION.md
│   └── README.md
├── custom/
│   ├── loader_crypto.py
│   ├── repack_loader.py
│   ├── firmware.py
│   └── tests/
└── crecon/
    ├── match_leaves.py              # multi-GCC classifier + MANUAL
    ├── export_c.py                  # pinned gcc:11 exporter
    ├── rapid.py                     # triage/test/clone
    ├── clones.py                    # machine-generated exact clones
    ├── triage.json                  # current triage snapshot
    ├── c/                           # 420 verified C files + manifest
    ├── build/                       # match_leaves scratch
    ├── build_rapid/                 # rapid.py scratch
    └── README.md
```

### B.2 Key generated files

| File | Meaning |
| --- | --- |
| `crecon/c/MANIFEST.json` | authoritative solved set: address, size, kind, source, symbols, CET, target SHA-256 |
| `crecon/c/verify_report.json` | pinned GCC 11 result; `matched` must equal `total` |
| `crecon/triage.json` | current remaining/actionable/categories/groups/ranked |
| `crecon/clone_candidates.json` | current clone candidates (empty when 0) |
| `crecon/clone_matches.json` | last clone test results |
| `reconstruction/data/functions.json` | 894-function inventory |
| `reconstruction/data/disassembly.txt` | exact instruction listing |
| `reconstruction/VERIFICATION.md` | generated structural verification |

### B.3 Counts at handoff

```
functions:                 894
C solved:                  420
remaining:                 474
actionable:                454
glue/split:                 20
  inline_syscall:            1
  split_body:               19
duplicate groups:            7 (15 functions)
new clone candidates:        0
C files:                   420
CET / non-CET:        373 / 47
C bytes covered:        66,214
source_asm files (incl. .o): 2,446
source_asm .S files:         1,220
decompiled functions:      894
```

---

## Appendix C — glossary

- **kpayload** — the kernel payload embedded in the GoldHEN loader. Here, the
  decrypted 640,536-byte flat image.
- **elfwrap** — a synthetic ELF wrapper around the flat payload so Ghidra can
  load it at `0x100000`.
- **CET** — Control-flow Enforcement Technology. The payload mixes functions
  with and without `endbr64`; the harness selects the flag per function.
- **MANUAL** — the hand-written case dictionary in `match_leaves.py`.
- **manifest** — `c/MANIFEST.json`, the authoritative list of exported solved
  functions.
- **near miss** — a candidate with the right length or shape but non-identical
  bytes. Not solved.
- **split body** — a function whose conditional branch targets outside the
  recorded body range; usually a Ghidra hot/cold split.
- **clone** — a solved function whose normalized shape maps one-to-one onto an
  unresolved function with symbol remapping.
- **proven / supported / hypothesis** — name proof grades. None are claimed
  original identifiers.
- **b18.9** — OpenGoldHEN's older payload, used only as a cross-reference.
- **b18.14** — the target GoldHEN release. Its official source is private.

---

## Appendix D — exact source for the newly solved list add

This is duplicated here so it survives loss of `/tmp/w/list_append3.c`.

```c
typedef unsigned long long u64;
extern void *alloc(u64);
void f(u64 *h,u64 data){u64*n;if(!*h){n=alloc(0x18);*h=n;n[2]=data;n[0]=0;n[1]=0;}else if(*h==h[1]){n=alloc(0x18);u64*old=(u64*)*h;h[1]=n;n[2]=data;n[0]=0;n[1]=(u64)old;*old=(u64)n;return;}else{n=alloc(0x18);u64*old=(u64*)h[1];n[2]=data;n[0]=0;n[1]=(u64)old;*old=(u64)n;}h[1]=n;}
```

`MANUAL` entry:

```python
0x137EDA: ('linked_list_add', "...", {0x11C085: 'alloc'}, True),
0x138F0A: ('linked_list_add', "...", {0x11C085: 'alloc'}, True),
```

Both are 128 bytes, CET, and call `alloc` at `0x11c085`. They are the
`LinkedList<CheatCredit>::add` pair identified from b18.9.

---

## Appendix E — what “done” means

A function is done when all of the following are true:

1. Its C source is in `MANUAL` or a generator, not hand-edited into `c/`.
2. `rapid.py test` or `match_leaves.py` compiles it with `gcc:11`.
3. The linked `.text.f` bytes equal the target bytes exactly.
4. `export_c.py` includes it and reports `status: ok`.
5. `c/MANIFEST.json` contains it with the correct size, kind, symbols, CET flag,
   and target SHA-256.
6. No near miss, `.byte` blob, or OpenGoldHEN source was used to get there.

The project is not done at 500. The payload has 894 functions. 500 is a
milestone, not the finish line. The finish line is 894/894 exact C, or an
explicit, documented decision that a specific function is not honestly
expressible in C (for example, a raw syscall stub) and is excluded by rule.

---

## Appendix F — contact points in the code

If you need to change behavior, these are the files that matter:

| Task | File |
| --- | --- |
| Add a hand-written function | `research/goldhen/crecon/match_leaves.py` (`MANUAL`) |
| Change the compiler flags | `research/goldhen/crecon/match_leaves.py` (`CFLAGS`) |
| Change export behavior | `research/goldhen/crecon/export_c.py` |
| Change triage/clone behavior | `research/goldhen/crecon/rapid.py` |
| Add a generated clone | `research/goldhen/crecon/clones.py` (via `rapid.py clone --emit`) |
| Change the assembly reconstruction | `research/goldhen/reconstruction/decompile/lift_source.py` |
| Change the verifier | `research/goldhen/reconstruction/verify_reconstruction.py` |
| Change loader crypto/repack | `research/goldhen/custom/loader_crypto.py`, `repack_loader.py` |
| Change firmware tables | `research/goldhen/offsets.json`, `custom/firmware.py` |

Do not edit generated outputs (`c/`, `build/`, `build_rapid/`, `source_asm/`)
unless you are deliberately regenerating them with their producer.

---

**End of handoff.** If anything in this document conflicts with the actual
files, the files win. Re-run the gates in §12 before trusting a count.
