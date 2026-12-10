#!/bin/bash
set -u
ok=0; tot=0
gcc $CFLAGS -fcf-protection=full -c /w/src/0.c -o /w/0.o 2>/dev/null || { echo '0 COMPILE_FAIL'; continue; }
objcopy --set-section-alignment .text.f=1 /w/0.o /w/0.a.o 2>/dev/null || cp /w/0.o /w/0.a.o
ld -o /w/0.elf /w/0.a.o -T /w/0.ld --defsym alloc=0x11c085 2>/dev/null || { echo '0 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/0.elf /w/0.bin 2>/dev/null || { echo '0 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/0.bin /w/target/0.bin; then ok=$((ok+1)); echo '0 MATCH 0x138f0a'; else echo '0 DIFF 0x138f0a'; fi
echo "SUMMARY $ok/$tot"
