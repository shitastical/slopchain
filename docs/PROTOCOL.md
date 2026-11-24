# Service protocol

One TCP connection carries one newline-terminated command. The reply starts
with `OK` or `ERR`; `LOGS` is the only multi-line reply and ends with a dot.
There is no authentication and no TLS: bind this to a trusted LAN only.

Default port: **9103**. The listener is created once and never falls back to a
second port. If 9103 is occupied, the payload logs the bind failure and parks.

## Framing

- Commands and single-line replies are UTF-8, `\n` terminated, max 1024 bytes.
- `PUT` is followed by exactly the announced number of raw bytes.
- `LOGS` sends `OK <n>`, then `n` lines, then a line containing only `.`.
- Socket timeout on the payload side is 60 seconds per client connection.

## Core

| Command | Reply | Notes |
|---|---|---|
| `PING` | `OK <build> <uptime_ms> <pid>` | Always available |
| `CAPS` | `OK core,pad,shot,install,launch,wait,logs,put[,reload]` | Older payloads return `ERR UNKNOWN_COMMAND`; `reload` appears on 0.2.5+; 0.2.8 is the first build safe to use as a hot-reload source |
| `LOGS [n]` | `OK n` + lines + `.` | `n` is clamped to 1..256; default 100 |
| `PUT <path> <bytes>` | `OK <sha256>` | Followed by raw bytes; rejects short uploads |
| `QUIT` | `OK` | Closes listener, removes pad, restores creds, parks |
| `RELOAD` | `OK RELOAD <token>` | Hands listener to the replacement, removes pad, keeps raised creds, writes exit-state, ends only this thread |

## Applications

| Command | Reply | Notes |
|---|---|---|
| `INSTALL <path>` | `OK <title_id>` | Path is a `.pkg` visible to the payload |
| `UNINSTALL <title>` | `OK` | Calls AppInstUtil initialize first |
| `LAUNCH <title>` | `OK <app_id>` | Resolves the foreground user |
| `LAUNCHT <title> <check> [thread]` | `OK <app_id>` or `OK <rc>` | LNC threaded launch |
| `KILL <title>` | `OK <app_id>` | |
| `KILLID <app_id>` | `OK <app_id>` | Decimal or `0x` |
| `STATUS <title>` | `OK RUNNING <app_id> <uptime_ms>` or `OK STOPPED` | |
| `WAIT <title> <timeout_ms>` | `CRASHED <sig>`, `EXITED <code>`, `HANG <ms>`, `TIMEOUT` | Timeout clamped to 1..600000 ms |

`WAIT` is the only command whose success reply does not start with `OK`. The
host caps each call at 10 seconds and repeats until the caller's deadline.

## Reload

`RELOAD` updates the payload without rebooting. It is not `QUIT`. The old
payload hands its live listening descriptor to the replacement, so the new
payload never calls `bind()` in GoldHEN's host process (where `bind()` returns
`EPERM`). The full engineering record is in [RELOAD.md](RELOAD.md).

### Handoff files

`/user/data/slopvisor/handoff`, written once by the old generation:

```
token=<u64> fd=<int> port=<int>\n
```

`/user/data/slopvisor/reload-state`, written before thread exit:

```
token=<u64> state=<exiting|failed> errno=<int> pid=<int>\n
```

The state file is not a lock. The host ignores any token that does not match
the `RELOAD` reply. A stale file is harmless.

### Old generation

1. Compute a nonzero token and reply `OK RELOAD <token>`.
2. Remove the virtual pad and break the accept loop.
3. Write the handoff marker naming the actual listener fd and port; leave the
   socket open. On a marker-write failure, close the listener instead.
4. Keep the raised authid/caps (do not restore them).
5. Write `state=exiting errno=0` and call `SYS_thr_exit` (FreeBSD 9 syscall
   431) on its own thread. It never calls `exit()` in the host process.
6. If `thr_exit` returns, overwrite the state with `state=failed` and the raw
   errno. The host has already been told to abort.

### Replacement

1. Read the handoff file before touching credentials or sockets.
2. Parse exactly `token`, `fd`, `port`; require `0 <= fd <= 1023` and
   `port == SLOPVISOR_PORT`.
3. Validate the descriptor with raw `getsockname` (syscall 32): `AF_INET`,
   `0.0.0.0`, port 9103. The bundled libc has no `getsockname` wrapper, and a
   direct call would add an unresolvable relocation.
4. Unlink the marker and accept on the inherited descriptor. Skip credential
   raising, `socket()`, `bind()`, and `listen()`.
5. If any check fails, delete the marker and take the normal `bind()` path. A
   manual payload start therefore degrades to a normal boot instead of
   accepting on the same socket twice.

### Host sequence

1. Read the local ELF and extract its build string.
2. `PING`/`CAPS`; no-op if that build is already live; reject a live build with
   no `reload` capability before any FTP write.
3. Without explicit 9090 approval: return read-only preflight. Nothing is
   uploaded.
