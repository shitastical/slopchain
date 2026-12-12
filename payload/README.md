# Payload

`slopvisor.elf` is a flat elfldr/GoldHEN payload. It runs inside the system
process GoldHEN injects into, opens one TCP port (default 9103), and speaks the
line protocol in `../docs/PROTOCOL.md`. The installer places it in
`/data/payloads/` and adds it to the `[AutoRun]` list, so GoldHEN 2.4b18.10+
starts it on every boot.

A live build-numbered payload (b00042+) can replace itself transactionally
through `RELOAD` and GoldHEN's 9090 loader. 0.4.0 and b00041 both crashed inside
BGFT init and cannot reload themselves; b00042 needs one 9090 send or one manual
payload-menu start. 0.2.8 has descriptor handoff but no `COMMIT`/`PROMOTE`, so it
cannot complete a transaction. Do not use 0.2.5 or 0.2.7-test as a reload source.

b00042 installs packages through BGFT storage registration
(`sceBgftServiceIntDownloadRegisterTaskByStorageEx`) rather than the direct
`sceAppInstUtilAppInstallPkg` path. The direct path returns success for a large
package but leaves only `app.pkg`, with no `app.xml`/`app.json`/`app.pbm`; the
next launch then fails `0x8002000c` before any game code runs. `INSTALL` now
requires `app.xml` before it reports success. It keeps a direct fallback only
for a firmware that does not export storage registration, and that fallback
reports `INSTALL_INCOMPLETE` instead of a false success.

BGFT must be a **started** module, not just a mapped one. b00042 loads it through
`sceSysmoduleLoadModuleInternal(0x8000002A)`, which maps and starts it in one
call; `sceKernelLoadStartModule` returns `EINVAL` here and is only a fallback.
The payload records whether the start actually happened and refuses to resolve
or call any export otherwise. `INSTALL` initializes BGFT before uninstalling the
title, so a failed init cannot leave ACNH removed, and `BGFT` proves readiness
without touching a title.

## Build numbers

Payload builds are `slopvisor-b000NN`. `BUILD` holds the last successful number;
`build.sh` increments it only after a clean link, writes `slopvisor-b000NN.elf`,
and appends number/UTC/SHA-256 to `BUILDS.tsv`. `b00040` is the declared baseline;
every build from there is a real increment, and the earlier version-labeled
payloads are historical and are not counted.

## What is in here

- `main.c`: the service, virtual-pad and screenshot code.
- `grant.c`, `grant.h`, `tweetnacl.c`, `tweetnacl.h`: Ed25519 grant verifier
  for the shared build only.
- `start.S`: entry trampoline and the in-image stack; `build.sh` assembles it.
- `build.sh`: links the editable source with the bundled objects.
- `prebuilt/`: SDK/runtime objects: `mini-lnc.o`, `sha256-lnc.o`, `dlfcn.o`,
  plus `kernel-lnc.o` (full build only) and `nid-lnc.o` for the authid path.
- `slopvisor.elf`: copy of the newest `slopvisor-b000NN.elf`, installed by
  `tools/install.py`.

