# GoldHEN 2.4b18.14 reconstruction verification

- payload: `kpayload_b18.14.elfwrap`
- payload SHA-256: `6326af6018feb034e96ed2f9e3a844ea1983feb7864f56501306b150f7078fa0`
- functions: **894**
- instructions: **57843**
- function bodies: **249011 bytes**
- decoded instruction bytes: **249012 bytes**

## Checks

| check | result | detail |
| --- | --- | --- |
| metadata and disassembly inventories agree | PASS | 894 metadata, 894 disassembly, 0 size mismatches |
| every instruction re-reads byte-exactly from the payload | PASS | 57843 instructions, 0 mismatches |
| instruction addresses ascend and are claimed once | PASS | 0 ordering errors, 0 shared addresses |
| function bodies are fully decoded | PASS | 893/894 exact, 1 chunk-boundary differences, 0 material gaps |
| names are unique lowercase C identifiers | PASS | 894 names, 0 invalid, 0 duplicate |
| recovered code lies inside the loaded image | PASS | 249012 instruction bytes of 640536 load bytes, 502 non-code ranges, 391524 bytes outside functions |
| source tree matches the symbol map | PASS | 894/894 function files, header=present, 0 unreplaced function names |
| every name has a justified proof grade | PASS | 158 proven, 83 supported, 653 hypothesis; 0 ungraded, 0 false proven, 0 claimed originals, 0 ledger mismatches |
| payload reassembles byte-identically | PASS | 644632 bytes rebuilt, sha256 matches |
| mnemonic source tree rebuilds byte-identically | PASS | 640536 image bytes, sha256 matches (15ea25d9a63a10a7...) |

## Bytes outside any function

The payload is one RWE PT_LOAD segment, so this covers the whole image.
The ranges below are data, jump tables, literal pools and alignment
padding; they are not attributed to a function.

