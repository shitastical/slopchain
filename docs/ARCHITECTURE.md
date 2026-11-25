# Architecture

This document describes how the pieces fit together and why the console side is
shaped the way it is. It is the map; the detailed protocol is in
[PROTOCOL.md](PROTOCOL.md), the reload design is in [RELOAD.md](RELOAD.md), and
the platform findings are in [FIELD-NOTES.md](FIELD-NOTES.md).

Current payload build: **b00044** (`slopvisor-b00044`). The shipped payload is a
flat ELF, not a process. Payload iterations use five-digit build numbers in
`payload/BUILD`; semantic version numbers were retired after the 0.4.0 crash,
and b00040 is the declared baseline for the build-number scheme (b00044 starts
BGFT through the sysmodule manager, binds its exports on the module the loader
already started instead of an unrelocated `dlopen` copy, and finds a libc
mspace arena by testing several shapes before `sceBgftServiceIntInit`).

## 1. System shape

```
MCP client (Claude, opencode, Freebuff, ...)
        |
        | stdio, newline-delimited JSON-RPC 2.0
        v
ps4_slopvisor/mcp.py
        |
        | Console (high-level workflows)
        +--> ServiceClient  TCP 9103  -> payload command loop
        +--> ConsoleFTP     TCP 2121  -> files, uploads, reload evidence
        +--> KlogClient     TCP 3232  -> GoldHEN kernel log
        +--> PayloadLoader  TCP 9090  -> raw ELF send, RELOAD only
        +--> discovery      local /24 scan
```

On the console:

```
GoldHEN / elfldr injects the ELF into an existing VSH process
(e.g. ScePartyDaemon for GoldHEN's Payloader, NPXS21016 for elfldr)
  |
  +-- one slopvisor payload thread
  |     +-- listening socket 0.0.0.0:9103
  |     +-- one accepted connection at a time
  |     +-- virtual pad, install/launch, screenshots, PUT
  |
  +-- host process keeps running when the payload thread is replaced
```

The payload does not own a process. `getpid()` is the host's pid; `PING` reports
the same pid before and after a hot reload (observed: 46). A reload ends only
the payload thread with `SYS_thr_exit` (FreeBSD 9 syscall 431), then GoldHEN's
9090 loader starts the replacement ELF in the same host process. Calling
`exit()` would kill the host and wedge the loader, so the payload never does.

## 2. Components

| Component | File | Responsibility |
|---|---|---|
| Payload | `payload/main.c` | Listener, command dispatch, apps, pad, screenshot, PUT, handoff |
| Runtime | `payload/mini.c` | Freestanding libc over raw PS4 syscalls |
| Entry | `payload/start.S` | Sets `%rsp` inside the image, calls `main` |
| Linker script | `payload/flat.script` | One RWE `PT_LOAD`, vaddr 0, entry 0x1000 |
| Build | `payload/build.sh` | Compiles `main.c`, links prebuilt SDK objects, rejects imports/relocations |
| Service client | `ps4_slopvisor/client.py` | TCP 9103, FTP 2121, klog 3232, 9090 loader |
| Workflows | `ps4_slopvisor/console.py` | Info, apps, files, pad, screenshots, reload |
| Discovery | `ps4_slopvisor/discovery.py` | Finds the console on the local `/24` |
| CLI | `ps4_slopvisor/cli.py` | `doctor`, `info`, `reload`, `pad`, `shot`, ... |
| MCP | `ps4_slopvisor/mcp.py` | JSON-RPC, tool schemas, `slopvisor_sequence` |
| Installer | `tools/install.py` | Payload, canonical AutoRun entry, backup |
| Tests | `tests/` | Protocol, FTP, discovery, reload, MCP contracts |

The Python side uses only the standard library. The MCP server is a child
process that speaks JSON-RPC on stdin/stdout and writes diagnostics to stderr.

## 3. Payload startup

`main()` is deliberately ordered so that a reload can adopt the old listener
before anything can fail on credentials:

