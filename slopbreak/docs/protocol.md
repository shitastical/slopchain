# Protocol notes

Everything here was observed on a 13.52 console, or read out of
`pyps4-2ndscreen` 1.3.1 where noted. "Observed" means it is in the transcript in
[../PROOF.md](../PROOF.md) or was captured while developing.

Two protocols are involved: Sony's Device Discovery Protocol (DDP), and the
second-screen remote-control channel that DDP advertises. Neither is
authenticated at the packet level; the control channel is authenticated by a
credential at login.

## DDP — UDP 987

Discovery is a plain-text search to port 987. The console answers to the source
port with its own details.

Request (the exact bytes this project sends):

```
SRCH * HTTP/1.1
device-discovery-protocol-version:00030010
client-type:vr
host-id:aa:bb:cc:dd:ee:ff
host-type:ps4
host-name:probe
host-request-port:1987

```

Response:

```
HTTP/1.1 200 Ok
host-id:78C8814D1207
host-type:PS4
host-name:PIRATE-STATION-4
host-request-port:997
device-discovery-protocol-version:00020020
system-version:13520001
```

| Header | Use here |
|---|---|
| `host-id` | stable console identity; useful if several answer |
| `host-name` | matched against `console.host_name` |
| `host-request-port` | TCP port to open next (997 on this console) |
| `system-version` | `13520001` = 13.52; logged by `--probe` |
| `status` / `running-app-titleid` | present on `SRCH` replies after a `STATUS` query |

`Ps4Legacy.get_status()` sends a search and parses `status_code`,
`running-app-titleid` and `running-app-name`. Status codes seen:

| Code | Meaning |
|---|---|
| `200` | console on, at the home screen or user screen |
| `620` | standby / rest mode (detected by `is_standby()`) |

**DDP cannot see system apps.** After the browser opens,
`running-app-titleid` stays `None`. There is no way to confirm "the browser is
open" over DDP; that is why `verify_live.py` asks you to look at the TV for
stage 4. Confirmation that the browser actually loaded comes from the payload
opening a port, not from DDP.

## Second-screen control — TCP 997

### Handshake

| Step | Bytes | Notes |
|---|---|---|
| client hello | 28 | `1c000000` len, `7063636f` = `pcco`, `00000200` version, 16 zero bytes |
| console ack | 36 | carries a random seed |
| client handshake | 280 | seed echoed with the client key material |
| client login | 384 | encrypted; layout below |
| console login reply | 16 | `10000000 07000000 00000000 00000000` = accepted |

The login reply is a 16-byte frame: `u32 length = 0x10`, `u32 status = 7`. Any
other status means refused — a wrong credential, a console in rest mode, or a
credential for a different account.

### Login packet

From `pyps4_2ndscreen.connection._get_login_request`, confirmed against the
observed 384-byte frame:

| Offset | Size | Field |
|---|---|---|
| 0 | 4 | length, `0x180` (384) |
| 4 | 4 | type, `0x1e` |
| 8 | 4 | pass code, zero |
| 12 | 4 | magic, `0x00000201` |
| 16 | 64 | account id — the credential, as **ASCII hex**, not raw bytes |
| 80 | 256 | app label / device name, NUL padded (`ps4-autojb`) |
| 336 | 16 | OS version string (`4.4`) |
| 352 | 16 | model (`Victus`) |
| 368 | 16 | PIN, NUL padded, empty after pairing |

The credential is 64 characters of hex in a fixed-width field. It is the only
secret in the protocol, and it is sent on every login. A registered console
accepts an empty PIN from any device name; the PIN is only read while the
console is in Add Device mode, and it is what creates that registration.

> This packet is logged verbatim by the library at `DEBUG` (`TX: 384 b'...'`).
> Do not share verbose logs. See [security.md](security.md).

### Key presses

Every button is a 48-byte frame:

```
10 00 00 00   length = 16
1c 00 00 00   type   = 0x1c
00 04 00 00   remote-control operation
00 00 00 00
10 00 00 00
1c 00 00 00
<key  u32 LE> key code, offset 24
00 00 00 00
10 00 00 00
1c 00 00 00
<hold u32 LE> hold time in ms, offset 40 (0x100 in our frames)
00 00 00 00
```

Key codes (from `pyps4_2ndscreen.ps4.BUTTONS`):

| Name | Code | Used for |
|---|---|---|
| `up` | 1 | not used |
| `down` | 2 | not used |
| `right` | 4 | one-step tile walk |
| `left` | 8 | not used; no left movement |
| `enter` | 16 | X — select user, open tile, start chain |
| `back` | 32 | legacy fallback only |
| `option` | 64 | not used |
| `ps` | 128 | raw Welcome-screen escape, final browser exit |
| `ps_hold` | 128 + 2000 ms | not used |

The console accepts frames far faster than a human can press. The one Right
press uses a 550 ms settle because it must not be dropped; a dropped press puts
X on the wrong tile. There is no Left clamp any more: the normal and fallback
paths are both one Right.

## Why start-title cannot open the browser

The protocol has a boot request (`0x1c` family, type `0x0a`) that takes a title
id. `start_title("NPXS20102")` is answered with status `0x25` and nothing
happens. `0x25` is what the console returns for system titles it will not launch
on behalf of a remote client — the same answer for Settings and the browser.

Two consequences:

1. There is no one-packet way to open the browser from the LAN.
2. Driving the XMB is not a workaround for a bug; it is the only available path.

If you are on a firmware where start-title *does* accept system titles, a
one-line change would make this much faster — but that is not 13.52.

## Session lifetime

- The TCP session survives idle periods and many presses.
- A console reboot invalidates it silently: the socket still looks connected,
  writes succeed, nothing happens.
- Hence `reconnect()` at the start of every run, and `auto_close=False` within
  a run.

## Payload detection

There is no protocol event for "GoldHEN loaded". The orchestrator infers it from
a TCP connect to a port the payload opens:

| Port | Opened by | Default |
|---|---|---|
| 9090 | GoldHEN BinLoader | never probed; one ELF send only |
| 2121 | GoldHEN FTP | enabled in `jail_ports` |

Either is sufficient. If you run a different payload, point `jail_ports` at a
port it listens on. A connect that succeeds but immediately closes is still
counted — presence, not behaviour.
