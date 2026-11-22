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
| `CAPS` | `OK core,pad,shot,install,launch,wait,logs,put` | Older payloads return `ERR UNKNOWN_COMMAND` |
| `LOGS [n]` | `OK n` + lines + `.` | `n` is clamped to 1..256; default 100 |
| `PUT <path> <bytes>` | `OK <sha256>` | Followed by raw bytes; rejects short uploads |
| `QUIT` | `OK` | Closes listener, removes pad, restores creds, parks |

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

Credentials are raised for the VDA authid on first `PAD CONNECT`/`PAD SET`/
`PAD TAP`/`PAD RUN`, and restored on `PAD DISCONNECT` or `QUIT`. PING, install,
launch and logs keep the host's original credentials.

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
