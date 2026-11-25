#!/usr/bin/env bash
# Rebuild the flat ps4-slopvisor payload.
#
# Build numbers, not semantic versions: each successful build consumes the next
# five-digit value in payload/BUILD, is named slopvisor-b000NN.elf, and appends
# a row to payload/BUILDS.tsv. b00040 is the declared baseline; b00041 onward
# increments for real. The earlier version-labeled payloads are not counted. A
# failed build does not consume a number.
#
# The loader maps one RWE PT_LOAD at vaddr 0 and resolves nothing, so the link
# must end with zero undefined symbols and zero relocations. The prebuilt
# objects in prebuilt/ come from ps4-payload-sdk; only main.c changes here.
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
# Persistent SDK cache: /tmp does not survive a reboot, and every rebuild
# needs target/include. Clone once on demand instead of failing.
SDK="${PS4_PAYLOAD_SDK:-${XDG_CACHE_HOME:-$HOME/.cache}/slopvisor/ps4-payload-sdk}"
if [[ ! -f "$SDK/target/include/ps4/klog.h" && ! -f "$SDK/include/ps4/klog.h" ]]; then
    echo "payload SDK missing at $SDK; cloning ps4-payload-sdk" >&2
    mkdir -p "$(dirname "$SDK")"
    git clone --depth 1 https://github.com/ps4-payload-dev/sdk.git "$SDK" >&2
fi
# The upstream SDK keeps its headers in include/; older checkouts used
# target/include, so accept either.
if [[ -d "$SDK/target/include" ]]; then INCLUDE="$SDK/target/include"
else INCLUDE="$SDK/include"; fi
CC="${CLANG:-clang-18}"
LD="${LDLLD:-ld.lld}"
RES="$("$CC" -print-resource-dir)/include"
PORT="${SLOPVISOR_PORT:-9103}"
# The upstream SDK ships the FreeBSD 9.3 userland headers beside include/ps4;
# a built sysroot (target/include) already contains them.
FREEBSD_INC=""
if [[ -d "$INCLUDE/freebsd-9.3" ]]; then FREEBSD_INC="$INCLUDE/freebsd-9.3"; fi
BUILD_FILE="$HERE/BUILD"
TMP="$(mktemp -d "${TMPDIR:-/dev/shm}/slopvisor-build.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT
OBJ="$TMP/main.o"
START="$TMP/start.o"

[[ -f "$BUILD_FILE" ]] || printf '00000\n' > "$BUILD_FILE"
CUR="$(tr -dc '0-9' < "$BUILD_FILE")"
if [[ ${#CUR} -ne 5 ]]; then
    echo "BUILD must contain exactly five digits, got: $CUR" >&2
    exit 1
fi
NEXT="$(printf '%05d' $((10#$CUR + 1)))"
BUILD_ID="b$NEXT"
OUT="${OUT:-$HERE/slopvisor-$BUILD_ID.elf}"
if [[ "$OUT" == "$HERE"/slopvisor-b*.elf && -e "$OUT" ]]; then
    echo "refusing to overwrite existing build artifact: $OUT" >&2
    exit 1
fi

for f in "$HERE"/prebuilt/mini-lnc.o "$HERE"/prebuilt/sha256-lnc.o \
         "$HERE"/prebuilt/dlfcn.o "$HERE"/prebuilt/kernel-lnc.o \
         "$HERE"/prebuilt/nid-lnc.o; do
    [[ -f "$f" ]] || { echo "missing build object: $f" >&2; exit 1; }
done
[[ -f "$INCLUDE/ps4/klog.h" ]] || { echo "missing payload SDK headers: $INCLUDE" >&2; exit 1; }

"$CC" --target=x86_64-pc-freebsd12-elf \
    -D__SCE__ -D__PS4__ -D__ORBIS__ -D__OPENORBIS__ \
    -O2 -g -fPIC -mstackrealign -march=btver2 \
    -c "$HERE/start.S" -o "$START"

"$CC" --target=x86_64-pc-freebsd12-elf \
    -D__SCE__ -D__PS4__ -D__ORBIS__ -D__OPENORBIS__ \
    -O2 -g -fPIC -mstackrealign -march=btver2 -nostdinc \
    -isystem "$RES" -isystem "$INCLUDE" \
    ${FREEBSD_INC:+-isystem "$FREEBSD_INC"} \
    -DSLOPVISOR_PORT="$PORT" -DSLOPVISOR_RAISE_CREDENTIALS=1 \
    -DSLOPVISOR_BUILD_STR="\"slopvisor-$BUILD_ID\"" \
    -c "$HERE/main.c" -o "$OBJ"

"$LD" -shared -Bsymbolic -T "$HERE/flat.script" -o "$OUT" \
    "$START" "$HERE/prebuilt/mini-lnc.o" \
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

SHA="$(sha256sum "$OUT" | awk '{print $1}')"
printf '%s\n' "$NEXT" > "$BUILD_FILE"
printf '%s\t%s\t%s\t%s\n' "$BUILD_ID" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$SHA" \
    "${BUILD_NOTE:-}" >> "$HERE/BUILDS.tsv"
if [[ "$OUT" != "$HERE/slopvisor.elf" ]]; then
    cp -f "$OUT" "$HERE/slopvisor.elf"
fi

readelf -h "$OUT" | grep -E 'Type:|Entry point'
ls -l "$OUT"
echo "sha256 $SHA"
echo "build $BUILD_ID -> $OUT"