| start | end | bytes |
| --- | --- | ---: |
| `0x100000` | `0x100005` | 5 |
| `0x1003a1` | `0x1007f0` | 1103 |
| `0x1008f4` | `0x100945` | 81 |
| `0x100ada` | `0x100b26` | 76 |
| `0x100e6f` | `0x100f92` | 291 |
| `0x10182c` | `0x101873` | 71 |
| `0x101956` | `0x1019fc` | 166 |
| `0x101d5e` | `0x101d67` | 9 |
| `0x101ea9` | `0x102023` | 378 |
| `0x102043` | `0x10207b` | 56 |
| `0x1021f7` | `0x1022b5` | 190 |
| `0x102375` | `0x102410` | 155 |
| `0x102513` | `0x102534` | 33 |
| `0x102684` | `0x102695` | 17 |
| `0x1031d9` | `0x10325a` | 129 |
| `0x10389f` | `0x1038a4` | 5 |
| `0x1059cd` | `0x105c09` | 572 |
| `0x105ef4` | `0x105f0c` | 24 |
| `0x105f85` | `0x105fe7` | 98 |
| `0x106291` | `0x106524` | 659 |
| `0x113dca` | `0x113ddf` | 21 |
| `0x113e62` | `0x113e77` | 21 |
| `0x113ec2` | `0x11400e` | 332 |
| `0x1140a3` | `0x1140a4` | 1 |
| `0x1140f2` | `0x11410c` | 26 |
| `0x114123` | `0x114124` | 1 |
| `0x11468b` | `0x11468c` | 1 |
| `0x114865` | `0x114866` | 1 |
| `0x1148b3` | `0x1148b4` | 1 |
| `0x114d40` | `0x114d8a` | 74 |
| `0x114dc9` | `0x114dca` | 1 |
| `0x114e4d` | `0x114e4e` | 1 |
| `0x114fc6` | `0x114fe6` | 32 |
| `0x115051` | `0x115052` | 1 |
| `0x115355` | `0x115356` | 1 |
| `0x11574d` | `0x1157c4` | 119 |
| `0x1157ed` | `0x1157ee` | 1 |
| `0x115899` | `0x1158c2` | 41 |
| `0x11591f` | `0x115920` | 1 |
| `0x115997` | `0x115998` | 1 |
| `0x1165e3` | `0x1165e4` | 1 |
| `0x11719f` | `0x1171a0` | 1 |
| `0x1173f7` | `0x1174cc` | 213 |
| `0x11785b` | `0x1179d0` | 373 |
| `0x1180e3` | `0x11810b` | 40 |
| `0x1181be` | `0x1181e2` | 36 |
| `0x118451` | `0x118452` | 1 |
| `0x1188e9` | `0x118924` | 59 |
| `0x1189c7` | `0x1189c8` | 1 |
| `0x118a5f` | `0x118a60` | 1 |
| `0x118ace` | `0x118af8` | 42 |
| `0x118b31` | `0x118b32` | 1 |
| `0x118b6f` | `0x118b70` | 1 |
| `0x118c67` | `0x118c68` | 1 |
| `0x118dcf` | `0x118dd0` | 1 |
| `0x118deb` | `0x118dec` | 1 |
| `0x118ea7` | `0x118ea8` | 1 |
| `0x118ef3` | `0x118ef4` | 1 |
| `0x118f3f` | `0x118f40` | 1 |
| `0x118f97` | `0x11908c` | 245 |
| `0x119117` | `0x119118` | 1 |
| `0x119205` | `0x119206` | 1 |
| `0x1192e5` | `0x1192e6` | 1 |
| `0x119391` | `0x119392` | 1 |
| `0x11958b` | `0x11958c` | 1 |
| `0x1195ed` | `0x1195ee` | 1 |
| `0x11963c` | `0x119646` | 10 |
| `0x119831` | `0x119832` | 1 |
| `0x119a4b` | `0x119a4c` | 1 |
| `0x119f31` | `0x119f32` | 1 |
| `0x11a03f` | `0x11a2d2` | 659 |
| `0x11a31d` | `0x11a38c` | 111 |
| `0x11a3f9` | `0x11a3fa` | 1 |
| `0x11a717` | `0x11a718` | 1 |
| `0x11a7db` | `0x11a7dc` | 1 |
| `0x11a9d3` | `0x11a9d4` | 1 |
| `0x11aa3f` | `0x11ab06` | 199 |
| `0x11ac69` | `0x11acc6` | 93 |
| `0x11af53` | `0x11af54` | 1 |
| `0x11afdb` | `0x11afdc` | 1 |
| `0x11b063` | `0x11b064` | 1 |
| `0x11b0f5` | `0x11b0f6` | 1 |
| `0x11b17d` | `0x11b1a2` | 37 |
| `0x11b58b` | `0x11b5c9` | 62 |
| `0x11beb0` | `0x11bf08` | 88 |
| `0x11bff5` | `0x11c004` | 15 |
| `0x11c03d` | `0x11c054` | 23 |
| `0x11c08f` | `0x11c095` | 6 |
| `0x11c0a5` | `0x11c0b7` | 18 |
| `0x11d26b` | `0x11d276` | 11 |
| `0x11d373` | `0x11d374` | 1 |
| `0x11d392` | `0x11d3b0` | 30 |
| `0x11d433` | `0x11d434` | 1 |
| `0x11d4b4` | `0x11d518` | 100 |
| `0x11d71a` | `0x11d7fd` | 227 |
| `0x11d834` | `0x11d8a6` | 114 |
| `0x11e313` | `0x11e314` | 1 |
| `0x11e319` | `0x11e31a` | 1 |
| `0x11e3ce` | `0x11e478` | 170 |
| `0x11e7a5` | `0x11e7a6` | 1 |
| ... | ... | 402 more ranges |

## Notes

Ghidra models a function body as an address set, so a body can cross a
chunk boundary and its instruction byte total can differ by one or two
bytes from the body size. The following differences are that artifact,
not missing code:

- `0x197384`: body 1849 bytes, decoded 1850 bytes

## Scope

Proven: the function inventory is complete and non-overlapping, every
decoded instruction re-reads byte-exactly from the shipped payload, every
function body is accounted for, all remaining image bytes are listed, every
name has a proof grade, and the accounted source reassembles into a
byte-identical payload file, and the editable per-function mnemonic
tree in `source_asm/` rebuilds into the identical image with as/ld.

Not proven: that decompiled C recompiles to identical instructions, or
that runtime behavior matches. Those need a differential oracle.

Overall: **PASS**
