# Binary-matching C reconstruction

Goal: express the shipped GoldHEN 2.4b18.14 kpayload as real, editable C that
recompiles to the **exact original bytes**, function by function. This is not
Ghidra pseudocode and not an assembly rebuild; each file in `c/` is compiled
and compared byte-for-byte with the payload at the function's original address.

Input: `../raw/kpayload_b18.14.bin`, 640,536 bytes, SHA-256
`15ea25d9a63a10a70959115ac42bcc6c08d4c656641e2aec3499009adea50edd`.

## Recovered toolchain

The compiler and flags were identified from codegen fingerprints, not guessed.
The strongest evidence:

| observation | conclusion |
| --- | --- |
| 1,070 `endbr64` occurrences, but many function entries have none | mixed CET: some translation units built with CET, some without |
| matching one function requires GCC's exact register allocation and scheduling | **GCC 11** (only version matching all 420) |
| 34 struct-initializer functions match GCC 9, 10, 11, 12, 13 and fail GCC 8 | **GCC 9 or newer** |
| 315 VEX instructions, **zero** legacy SSE forms, 3 `andn`, no AVX2, no FMA | `-march=btver2 -mtune=btver2` (PS4 Jaguar: AVX + BMI1 only) |
| function bodies start at unaligned addresses (494 of 782 `endbr64` functions are immediately adjacent); `rep movsd` copies | `-Os` |
| global loads are direct RIP-relative (`mov eax,[rip+disp]`), not GOT | `-fpie` plus GNU ld relaxation of `GOTPCREL` in the monolithic link |
| two functions realign the stack through `r10` before passing a 32-byte-aligned struct by value | GCC dynamic realignment; reproduced by GCC 8-13, not Clang 18 |
| no `.eh_frame`, no stack-canary references | `-fno-asynchronous-unwind-tables -fno-unwind-tables -fno-stack-protector` |

Release date is 13 Nov 2026. Differential matching pins the major version to
**GCC 11**: 420/420 functions match on GCC 11. GCC 8 / 9 / 10 / 12 / 13 match
211 / 406 / 402 / 303 / 297 respectively. The exact 11.x minor is still
unproven.
`export_c.py` runs the pinned `gcc:11` image.

CET is not uniform in the shipped payload: functions such as `0x105ed7` and
`0x1291d2` start without `endbr64`, while neighbouring functions have it. The
harness therefore compiles each function with `-fcf-protection=full` or
`-fcf-protection=none` according to its shipped entry bytes. There is no
single global CET flag that reproduces every body.