1. Guard against a second `main` in the same image (`duplicate-main`).
2. Write boot markers, ignore `SIGPIPE`, set `g_start_ms`.
3. Create `/user/data/slopvisor` and open `service.log` (append, 0666).
4. Log the build, pid, port, and SHA-256 self-test.
5. Try `inherited_listener()`:
   - no `handoff` or `handoff.recovery` -> normal boot;
   - valid marker and descriptor -> write `claim`, adopt it, skip `bind()`,
     skip `listen()`, and skip the credential primitive.
6. Normal boot only: raise authid/caps, then `socket()` + `bind()` + `listen()`.
7. Log `accept waiting` and enter the accept loop. The first `EPERM`/`EACCES`
   accept failure retries once with raised credentials.

Boot markers are written to both `/data/slopvisor-boot.txt` and
`/user/data/slopvisor-boot.txt` because different hosts mount different paths.
Each marker is `stage pid=<pid> errno=<errno>` and truncates the file, so the
last stage is the current state. Useful stages:

`entry`, `main`, `dir`, `service-creds-inherited`, `service-creds-raised`,
`service-creds-failed`, `accept-creds-raised`, `bind`, `bind-inherited`,
`bind-failed`, `listening`, `listener-handoff`, `listener-handoff-rollback`,
`handoff-marker-failed`, `handoff-state-failed`, `reload-exiting`,
`reload-thread-exit-failed`, `listener-inherited`,
`listener-inherited-rollback`, `creds-kept-for-reload`, `stopped`.

## 4. Listener and command loop

- One TCP port, default **9103** in the release build. There is no fallback to
  9100/9101; a stale service fails loudly instead of speaking on the wrong port.
- `bind()` in GoldHEN's host process fails `EPERM` until the authid/caps are
  raised. The normal path raises them once before `bind()`; the inherited path
  relies on the previous generation's raised credentials.
- The accept loop handles one connection at a time, on purpose. Pad injection,
  install, and screenshots share process state; serializing them removes a
  whole class of races. Do not expect concurrent tool calls to overlap.
- Each accepted socket gets a 60-second receive/send timeout and
  `SO_NOSIGPIPE` where available.
- A command is one newline-terminated line (max 1024 bytes). `PUT` is followed
  by exactly the announced bytes. `LOGS` is the only multi-line reply.
- `QUIT` sets `g_quit` and parks; it closes the listener, removes the pad, and
  restores credentials.
- `RELOAD` sets `g_reload` and `g_quit`; the loop removes the pad, atomically
  publishes the marker and state, keeps credentials raised, and calls
  `thr_exit`. A marker/state failure writes `aborted` and keeps serving.
- `COMMIT`, `PROMOTE`, `ABORT`, and `STATE` implement the transaction on the
  replacement. A normal payload-menu start has no token and cannot commit.

## 5. Host-side layering

`Console` is the only object the CLI and MCP tools use for workflows. It owns a
`ServiceClient` and a `ConsoleFTP`, and creates a `KlogClient` per read.

- `ServiceClient.exchange()` opens one TCP connection per command, writes the
  line (and optional raw payload), reads one reply, and closes. `PUT` verifies
  the returned SHA-256 against the local file.
- `ConsoleFTP` is a small `ftplib` wrapper: MLSD with LIST fallback, RETR with
  a byte cap, STOR, MKD-with-parents, rename, delete, rmdir, and text helpers.
  A 550 is treated as "missing" only where that is unambiguous; the installer
  checks the parent listing before treating `payloads.ini` as absent.
- `KlogClient` is a one-shot drain: connect, read until idle or byte cap, close.
  GoldHEN serves one klog reader at a time, so it is never held open.
- `PayloadLoader.send()` connects to 9090 only when a reload is authorized,
  sends the ELF, shuts down the write side, drains at most a short diagnostic,
  and closes. It never sends an empty payload and never probes the port.
- `discovery` scans the local IPv4 `/24`, preferring hosts that answer `PING`
  and also expose FTP (2121) or klog (3232). `PS4_HOST=auto` re-scans every 60
  seconds from the long-lived MCP process.

The MCP layer is intentionally thin: it validates arguments, calls `Console`,
and converts results to MCP content blocks. Every tool catches its own
exception and returns `isError` rather than terminating the server. Nested
`slopvisor_sequence` calls are rejected; a sequence is capped at 50 steps.

## 6. Console paths and state