The prebuilt objects are built from
[ps4-payload-sdk](https://github.com/ps4-payload-dev/sdk) (GPL-3.0-or-later).
`main.c` is the slopvisor service source. Rebuilding is only needed if you edit
`main.c`; normal installation uses the prebuilt ELF.

## Build

```bash
export PS4_PAYLOAD_SDK=/path/to/ps4-payload-sdk
SLOPVISOR_PORT=9103 ./build.sh
```

For the shareable build, set the public key printed by
`python3 -m cloud.admin init`:

```bash
SLOPVISOR_PROFILE=shared \
SLOPVISOR_GRANT_PUBKEY=<64 hex characters> \
OUT=/tmp/slopvisor-shared.elf ./build.sh
```

The shared build refuses to run without `SLOPVISOR_GRANT_PUBKEY`, refuses to
overwrite `payload/slopvisor.elf`, and adds the Ed25519 verifier from
`grant.c` and `tweetnacl.c`. It recompiles the SDK's `crt/kernel.c` with
function sections, data sections, and hidden visibility for the credential
raise, then drops the unused helpers with `--gc-sections`. The build fails if
`kernel-lnc.o` is used for the shared profile or an unused credential helper
survives. See `../docs/SECURITY_AUDIT.md`.

`clang-18`, `ld.lld` and `readelf` are required. The payload SDK is looked up
in `${XDG_CACHE_HOME:-~/.cache}/slopvisor/ps4-payload-sdk` and cloned there on
first use; set `PS4_PAYLOAD_SDK` to point at an existing checkout. Both the
upstream `include/ps4` + `include/freebsd-9.3` layout and a built
`target/include` sysroot work. The build fails if the result has any undefined symbol or relocation,
because the loader cannot resolve them.

Verify the image before uploading:

```bash
readelf -hW payload/slopvisor.elf       # entry 0x1000
readelf -lW payload/slopvisor.elf       # one LOAD at vaddr 0, flags RWE
readelf -rW payload/slopvisor.elf       # no relocations
readelf -sW payload/slopvisor.elf | grep UND   # must be empty
```

`sha256.h` must be copied next to `main.c` for an out-of-tree test build. If it
is not, the compiler picks up the SDK's different `sha256.h` and the build
fails.

## Design constraints

The bundled libc is intentionally single-threaded: `pthread_create` returns -1,
and mutex calls are no-ops. The service therefore never starts a background
thread. Never resolve `libkernel_web`'s `scePthreadCreate`/`scePthreadJoin` and
call them from this payload: 0.3.0 did that for `LAUNCHT` and the GoldHEN host
died at `rip=0`. `LAUNCHT` now always calls LNC on the command thread; the
legacy `thread` token is accepted and ignored. Pad packets are sent
synchronously while a command is executing; a
`PAD RUN` command sends at ~60 Hz for its bounded duration. This is slower than
a free-running thread but cannot deadlock, leak a thread, or leave a stale pad
device sending input after the service stops.

`QUIT` closes the listener, removes the virtual pad, restores credentials, and
parks. `RELOAD` removes the pad, atomically writes
`/user/data/slopvisor/handoff` with the token, descriptor, port and mode, leaves
that socket open, and ends only the payload's own thread with `thr_exit`
(syscall 431). If the marker or state cannot be written, it writes
`state=aborted`, clears the reload flags, and keeps serving instead of exiting
into a replacement that would fail `bind()`.

The replacement started by GoldHEN's 9090 loader writes a `claim`, validates the
recorded descriptor with `getsockname` (an IPv4 listener on port 9103), and
accepts on it instead of calling `bind()`; `bind()` is what fails `EPERM` in
GoldHEN's host process. It deletes both markers only after the claim is durable,
so a payload started by hand cannot accept on the same socket twice.

`COMMIT` writes token-tagged `state=committed` and authorizes disk staging.
`PROMOTE` writes `last-good`, writes `state=promoted`, and clears the claim.
`ABORT` creates `handoff.recovery` with a new token and a `mode=rollback`
handoff. The host does not change either final disk copy until the candidate
answers and commits.

`RELOAD` deliberately keeps the raised authid/caps for the replacement, because
the replacement cannot reliably re-run the kernel credential primitive in the
same host process; a reboot is the only full credential restore after a hot
reload. The payload never calls `exit()` inside GoldHEN's host process. Before
exiting it writes token-tagged state to `/user/data/slopvisor/reload-state`; the
host requires that file, not port closure, before it contacts 9090. The listener
binds only the configured port (9103 in the release build). If that port is
occupied, it logs the failure and parks instead of silently trying 9100 or 9101.

## Listener handoff

A reload cannot `bind()` 9103 again in GoldHEN's host process: a later injected
thread gets `EPERM` even when the old generation kept the authid/caps raised.
The old payload therefore passes the already-open descriptor to the
replacement.

Old generation, after `RELOAD`:

1. Reply `OK RELOAD <token>`; stop accepting; remove the pad.
2. Atomically write `/user/data/slopvisor/handoff`:
   `token=<u64> fd=<int> port=<int> mode=normal`.
3. Write `state=ready`, then `state=exiting`. If either write fails, unlink the
   marker, write `state=aborted`, clear the flags, and keep serving.
4. Leave the descriptor open; keep credentials raised; `thr_exit` (431).
5. If `thr_exit` returns, write `state=failed` and park.

Replacement:

1. Read `handoff`, then `handoff.recovery`; require `fd` 0..1023, the compiled
   port, and a known mode.
2. Validate with raw `getsockname` (32): `AF_INET`, `0.0.0.0`, port 9103.
3. Write `claim`, unlink both markers, and accept on the descriptor.
4. Skip credentials, `socket()`, `bind()`, and `listen()`. On the first
   `EPERM`/`EACCES` accept failure, raise credentials once and retry.
5. On any validation failure, delete that marker and use the normal bind path.

The marker is authorization, not a suggestion: it names the real descriptor, is
consumed once, and is validated before use. A manual payload start cannot accept
on the same socket twice. The replacement does not call `dup2` or `fcntl`;
those direct calls would add PLT relocations the loader cannot resolve. Full
design and failure matrix: `../docs/RELOAD.md`.

## Credentials

The payload raises the host process authid to `0x3800000000010003` with caps
`0xff` at startup, before accepting connections. `QUIT` and bind/listen failure
restore the saved credentials; `RELOAD` keeps them raised for the replacement
ELF, so a reboot is the only full restore after a hot reload. A replacement
that adopts an inherited listener skips the credential primitive entirely but
retries once if `accept()` returns `EPERM`/`EACCES`. This is the same
authid/caps pair Control4Free/SplashDown use. The full build links
`kernel-lnc.o`; the shared build rebuilds the same SDK source with function
sections and hidden visibility so unused helpers are dropped. `nid-lnc.o`
provides the authid resolver. `__kernel_init()` is called before any credential
write.