The public Scene-Collective ps4-hen kpayload Makefile (GoldHEN's lineage)
independently confirms the flags: `-Os -std=gnu11 ... -march=btver2 -mtune=btver2
-m64 -mabi=sysv -mcmodel=small -fpie`. The `lea rsi/rdi,[rip+...]` tail
wrappers only reproduce under `-fpie`, so the payload was built with it.

Recovered compile flags used by the harness:

```
-Os -march=btver2 -mtune=btver2 -m64 -mabi=sysv -mcmodel=small
-fpie -fno-stack-protector
-fno-asynchronous-unwind-tables -fno-unwind-tables -ffunction-sections
```

## Results

| quantity | value |
| --- | ---: |
| functions in payload | 894 |
| functions recompiled byte-identically | **420** |
| match rate on GCC 11 | 420/420 |
| match rate on GCC 9 / 10 / 12 / 13 | 406 / 402 / 303 / 297 |
| match rate on GCC 8 | 211/420 |

The largest families are 33 struct initializers, 33 constant-pair returns, 33
constant-table builders and 33 fixed-template constructors. The rest is a long
tail of call/argument forwarders, fixed-descriptor read wrappers, tail-call
adapters, setting-sync tails, stat-formatting updates, TLS syscall wrappers,
void guard chains, FTP/VSH toggles, nested-list frees, lookup dispatchers,
thread-start guards, notify-then-call adapters, guard-chain dispatchers,
property setters, allocation/registration wrappers, individual leaf helpers
and wrappers recovered by pairing a caller with its callee so GCC applies
interprocedural register allocation. `c/MANIFEST.json` is the authoritative
per-kind breakdown; do not infer it from this prose.

`c/` contains one C file per matched function plus `MANIFEST.json` (address,
size, source, symbols, target SHA-256) and `verify_report.json`.

## Rapid loop

`rapid.py` is the working tool for the remaining 474 functions. Before linking
it forces `.text.f` to 1-byte alignment; GCC can otherwise give an optimized
or CET body a 16-byte section alignment, silently moving the candidate past
the target address and making every `rel32` call look wrong.

```sh
# Rank unresolved functions, find duplicate families and solved-shape clones.
.venv/bin/python research/goldhen/crecon/rapid.py triage

# Test one hand-written source against one address.
.venv/bin/python research/goldhen/crecon/rapid.py test 0x138bb8 trial.c \
    --defsym enabled=0x18a2eb --defsym getf=0x119118

# Compile every clone candidate and emit only exact matches to clones.py.
.venv/bin/python research/goldhen/crecon/rapid.py clone --test --emit
```

The cloner normalizes instruction shape, register allocation, instruction
lengths, non-symbol immediates and CET mode. A target is only proposed when
every differing address maps one-to-one onto a symbol in a solved template;
`clone --test` still byte-compares each candidate before `clones.py` is
written, and `match_leaves.py` imports `clones.py` automatically. The cloner
has emitted three exact cross-address clones so far (`0x117b89`, `0x19513c`,
`0x1951c7`); a fresh `triage` currently has no new clone candidates.

`triage` currently reports **454 actionable** functions out of 474 remaining.
The other 20 are 1 inline syscall and 19 range-split bodies. Priority order for the remainder:

1. **Duplicate families.** `triage` reports 7 groups covering 15 unresolved
   functions: the 149-byte parser trio and six pairs from 93 to 1,562 bytes.
   Solve one representative and `clone --test --emit` propagates it to every
   remaining member.
2. **Template extensions.** The solved setting-sync, lookup-dispatch, VSH-menu
   and overlay-stat families already share exact source templates; add the
   next variant instead of writing a new body.
3. **Near-miss source shaping.** Three families compile to the right shape but
   differ in scheduling or duplicated checks: the 157-byte list insert
   (`0x137f5a`/`0x137ff8`), the 93-byte memset-style pair
   (`0x1928b4`/`0x1987e4`), and the 149-byte parser/cleanup trio
   (`0x11400e`/`0x11f0da`/`0x120ffe`). These need source-order experiments,
   not new analysis.
4. **Range-split bodies.** 19 functions have a conditional branch outside the
   recorded body range. Most are hot/cold splits; recover them by merging the
   adjacent range before testing, not by guessing a separate function.
5. **Call-aware templates.** Dispatch and tail-call adapters are the largest
   remaining mechanical class; the same byte gate applies.
6. **Excluded.** Raw `mov rax,imm; jmp` syscall stubs, inline `syscall`
   wrappers and PLT/import thunks are not honest C and stay out of the C set.

## Reproduce

```sh
.venv/bin/python research/goldhen/crecon/match_leaves.py   # GCC 8..13 in Docker
.venv/bin/python research/goldhen/crecon/export_c.py       # export + gcc:11
```

`match_leaves.py` classifies functions, generates C, compiles inside
`gcc:8`..`gcc:13` images, links each function at its original address with a
generated linker script and `--defsym` for referenced globals, and compares
the bytes. `export_c.py` writes the verified sources and re-checks them with
the pinned `gcc:11` image (per-function CET flag); it exits non-zero on any
mismatch.

## Limits

- Only functions with a provable one-to-one C shape are included. The payload
  median function is 123 bytes; the remaining 474 functions involve control
  flow, calls, structures and recovered types, and are not yet expressed as C.
- GCC 11 is the only major version that matches the full current set. The
  exact 11.x minor and the distribution patch level are still unproven; a
  function whose codegen changed inside the 11.x series would settle it.
- This directory does not claim a complete C rebuild of the payload. It is the
  verified base for one: each new function must pass the same byte comparison
  before it is added.
