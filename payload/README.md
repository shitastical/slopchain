# Payload

`slopvisor.elf` is a flat elfldr/GoldHEN payload. It runs inside the system
process GoldHEN injects into, opens one TCP port (default 9103), and speaks the
line protocol in `../docs/PROTOCOL.md`. The installer places it in
`/data/payloads/` and adds it to the `[AutoRun]` list, so GoldHEN 2.4b18.10+
starts it on every boot.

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

## Design constraints

The bundled libc is intentionally single-threaded: `pthread_create` returns -1,
and mutex calls are no-ops. The service therefore never starts a background
thread. Pad packets are sent synchronously while a command is executing; a
`PAD RUN` command sends at ~60 Hz for its bounded duration. This is slower than
a free-running thread but cannot deadlock, leak a thread, or leave a stale pad
device sending input after the service stops.

The listener and the process are never torn down by a client. `QUIT` closes the
listener, removes the virtual pad, restores credentials, and parks; it does not
call `exit()` inside GoldHEN's host process. The listener binds only the
configured port (9103 in the release build). If that port is occupied, it logs
the failure and parks instead of silently trying 9100 or 9101.

## Credentials

The payload raises the host process authid to `0x3800000000010003` with caps
`0xff` when the virtual pad is first used, and restores the saved credentials
on pad disconnect or shutdown. Launch, install and logs keep the original
credentials. This is the same authid/caps pair Control4Free/SplashDown use. `kernel-lnc.o` and
`nid-lnc.o` provide the SDK's kernel helpers; `__kernel_init()` is called before
any credential write.
