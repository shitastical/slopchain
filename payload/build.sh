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
STRIP="${STRIP:-strip}"
OBJCOPY="${OBJCOPY:-objcopy}"
RES="$("$CC" -print-resource-dir)/include"
PORT="${SLOPVISOR_PORT:-9103}"
if [[ ! "$PORT" =~ ^[0-9]{1,5}$ ]] || ((10#$PORT < 1 || 10#$PORT > 65535)); then
    echo "SLOPVISOR_PORT must be 1-65535, got: $PORT" >&2
    exit 1
fi
# full   = the owner's build: every command, no gate, identical to before.
# shared = a compatibility build with readable public commands behind a grant.
# cloud  = the distributable cloud build: no readable command dispatch, only
#          signed and sequenced action frames. The owner's full build is never
#          produced by this profile.
PROFILE="${SLOPVISOR_PROFILE:-full}"
GRANT_PUBKEY=""
CLOUD=0
SEALED=0
case "$PROFILE" in
    full)
        DEBUG_FLAGS="-g"
        SECTION_FLAGS=""
        LINK_FLAGS=""
        ;;
    shared|cloud)
        CLOUD=1
        # A distributable ELF must not carry the map. No DWARF, one section
        # per function, and dead sections discarded before symbols are stripped.
        DEBUG_FLAGS="-g0"
        SECTION_FLAGS="-ffunction-sections -fdata-sections"
        LINK_FLAGS="--gc-sections"
        GRANT_PUBKEY="${SLOPVISOR_GRANT_PUBKEY:-}"
        if [[ ! "$GRANT_PUBKEY" =~ ^[0-9a-fA-F]{64}$ ]]; then
            echo "$PROFILE build requires SLOPVISOR_GRANT_PUBKEY (64 hex characters)" >&2
            exit 1
        fi
        if [[ "$PROFILE" == "cloud" ]]; then SEALED=1; fi
        ;;
    *) echo "SLOPVISOR_PROFILE must be full, shared, or cloud, got: $PROFILE" >&2; exit 1 ;;
esac
# Optional per-recipient tag for the full owner build. The shared build uses a
# fixed public label instead, so it never carries the owner's build counter.
TAG="${SLOPVISOR_BUILD_TAG:-}"
if [[ -n "$TAG" && ! "$TAG" =~ ^[A-Za-z0-9._-]{1,32}$ ]]; then
    echo "SLOPVISOR_BUILD_TAG must be 1-32 safe characters, got: $TAG" >&2
    exit 1
fi
# The upstream SDK ships the FreeBSD 9.3 userland headers beside include/ps4;
# a built sysroot (target/include) already contains them.
FREEBSD_INC=""
if [[ -d "$INCLUDE/freebsd-9.3" ]]; then FREEBSD_INC="$INCLUDE/freebsd-9.3"; fi
BUILD_FILE="$HERE/BUILD"
TMP="$(mktemp -d "${TMPDIR:-/dev/shm}/slopvisor-build.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT
OBJ="$TMP/main.o"
START="$TMP/start.o"
GRANT_OBJ="$TMP/grant.o"
ACTION_OBJ="$TMP/action.o"
TWEET_OBJ="$TMP/tweetnacl.o"
RANDOM_OBJ="$TMP/tweetnacl_random.o"
KERNEL_OBJ="$TMP/kernel.o"
KERNEL_LINK="$HERE/prebuilt/kernel-lnc.o"

