# Service protocol

One TCP connection carries one newline-terminated command. The reply starts
with `OK` or `ERR`; `LOGS` is the only line-oriented reply that ends with a
dot, and `SHOTGET` is the only binary reply.
The full owner build has no authentication and no TLS, so bind it to a trusted
LAN only. The shared build requires a fresh Ed25519 grant for every command
except `GRANT`; it still has no TLS, so do not expose it to the internet.

Default port: **9103**. The listener is created once and never falls back to a
second port. If 9103 is occupied, the payload logs the bind failure and parks.

## Framing

- Commands and single-line replies are UTF-8, `\n` terminated, max 1024 bytes.
- `PUT` is followed by exactly the announced number of raw bytes.
- `LOGS` sends `OK <n>`, then `n` lines, then a line containing only `.`.
- `SHOTGET` sends one `OK` line, then exactly the announced image bytes, up to
  8 MiB.
- Socket timeout on the payload side is 60 seconds per client connection.

## Core

| Command | Reply | Notes |
|---|---|---|
| `PING` | `OK <build> <uptime_ms> <pid>` | Build is `slopvisor-b000NN` in the owner build; a shared build replies only `OK` |
| `CAPS` | `OK core,pad,shot,install,launch,wait,logs,put[,bgft],reload[,state,commit,promote,abort]` | Older payloads return `ERR UNKNOWN_COMMAND`; a shared build replies only `OK profile=shared` |
| `GRANT <expires> <session> <sig>` | `OK` | Shared build only. Verifies the signature before storing a grant; rejects an exact repeat with `ERR CLOUD_GRANT_REPLAY` |
| `LOGS [n]` | `OK n` + lines + `.` | `n` is clamped to 1..256; default 100 |
| `PUT <path> <bytes>` | `OK <sha256>` | Followed by raw bytes; rejects short uploads |
| `QUIT` | `OK` | Closes listener, removes pad, restores creds, parks |
| `RELOAD` | `OK RELOAD <token>` | Hands listener to the replacement, removes pad, keeps raised creds, writes exit-state, ends only this thread |

## Applications

| Command | Reply | Notes |
|---|---|---|
| `BGFT` | `OK bgft ready started=1 init=0x00000000 register=1` or `ERR BGFT_UNAVAILABLE started=0 init=0x00000000 register=0` | b00042+. Loads, starts and initializes the install service without registering a task or touching a title |
| `INSTALL <path>` | `OK <title_id>` | Current b00042 starts BGFT through the sysmodule manager, initializes it before uninstalling, registers a storage task, and returns success only when `app.xml` exists. Direct fallback returns `INSTALL_INCOMPLETE` if metadata is missing |
| `UNINSTALL <title>` | `OK` | Calls AppInstUtil initialize first |
| `LAUNCH <title>` | `OK <app_id>` | Resolves the foreground user |
| `LAUNCHT <title> <check> [thread]` | `OK LAUNCHT <rc>` | Direct LNC on the command thread; legacy `thread` token is accepted and ignored |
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

### Handoff and transaction files

All files are written to a temporary name and atomically renamed.

| Path | Format |
|---|---|
| `/user/data/slopvisor/handoff` | `token=<u64> fd=<int> port=<int> mode=<normal\|rollback>` |
| `/user/data/slopvisor/handoff.recovery` | same, written after `ABORT` |
| `/user/data/slopvisor/claim` | `token=<u64> pid=<int> build=<build> mode=<mode>` |
| `/user/data/slopvisor/reload-state` | `token=<u64> state=<state> errno=<int> pid=<int> fd=<int> port=<int> mode=<mode> build=<build> commit=<sha\|->` |
| `/user/data/slopvisor/last-good` | `build=<build> sha256=<sha> token=<u64> pid=<int> uptime_ms=<u64>` |

States are `ready`, `exiting`, `failed`, `aborted`, `committed`, and
`promoted`. The state file is not a lock. The host ignores any token that does
not match the reload it started. A stale file is harmless.

### Old generation

1. Compute a nonzero token and reply `OK RELOAD <token>`.
2. Remove the virtual pad and break the accept loop.
3. Atomically write the handoff marker naming the actual listener fd, port, and
   mode; leave the socket open.
4. Atomically write `state=ready`, then `state=exiting errno=0`.
5. If any marker/state write fails, unlink the marker, write `state=aborted`,
   clear the reload flags, and continue serving. The listener is not closed.
6. Keep the raised authid/caps (do not restore them), close the log, and call
   `SYS_thr_exit` (FreeBSD 9 syscall 431) on its own thread. It never calls
   `exit()` in the host process.
7. If `thr_exit` returns, write `state=failed` and park. The host has already
   been told not to proceed.

### Replacement

1. Try `handoff`, then `handoff.recovery`, before touching credentials or
   sockets.
2. Parse `token`, `fd`, `port`, and optional `mode`; require `0 <= fd <= 1023`,
   `port == 9103`, and a known mode. Legacy three-field markers are accepted.
3. Validate the descriptor with raw `getsockname` (syscall 32): `AF_INET`,
   `0.0.0.0`, port 9103. The bundled libc has no `getsockname` wrapper, and a
   direct call would add an unresolvable relocation.
4. Write the `claim` before unlinking the marker. If the claim cannot be
   written, leave the marker and take the normal bind path.
5. Unlink both markers and accept on the inherited descriptor. Skip credential
   raising, `socket()`, `bind()`, and `listen()`. On the first `EPERM`/`EACCES`
   accept failure, raise credentials once and retry.
6. If any validation fails, delete that marker and try the normal `bind()` path.
   A manual payload start therefore degrades to a normal boot instead of
   accepting on the same socket twice.

### Host sequence

