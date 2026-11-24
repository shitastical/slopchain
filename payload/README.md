# Payload

`slopvisor.elf` is a flat elfldr/GoldHEN payload. It runs inside the system
process GoldHEN injects into, opens one TCP port (default 9103), and speaks the
line protocol in `../docs/PROTOCOL.md`. The installer places it in
`/data/payloads/` and adds it to the `[AutoRun]` list, so GoldHEN 2.4b18.10+
starts it on every boot. A live 0.2.8+ build can replace itself through
`RELOAD` and GoldHEN's 9090 loader; the first activation still needs one manual
payload-menu start or reboot. 0.2.5 has `RELOAD` but must not be used as the
source of a hot reload because it restores credentials before the replacement
starts.

## What is in here

- `main.c` — the service, virtual-pad and screenshot code.
- `build.sh` — links the editable source with the bundled objects.
- `prebuilt/` — SDK/runtime objects: `start-lnc.o`, `mini-lnc.o`,
  `sha256-lnc.o`, `dlfcn.o`, plus `kernel-lnc.o` and `nid-lnc.o` for the
  credential/authid path.
- `slopvisor.elf` — the prebuilt payload installed by `tools/install.py`.

The prebuilt objects are built from
[ps4-payload-sdk](https://github.com/ps4-payload-dev/sdk) (GPL-3.0-or-later).
`main.c` is the slopvisor service source. Rebuilding is only needed if you edit
`main.c`; normal installation uses the prebuilt ELF.

## Build

```bash
export PS4_PAYLOAD_SDK=/path/to/ps4-payload-sdk
SLOPVISOR_PORT=9103 ./build.sh
```

`clang-18`, `ld.lld`, `readelf` and a payload SDK with `target/include/ps4` are
required. The build fails if the result has any undefined symbol or relocation,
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
fails. A disposable test build:

```bash
cd payload
rm -rf /tmp/slopvisor-test
mkdir -p /tmp/slopvisor-test
cp main.c build.sh flat.script sha256.h /tmp/slopvisor-test/
ln -s "$PWD/prebuilt" /tmp/slopvisor-test/prebuilt
sed -i 's/slopvisor-0\.2\.8/slopvisor-0.2.9-test/' /tmp/slopvisor-test/main.c
cd /tmp/slopvisor-test && OUT=/tmp/slopvisor-test/slopvisor-test.elf ./build.sh
```

## Design constraints

The bundled libc is intentionally single-threaded: `pthread_create` returns -1,
and mutex calls are no-ops. The service therefore never starts a background
thread. Pad packets are sent synchronously while a command is executing; a
`PAD RUN` command sends at ~60 Hz for its bounded duration. This is slower than
a free-running thread but cannot deadlock, leak a thread, or leave a stale pad
device sending input after the service stops.

`QUIT` closes the listener, removes the virtual pad, restores credentials, and
parks. `RELOAD` removes the pad, writes `/user/data/slopvisor/handoff` with the
token, descriptor and port of its live listening socket, leaves that socket
open, and ends only the payload's own thread with `thr_exit` (syscall 431).
The replacement started by GoldHEN's 9090 loader validates the recorded
descriptor with `getsockname` (an IPv4 listener on port 9103) and accepts on it
instead of calling `bind()`; `bind()` is what fails `EPERM` in GoldHEN's host
process.
The replacement deletes the handoff file, so a payload started by hand into a
still-running service cannot accept on the same socket twice. `RELOAD` also
deliberately keeps the raised authid/caps for the replacement, because the
replacement cannot reliably re-run the kernel credential primitive in the same
host process; a reboot is the only full credential restore after a hot reload.
It never calls `exit()` inside GoldHEN's host process. Before exiting it writes
token-tagged state to `/user/data/slopvisor/reload-state`; the host requires
that file, not port closure, before it contacts 9090. The listener binds only
the configured port (9103 in the release build). If that port is occupied, it
logs the failure and parks instead of silently trying 9100 or 9101.

## Listener handoff (0.2.8)

A reload cannot `bind()` 9103 again in GoldHEN's host process: a later injected
thread gets `EPERM` even when the old generation kept the authid/caps raised.
The old payload therefore passes the already-open descriptor to the
replacement.

Old generation, after `RELOAD`:

1. Reply `OK RELOAD <token>`; stop accepting; remove the pad.
2. Write `/user/data/slopvisor/handoff`:
   `token=<u64> fd=<int> port=<int>\n`.
3. Leave the descriptor open. If the marker cannot be written, close it.
4. Keep credentials raised; write `state=exiting`; `thr_exit` (431).
5. If `thr_exit` returns, write `state=failed` and do not kill the host.

Replacement:

1. Read and parse the marker; require `fd` 0..1023 and the compiled port.
2. Validate with raw `getsockname` (32): `AF_INET`, `0.0.0.0`, port 9103.
3. Unlink the marker and accept on the descriptor.
4. Skip credentials, `socket()`, `bind()`, and `listen()`.
5. On any failure, delete the marker and use the normal bind path.

The marker is authorization, not a suggestion: it names the real descriptor,
is consumed once, and is validated before use. A manual payload start cannot
accept on the same socket twice. The replacement does not call `dup2` or
`fcntl`; those direct calls would add PLT relocations the loader cannot
resolve. Full design and failure matrix: `../docs/RELOAD.md`.

## Credentials

The payload raises the host process authid to `0x3800000000010003` with caps
`0xff` at startup, before accepting connections. `QUIT` and bind/listen failure
restore the saved credentials; `RELOAD` keeps them raised for the replacement
ELF, so a reboot is the only full restore after a hot reload. A replacement
that adopts an inherited listener skips the credential primitive entirely. This
is the same
authid/caps pair Control4Free/SplashDown use. `kernel-lnc.o` and `nid-lnc.o`
provide the SDK's kernel helpers; `__kernel_init()` is called before any
credential write.