[[ -f "$BUILD_FILE" ]] || printf '00000\n' > "$BUILD_FILE"
CUR="$(tr -dc '0-9' < "$BUILD_FILE")"
if [[ ${#CUR} -ne 5 ]]; then
    echo "BUILD must contain exactly five digits, got: $CUR" >&2
    exit 1
fi
NEXT="$(printf '%05d' $((10#$CUR + 1)))"
BUILD_ID="b$NEXT"
LABEL="$BUILD_ID${TAG:+-$TAG}"
if [[ "$PROFILE" == "shared" ]]; then
    OUT="${OUT:-$HERE/slopvisor-shared.elf}"
elif [[ "$PROFILE" == "cloud" ]]; then
    OUT="${OUT:-$HERE/slopvisor-cloud.elf}"
else
    OUT="${OUT:-$HERE/slopvisor-$BUILD_ID.elf}"
fi
OUT_ABS="$(realpath -m "$OUT")"
if [[ "$PROFILE" != "full" && "$OUT_ABS" == "$HERE/slopvisor.elf" ]]; then
    echo "refusing to write a $PROFILE build over the owner payload" >&2
    exit 1
fi
if [[ "$OUT_ABS" == "$HERE"/slopvisor-b*.elf && -e "$OUT_ABS" ]]; then
    echo "refusing to overwrite existing build artifact: $OUT" >&2
    exit 1
fi

for f in "$HERE"/prebuilt/mini-lnc.o "$HERE"/prebuilt/sha256-lnc.o \
         "$HERE"/prebuilt/dlfcn.o "$HERE"/prebuilt/nid-lnc.o; do
    [[ -f "$f" ]] || { echo "missing build object: $f" >&2; exit 1; }
done
if [[ "$PROFILE" == "full" ]]; then
    [[ -f "$HERE/prebuilt/kernel-lnc.o" ]] || {
        echo "missing build object: $HERE/prebuilt/kernel-lnc.o" >&2
        exit 1
    }
fi
[[ -f "$INCLUDE/ps4/klog.h" ]] || { echo "missing payload SDK headers: $INCLUDE" >&2; exit 1; }

"$CC" --target=x86_64-pc-freebsd12-elf \
    -D__SCE__ -D__PS4__ -D__ORBIS__ -D__OPENORBIS__ \
    -O2 $DEBUG_FLAGS -fPIC -mstackrealign -march=btver2 \
    -c "$HERE/start.S" -o "$START"

if [[ "$PROFILE" == "shared" ]]; then
    BUILD_STR="slopvisor-shared"
elif [[ "$PROFILE" == "cloud" ]]; then
    BUILD_STR="slopvisor-cloud"
else
    BUILD_STR="slopvisor-$LABEL"
fi

"$CC" --target=x86_64-pc-freebsd12-elf \
    -D__SCE__ -D__PS4__ -D__ORBIS__ -D__OPENORBIS__ \
    -O2 $DEBUG_FLAGS -fPIC -mstackrealign -march=btver2 -nostdinc \
    -isystem "$RES" -isystem "$INCLUDE" \
    ${FREEBSD_INC:+-isystem "$FREEBSD_INC"} \
    $SECTION_FLAGS \
    -DSLOPVISOR_PORT="$PORT" -DSLOPVISOR_RAISE_CREDENTIALS=1 \
    -DSLOPVISOR_CLOUD="$CLOUD" -DSLOPVISOR_SEALED="$SEALED" \
    -DSLOPVISOR_PROFILE_NAME="\"$PROFILE\"" \
    -DSLOPVISOR_GRANT_PUBKEY="\"$GRANT_PUBKEY\"" \
    -DSLOPVISOR_BUILD_STR="\"$BUILD_STR\"" \
    -c "$HERE/main.c" -o "$OBJ"

LINK_EXTRA=()
if [[ "$PROFILE" == "shared" || "$PROFILE" == "cloud" ]]; then
    # The prebuilt kernel object is one .text section, so --gc-sections cannot
    # discard the credential and VM helpers this payload never calls. Rebuild
    # the same upstream SDK source with one section per function and let the
    # linker keep only the dependency closure of __kernel_init and the ucred
    # accessors used by raise_credentials().
    KERNEL_SRC="$SDK/crt/kernel.c"
    [[ -f "$KERNEL_SRC" ]] || {
        echo "shared build needs the SDK kernel source at $KERNEL_SRC" >&2
        exit 1
    }
    "$CC" --target=x86_64-pc-freebsd12-elf \
        -D__SCE__ -D__PS4__ -D__ORBIS__ -D__OPENORBIS__ \
        -O2 $DEBUG_FLAGS -fPIC -mstackrealign -march=btver2 -nostdinc \
        -fvisibility=hidden \
        -isystem "$RES" -isystem "$INCLUDE" \
        ${FREEBSD_INC:+-isystem "$FREEBSD_INC"} \
        -ffunction-sections -fdata-sections -I"$SDK/crt" \
        -c "$KERNEL_SRC" -o "$KERNEL_OBJ"
    KERNEL_LINK="$KERNEL_OBJ"
fi
if [[ "$PROFILE" == "shared" || "$PROFILE" == "cloud" ]]; then
    sources=(grant.c tweetnacl.c tweetnacl_random.c)
    if [[ "$PROFILE" == "cloud" ]]; then sources+=(action.c); fi
    for src in "${sources[@]}"; do
        [[ -f "$HERE/$src" ]] || { echo "missing $PROFILE source: $src" >&2; exit 1; }
    done
    objects=("grant.c:$GRANT_OBJ" "tweetnacl.c:$TWEET_OBJ" \
             "tweetnacl_random.c:$RANDOM_OBJ")
    if [[ "$PROFILE" == "cloud" ]]; then objects+=("action.c:$ACTION_OBJ"); fi
    for pair in "${objects[@]}"; do
        src="${pair%%:*}"; obj="${pair##*:}"
        "$CC" --target=x86_64-pc-freebsd12-elf \
            -D__SCE__ -D__PS4__ -D__ORBIS__ -D__OPENORBIS__ \
            -O2 $DEBUG_FLAGS -fPIC -mstackrealign -march=btver2 -nostdinc \
            -isystem "$RES" -isystem "$INCLUDE" \
            ${FREEBSD_INC:+-isystem "$FREEBSD_INC"} \
            $SECTION_FLAGS -I"$HERE" -c "$HERE/$src" -o "$obj"
    done
    LINK_EXTRA=("$GRANT_OBJ" "$TWEET_OBJ" "$RANDOM_OBJ")
    if [[ "$PROFILE" == "cloud" ]]; then LINK_EXTRA+=("$ACTION_OBJ"); fi
fi

"$LD" -shared -Bsymbolic $LINK_FLAGS -T "$HERE/flat.script" -o "$OUT" \
    "$START" "$HERE/prebuilt/mini-lnc.o" \
    "$OBJ" "$HERE/prebuilt/sha256-lnc.o" "$HERE/prebuilt/dlfcn.o" \
    "$KERNEL_LINK" "$HERE/prebuilt/nid-lnc.o" \
    "${LINK_EXTRA[@]}"

if readelf -sW "$OUT" | awk '$7 == "UND" && $4 != "NOTYPE" && $4 != "SECTION" { found = 1; print } END { exit !found }'; then
    echo "flat payload has undefined symbols" >&2
    exit 1
fi
if readelf -rW "$OUT" | grep -q 'R_X86_64'; then
    echo "flat payload has relocations" >&2
    readelf -rW "$OUT" >&2
    exit 1
fi

if [[ "$PROFILE" == "shared" || "$PROFILE" == "cloud" ]]; then
    if nm "$OUT" | grep -qE ' kernel_get_ucred_(uid|ruid|rgid|svuid|svgid|attrs)$| kernel_set_ucred_(uid|ruid|rgid|svuid|svgid|attrs|prison)$| kernel_set_proc_(rootdir|jaildir)$| kernel_set_vmem_protection$| kernel_set_qaflags$'; then
        echo "shared payload retained unused kernel credential helper" >&2
        nm "$OUT" | grep -E ' kernel_(set|get)_ucred_| kernel_set_proc_| kernel_set_vmem_protection| kernel_set_qaflags' >&2
        exit 1
    fi
    "$STRIP" --strip-all "$OUT"
    # -shared leaves an allocated .dynsym/.dynstr even though the flat payload
    # has no dynamic linker. Those names expose the kernel helper API; remove
    # the tables and the empty dynamic section before the string scrub.
    "$OBJCOPY" -R .dynsym -R .dynstr -R .hash -R .gnu.hash -R .dynamic -R .got "$OUT"
    python3 "$HERE/scrub_shared.py" "$OUT"
    if readelf -SW "$OUT" | grep -qE '\.(dynsym|dynstr|gnu\.hash|hash|dynamic|symtab)[[:space:]]'; then
        echo "$PROFILE payload still has a symbol or dynamic table" >&2
        readelf -SW "$OUT" >&2
        exit 1
    fi
    if readelf -sW "$OUT" | grep -q 'Symbol table'; then
        echo "$PROFILE payload still has symbols" >&2
        exit 1
    fi
    if readelf -rW "$OUT" | grep -q 'R_X86_64'; then
        echo "$PROFILE payload has relocations after objcopy" >&2
        exit 1
    fi
fi

SHA="$(sha256sum "$OUT" | awk '{print $1}')"
printf '%s\n' "$NEXT" > "$BUILD_FILE"
printf '%s\t%s\t%s\t%s\n' "$LABEL" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$SHA" \
    "${BUILD_NOTE:-}${BUILD_NOTE:+ }profile=$PROFILE" >> "$HERE/BUILDS.tsv"
# Only the private build may become the flashed slopvisor.elf. A shared build
# must never be left behind as the artifact the owner loads.
if [[ "$OUT" != "$HERE/slopvisor.elf" && "$PROFILE" == "full" ]]; then
    cp -f "$OUT" "$HERE/slopvisor.elf"
fi

readelf -h "$OUT" | grep -E 'Type:|Entry point'
ls -l "$OUT"
echo "sha256 $SHA"
echo "build $BUILD_ID -> $OUT"