1. Read the local ELF and extract its build string.
2. `PING`/`CAPS`; no-op if that build is already live; reject a live build with
   no `reload` capability before any FTP write.
3. Verify a last-good copy whose embedded build matches the live build.
4. Without explicit 9090 approval: return read-only preflight. Nothing is
   uploaded and 9090 is untouched.
5. Send `RELOAD`; parse `OK RELOAD <token>`. Require token-tagged
   `state=exiting`; stop on `aborted`, `failed`, missing token, or timeout.
6. Wait 0.5 s for asynchronous `thr_exit`, then send the candidate ELF to 9090.
   This is an actual send, never a probe.
7. Poll 9103 until the candidate build answers. If it never claims, send the
   verified last-good. If it claims but hangs, do not inject and report manual
   recovery.
8. Require the `commit` capability; send `COMMIT <token> <sha256>`.
9. Stage and publish `/data`, verify AutoRun, and only stage AutoRun if it is
   distinct and old; verify both final paths. `/data` and `/user/data` are
   aliases, so a second rename of the same `.next` source would fail.
10. Send `PROMOTE <token> <sha256>`; this writes `last-good` and clears the
    claim.

Only a payload whose `CAPS` includes `reload` can be replaced this way. The
first activation of 0.3.0 still needs GoldHEN's payload menu or a reboot;
0.2.8 cannot complete the 0.3.0 transaction. `RELOAD` keeps credentials raised;
a reboot is the only full credential restore after a hot reload.

### Observed trace (0.2.8 handoff; 0.3.0 not yet live-tested)

```
[27646] <- RELOAD
[27646] -> OK RELOAD 1701069902677
[27648] listener handed off fd=24
[2] slopvisor-0.2.9-test starting pid=46 port=9103
[2] listener inherited fd=24 port=9103 token=1701069902677
[3] service: inherited listener; credentials left as-is
[...] -> OK slopvisor-0.2.9-test <uptime_ms> 46
```

### Transaction control

| Command | Reply | Notes |
|---|---|---|
| `STATE` | `OK STATE build=<build> pid=<pid> role=<role> token=<t> committed=<0\|1> promoted=<0\|1> commit=<sha\|->` | Read-only |
| `COMMIT <token> <sha256>` | `OK COMMIT <build> <sha256>` | Candidate only; writes `state=committed` |
| `PROMOTE <token> <sha256>` | `OK PROMOTE <build> <sha256>` | Requires matching commit; writes `last-good` and clears claim |
| `ABORT <token>` | `OK ABORT <new-token>` | Only before promotion; writes a rollback handoff |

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

`LAUNCHT` never creates a thread. It calls LNC directly on the command thread;
the legacy `thread` token is parsed for wire compatibility and ignored. The
payload links a single-threaded libc, and resolving `libkernel_web`'s real
`scePthreadCreate` crashed the GoldHEN host at `rip=0` in 0.3.0.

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
`slopvisor_controller_connect` taps Cross once to answer it.

## Screenshots

`SHOT` attaches the pad if needed, holds SHARE (`0x1`) for 150 ms, releases,
and waits 300 ms before replying `OK SHOT 150`. A short press is the system
screenshot gesture; the old 1300 ms hold was a video clip, and the old
`0x80000` bit was R1 rather than SHARE. The PS4 writes a JPEG under
`/user/av_contents/photo/NPXS20001/<TITLEID>/<bucket>/`, so the host scans to
depth 4 and fetches the newest new file. It deliberately does not call
`sceScreenShotCapture`: the prototype is undocumented and a wrong guess can
take down the host process. The MCP screenshot tool taps the pad directly
(`PAD TAP`) so it also works on payloads that still carry the old `SHOT`.

A cloud session never uses FTP for screenshots. It uses two shared commands:

| Command | Reply | Notes |
|---|---|---|
| `SHOTINFO [title]` | `OK SHOT <size> <mtime> <path>` | Newest PNG/JPEG under `/user/av_contents/photo`; optional 9-character title filter; `ERR SHOT_EMPTY` when none |
| `SHOTGET <path>` | `OK SHOT <size> <mime>` then exactly `<size>` bytes | Only a regular non-symlink file below the photo root; 8 MiB cap; `image/png` or `image/jpeg` |

`SHOTGET` walks every path component with `O_NOFOLLOW` and rejects `..`, so it
is not a general file reader. It is still grant-gated in the shared build.

## Errors

Replies are `ERR <NAME>` or `ERR <NAME> <hex>`; the hex code is the raw system
return where one exists. Common names:

- `BAD_REQUEST`, `BAD_ARGUMENT`, `BAD_TITLE`, `BAD_PATH`, `BAD_APPID`
- `PAD_UNAVAILABLE`: libScePad/libSceMbus or the klog handle was unavailable
- `UNKNOWN_COMMAND`
- `INSTALL_UNAVAILABLE`, `UNINSTALL_UNAVAILABLE`, `LAUNCH_UNAVAILABLE`
- `LAUNCH_FAILED`, `KILL_FAILED`, `INSTALL_FAILED`, `UNINSTALL_FAILED`
- `WAIT_UNAVAILABLE`
- `NO_PACKAGE`, `SHORT_UPLOAD`, `WRITE_FAILED`, `RENAME_FAILED`
- `CLOUD_GRANT_REQUIRED`, `CLOUD_GRANT_INVALID`, `CLOUD_GRANT_REPLAY`,
  `CLOUD_GRANT_WRITE`
- `SHOT_EMPTY`, `SHOT_PATH`, `SHOT_OPEN`, `SHOT_SIZE`

If the service has an older build, every command except the core set returns
`ERR UNKNOWN_COMMAND 0x1`.