4. Upload both payload copies, download each, and compare SHA-256.
5. Send `RELOAD`; parse `OK RELOAD <token>`.
6. Poll the state file for that token. Require `state=exiting`; abort on
   `state=failed`, a missing token, or timeout. 9103 stays bound, so port
   closure is not evidence and is not awaited.
7. Wait 0.5 s for asynchronous `thr_exit`, then send the ELF to 9090. This is
   the first and only contact with 9090; a bare connection is treated by
   GoldHEN as a failed payload.
8. Poll 9103 `PING` until the new build answers.

Only a payload whose `CAPS` includes `reload` can be replaced this way. The
first activation of a RELOAD-capable build still needs GoldHEN's payload menu
or a reboot. `RELOAD` keeps credentials raised; a reboot is the only full
credential restore after a hot reload.

### Observed trace (0.2.8)

```
[27646] <- RELOAD
[27646] -> OK RELOAD 1701069902677
[27648] listener handed off fd=24
[2] slopvisor-0.2.9-test starting pid=46 port=9103
[2] listener inherited fd=24 port=9103 token=1701069902677
[3] service: inherited listener; credentials left as-is
[...] -> OK slopvisor-0.2.9-test <uptime_ms> 46
```

## Virtual pad

The pad uses Sony's VDA path: load `libSceMbus.sprx` globally, load
`libScePad.sprx`, `scePadInit`, `scePadSetProcessPrivilege(1)`, then
`scePadVirtualDeviceAddDevice`. The real device handle is recovered from the
`SCE_MBUS_EVENT_DEVICE_ADDED ... [subType:2]` line in `/dev/klog`, because the
API does not return it. AddDevice may return `0x803b0006` and still succeed.

| Command | Reply | Notes |
|---|---|---|
| `PAD CONNECT [user]` | `OK handle=0x... user=N` | Idempotent; `user` 0..15 |
| `PAD DISCONNECT` | `OK` | Idempotent; deletes the device |
| `PAD STATUS` | `OK handle=0x... user=N buttons=0x... connected=0/1` | |
| `PAD SET <mask> <lx> <ly> <rx> <ry> <l2> <r2>` | `OK` | All values 0..255; mask is hex or decimal |
| `PAD TAP <mask> <ms>` | `OK` | 20..10000 ms; sends while held, then releases |
| `PAD RUN <ms>` | `OK` | 20..60000 ms; keeps sending the current state at ~60 Hz |
| `PAD NEUTRAL` | `OK` | Clears buttons, centers sticks, sends one release packet |

Credentials are raised to the VDA authid at payload startup. `QUIT` and
bind/listen failure restore the saved credentials. `RELOAD` keeps them raised
for the replacement ELF, so a reboot is the only full credential restore after
a hot reload.

There is no background thread. `PAD SET` updates state and replies immediately;
call `PAD RUN` to hold it. `PAD TAP` and `PAD RUN` block the service for their
bounded duration while sending at about 60 Hz. `PAD NEUTRAL` sends one packet
immediately, so a held button is actually released without a following `RUN`.

Button mask (standard read-side layout):

`l3 0x2`, `r3 0x4`, `options 0x8`, `up 0x10`, `right 0x20`, `down 0x40`,
`left 0x80`, `l2 0x100`, `r2 0x200`, `l1 0x400`, `r1 0x800`,
`triangle 0x1000`, `circle 0x2000`, `cross 0x4000`, `square 0x8000`,
`ps 0x10000`, `share 0x80000`, `touchpad 0x100000`.

After AddDevice the console may show "Who's using this controller?". The host's
`ps4_pad_connect` taps Cross once to answer it.

## Screenshots

`SHOT` attaches the pad if needed, holds SHARE for 1300 ms, releases, and waits
300 ms before replying `OK SHOT 1300`. The PS4 writes a PNG under
`/user/av_contents/photo/<TITLEID>/`; the host lists that tree over FTP and
fetches the newest new file. `SHOT` deliberately does not call
`sceScreenShotCapture`: its prototype is undocumented and a wrong guess can
crash the host process.

## Errors

Replies are `ERR <NAME> <hex>`; the hex code is the raw system return where one
exists. Common names:

- `BAD_REQUEST`, `BAD_ARGUMENT`, `BAD_TITLE`, `BAD_PATH`, `BAD_APPID`
- `PAD_UNAVAILABLE` — libScePad/libSceMbus or the klog handle was unavailable
- `UNKNOWN_COMMAND`
- `INSTALL_UNAVAILABLE`, `UNINSTALL_UNAVAILABLE`, `LAUNCH_UNAVAILABLE`
- `LAUNCH_FAILED`, `KILL_FAILED`, `INSTALL_FAILED`, `UNINSTALL_FAILED`
- `WAIT_UNAVAILABLE`
- `NO_PACKAGE`, `SHORT_UPLOAD`, `WRITE_FAILED`, `RENAME_FAILED`

If the service has an older build, every command except the core set returns
`ERR UNKNOWN_COMMAND 0x1`.
