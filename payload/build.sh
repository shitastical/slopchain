#!/usr/bin/env bash
# Rebuild the flat ps4-slopvisor payload.
#
# The loader maps one RWE PT_LOAD at vaddr 0 and resolves nothing, so the link
# must end with zero undefined symbols and zero relocations. The prebuilt
# objects in prebuilt/ come from ps4-payload-sdk; only main.c changes here.
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
SDK="${PS4_PAYLOAD_SDK:-/tmp/slopvisor-build/sdk/ps4-payload-sdk}"
INCLUDE="$SDK/target/include"
CC="${CLANG:-clang-18}"
LD="${LDLLD:-ld.lld}"
RES="$("$CC" -print-resource-dir)/include"
PORT="${SLOPVISOR_PORT:-9103}"
OUT="${OUT:-$HERE/slopvisor.elf}"
TMP="$(mktemp -d "${TMPDIR:-/dev/shm}/slopvisor-build.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT
OBJ="$TMP/main.o"

for f in "$HERE"/prebuilt/start-lnc.o "$HERE"/prebuilt/mini-lnc.o \
         "$HERE"/prebuilt/sha256-lnc.o "$HERE"/prebuilt/dlfcn.o \
         "$HERE"/prebuilt/kernel-lnc.o "$HERE"/prebuilt/nid-lnc.o; do
    [[ -f "$f" ]] || { echo "missing build object: $f" >&2; exit 1; }
done
[[ -f "$INCLUDE/ps4/klog.h" ]] || { echo "missing payload SDK: $SDK" >&2; exit 1; }

"$CC" --target=x86_64-pc-freebsd12-elf \
    -D__SCE__ -D__PS4__ -D__ORBIS__ -D__OPENORBIS__ \
    -O2 -g -fPIC -mstackrealign -march=btver2 -nostdinc \
    -isystem "$RES" -isystem "$INCLUDE" \
    -DSLOPVISOR_PORT="$PORT" -DSLOPVISOR_RAISE_CREDENTIALS=1 \
    -c "$HERE/main.c" -o "$OBJ"

"$LD" -shared -Bsymbolic -T "$HERE/flat.script" -o "$OUT" \
    "$HERE/prebuilt/start-lnc.o" "$HERE/prebuilt/mini-lnc.o" \
    "$OBJ" "$HERE/prebuilt/sha256-lnc.o" "$HERE/prebuilt/dlfcn.o" \
    "$HERE/prebuilt/kernel-lnc.o" "$HERE/prebuilt/nid-lnc.o"

if readelf -sW "$OUT" | awk '$7 == "UND" && $4 != "NOTYPE" && $4 != "SECTION" { found = 1; print } END { exit !found }'; then
    echo "flat payload has undefined symbols" >&2
    exit 1
fi
if readelf -rW "$OUT" | grep -q 'R_X86_64'; then
    echo "flat payload has relocations" >&2
    readelf -rW "$OUT" >&2
    exit 1
fi

readelf -h "$OUT" | grep -E 'Type:|Entry point'
ls -l "$OUT"
sha256sum "$OUT"