| Path | Writer | Purpose |
|---|---|---|
| `/user/data/slopvisor/service.log` | payload | Append-only service log |
| `/user/data/slopvisor/reload-state` | payload | Token-tagged transaction evidence |
| `/user/data/slopvisor/handoff` | payload | Normal listener handoff, consumed once |
| `/user/data/slopvisor/handoff.recovery` | payload | Rollback handoff after `ABORT` |
| `/user/data/slopvisor/claim` | replacement | Proof that the replacement adopted the listener |
| `/user/data/slopvisor/last-good` | promoted replacement | Last committed build and SHA-256 |
| `/data/slopvisor-boot.txt` | payload | Boot stage for hosts that mount `/data` |
| `/user/data/slopvisor-boot.txt` | payload | Boot stage for hosts that mount `/user/data` |
| `/data/payloads/slopvisor.elf` | installer, reload | Payload copy |
| `/user/data/payloads/slopvisor.elf` | installer, reload | AutoRun copy |
| `/data/GoldHEN/payloads.ini` | installer | `[AutoRun]` entry |
| `payloads.ini.bak-ps4-slopvisor` | installer | Pre-change backup |
| `/user/av_contents/photo/...` | system | Screenshots fetched over FTP |

The `/data` copy is staged as `.next` and hash-verified only after the candidate
answers and accepts `COMMIT`. After publishing it, the host verifies AutoRun and
only stages that path if it is a distinct old file; `/data` and `/user/data` are
aliases on this console, so staging both would make the second rename lose its
source. AutoRun is still the last path changed, so a reboot never starts an
unverified candidate. The canonical AutoRun entry is exactly `/user/data/payloads/slopvisor.elf = 1`; the installer removes
any other slopvisor entry so two services cannot start on the same boot.

## 7. Reload in one paragraph

The old generation atomically writes a marker naming its live listening
descriptor and leaves the socket open, then exits only its thread. The
replacement writes a claim, validates the descriptor with a raw `getsockname`
syscall, and accepts on it, skipping `bind()` entirely. The host waits for
matching token-tagged `state=exiting`, sends the candidate to GoldHEN's 9090
loader, and requires the candidate to answer and accept `COMMIT`. Only then
does it publish the disk copies, verify them, and send `PROMOTE`. If the candidate
never claims the socket, verified last-good is re-injected; a claimed but hung
candidate is never overwritten. The host never waits for 9103 to close and
never opens a bare 9090 connection. See [RELOAD.md](RELOAD.md) for the full
state machine and failure matrix.

## 8. Design rules

These are load-bearing; changing them can reintroduce a freeze or a wedge.

1. **Never call `exit()` in the host process.** Use `QUIT`/park or `thr_exit`.
2. **Never close the listener on a successful handoff.** The replacement has no
   reliable way to `bind()` again in the same host process.
3. **Never probe 9090 with a bare connection.** GoldHEN's BinLoader treats an
   empty connection as a failed payload. The first contact is the real send.
4. **Never send an ELF to 9090 without matching exit evidence.** Stage and
   verify the candidate locally, require the token-tagged state file, and do
   not touch the final disk copies until the candidate commits.
5. **Never let the payload create threads.** The bundled pthread stubs are not
   real threads; all work stays on the command thread with bounded loops.
6. **Keep commands serialized.** No shared-state race between pad and install.
7. **Bound every wait.** Pad holds, `WAIT`, screenshot polling, and reload
   polling all have deadlines and always release state.
8. **Fail closed on paths.** File mutations are absolute, `/data/acnh` is
   denied, deletes require `confirm: true`, and rmdir is empty-only.
9. **No guessed system calls.** If an export or prototype is unverified, use a
   documented path (SHARE shortcut, VDA) or report `*_UNAVAILABLE`.
10. **Leave boot evidence.** Boot markers and `service.log` are the only way to
    tell a loader failure from a startup failure after a wedge.

## 9. Trust boundary

There is no authentication and no TLS. The service binds `0.0.0.0` and trusts
the LAN. GoldHEN's FTP is likewise unauthenticated by default. Never expose
9103, 2121, 3232, or 9090 to the internet. The MCP server is a local child
process; it does not open a listening port.
