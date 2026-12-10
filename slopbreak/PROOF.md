# Proof

> **Current result (2026-12-02):** a complete automatic boot reached GoldHEN in
> **31 s** with the one-Right path, login-refusal raw-PS fallback, and stale
> virtual-pad cleanup. That measurement used a 0 s notification hold. The default
> now waits for the page's `/notify-report` (up to 8 s) so `slopbreak loaded`
> can land after GoldHEN's toast, so a run with the hold depends on page timing. The sub-30 target needs
> more work. The authoritative timing breakdown and limits are in
> [../TECHNICAL.md](../TECHNICAL.md). The older sections below are preserved
> raw evidence from the original `autojb.py` runs; they are historical, not the
> current boot path.

This document records what was actually observed on hardware, with raw output
and timestamps, and states plainly what it does and does not establish.

**Claim under test:** with the console powered off, a host on the same LAN can
bring it to a running GoldHEN without any controller, phone or human input after
the power button.

**Current result:** the latest 2026-12-02 run reached GoldHEN FTP in **31 s**
from the console answering DDP. The original proof was two full cold boots on
2026-12-01 at 61 s and 58 s; those runs established the protocol path and are
kept below as the historical baseline.

```text
04:27:23 console 192.168.0.2: 200 / None
04:27:24 selecting the user at the login screen
04:27:29 home screen: right x1, X
04:27:53 jailbreak is up (port 2121 open) in 31s
04:27:53 leaving the browser (PS)
04:27:53 key ps
```

The page came from AppCache, so this run has no host-GET line. That run used a
0 s notification hold, so the final PS was sent the instant GoldHEN answered.
The default now waits for the page's `/notify-report` (up to 8 s); set
`post_jail_notify_seconds = 0` to restore the timing above. The virtual
DualShock left by an earlier capture is removed after PS, so the cleanup cannot
delay the browser close and the console does not stay on the
controller-assignment prompt.

---

## 1. Environment

| | |
|---|---|
| Console | `PIRATE-STATION-4`, `host-id 78C8814D1207` |
| Firmware | `system-version: 13520001` (13.52) |
| Console IP | `192.168.0.2` |
| Host | Linux 6.17.0-41-generic x86_64, Python 3.12.3 |
| Host IP | `192.168.0.7` |
| Host page | `http://192.168.0.7:8000/` |
| Orchestrator | `autojb.py` watch mode, `poll_seconds = 10` |
| GoldHEN detection | TCP `2121` (FTP) or `9090` (BinLoader) |

Firmware is read from the console itself, unauthenticated, with a single UDP
datagram (section 2). It is not taken from a settings screen or a label.

## 2. The console answers DDP

Literal request and response, no library:

```bash
python3 - <<'PY'
import socket
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM); s.settimeout(2)
s.sendto(b'SRCH * HTTP/1.1\n'
         b'device-discovery-protocol-version:00030010\n'
         b'client-type:vr\n'
         b'host-id:aa:bb:cc:dd:ee:ff\n'
         b'host-type:ps4\n'
         b'host-name:probe\n'
         b'host-request-port:1987\n\n', ('192.168.0.2', 987))
print(s.recvfrom(4096)[0].decode())
PY
```

```
HTTP/1.1 200 Ok
host-id:78C8814D1207
host-type:PS4
host-name:PIRATE-STATION-4
host-request-port:997
device-discovery-protocol-version:00020020
system-version:13520001
```

`host-request-port: 997` is where the authenticated control channel lives.
`system-version: 13520001` is 13.52.

## 3. Port state

At rest, before automation (GoldHEN not loaded):

```bash
for p in 2121 9090 997; do
  timeout 3 bash -c "</dev/tcp/192.168.0.2/$p" 2>/dev/null \
    && echo "$p OPEN" || echo "$p closed"
done
```

```
2121 closed        # GoldHEN FTP   - payload not loaded
9090 closed        # GoldHEN BinLoader
997  OPEN          # second-screen control channel
```

After the run below, `2121` answers with a directory listing. That transition —
closed to answering FTP — is the "jailbroken" signal the orchestrator polls, and
it is observable from any machine on the LAN, independent of this code.

GoldHEN's FTP banner advertises itself as `v2.2`; `9090` stays closed because
BinLoader is disabled in this GoldHEN configuration, which is why the probe
accepts either port.

## 4. Cold boot #1 — original timings

Console was offline at `22:13:02`, answered at `22:13:45`. Nothing was pressed.

| Time | Event | Gap |
|---|---|---|
| 22:13:45 | console answers DDP (`200`, no app running) | — |
| 22:14:00 | boot settle elapsed, "picking the user" | +15 s |
| 22:14:01 | control channel connected, login sent | +1 s |
| 22:14:05 | `Login Successful`, X pressed on the user screen | +4 s |
| 22:14:13 | PS pressed (leave user screen) | +8 s |
| 22:14:15 | back pressed | +2 s |
| 22:14:16 | clamp: left ×35, then right ×2, then X (historical) | ~+1 s |
| 22:14:18 | X sent on the browser tile | +2 s |
| 22:14:30 | page settled, X pressed on the page | +12 s |
| **22:14:46** | **`jailbreak is up (port 9090 open)`** | **+16 s** |
| 22:14:46 | PS pressed, browser closed | — |

Total: **61 s** from first DDP answer to GoldHEN. Raw lines:

```
22:13:45 INFO    console 192.168.0.2: 200 / None
22:14:00 INFO    picking the user and walking to the browser tile (NPXS20102)
22:14:05 DEBUG   Login Successful
22:14:16 INFO    home screen: left x35, right x2, X
22:14:30 INFO    attempt 1/3: pressing enter on the page
22:14:46 INFO    jailbreak is up (port 9090 open)
22:14:46 INFO    leaving the browser (PS)
```

This run used the conservative waits: 15 s boot settle, 12 s page settle, 90 s
jail timeout.

## 5. Cold boot #2 — tightened timings

Console was offline at `22:20:27`, answered at `22:20:38`. After run #1 the waits
were cut (15→10, 12→6, 90→45, poll 20→10) and nav taps spaced 50 ms apart. This
is the same binary plus a config change, measured by the orchestrator's own
`t0`.

| Time | Event | Gap | Config that produced it |
|---|---|---|---|
| 22:20:38 | console answers DDP | — | `poll_seconds = 10` |
| 22:20:48 | "picking the user" | +10 s | `boot_settle_seconds = 10` |
| 22:20:52 | `Login Successful`, X on the user screen | +4 s | — |
| 22:21:00 | PS pressed | +8 s | `select_user_wait_seconds = 8` |
| 22:21:03 | back pressed | +3 s | `key_delay_seconds = 0.55` |
| 22:21:03–06 | left ×35, right ×2 | 3 s | `nav_delay_seconds = 0.05` |
| 22:21:07 | X on the browser tile | +1 s | — |
| 22:21:13 | X on the page | +6 s | `settle_seconds = 6` |
| **22:21:36** | **`jailbreak is up (port 9090 open) in 58s`** | **+23 s** | `jail_timeout_seconds = 45` |
| 22:21:36 | PS pressed, browser closed | — | `close_after_jail = true` |

Raw:

```
22:20:38 INFO    console 192.168.0.2: 200 / None
22:20:48 INFO    picking the user and walking to the browser tile (NPXS20102)
22:20:52 DEBUG   Login Successful
22:21:03 INFO    home screen: left x35, right x2, X
22:21:13 INFO    attempt 1/3: pressing enter on the page
22:21:36 INFO    jailbreak is up (port 9090 open) in 58s
22:21:36 INFO    leaving the browser (PS)
```

Every gap in the table matches its config value exactly, which is evidence that
the config shown in this repo is the config that ran — not a retuned story.

The 23 s between the page press and GoldHEN is the exploit chain itself (WebKit
plus kernel), not orchestration. Orchestration overhead — discovery, login, user
selection and the D-pad walk — is about 29 s of the 58, and most of that is
deliberate settle time.

## 6. The browser tile is where the DB says it is

The D-pad path is not guessed. Pull the tile database over GoldHEN FTP and ask
it:

```bash
curl -s -o /tmp/app.db ftp://192.168.0.2:2121/system_data/priv/mms/app.db
sqlite3 -header -column /tmp/app.db \
  "SELECT titleId, titleName, sortPriority FROM tbl_appbrowse_0430315946
   WHERE sortPriority < 100 ORDER BY sortPriority;"
```

```
titleId    titleName                       sortPriority
---------  ------------------------------  ------------
NPXS39041  Store                           6
SRCH00001  Super Simple Package Installer  8
NPXS20102  Enable GoldHEN                  10
```

`NPXS20102` is the system browser, renamed to `Enable GoldHEN` on the home
screen. It sits at priority 10, with exactly two tiles below it, so from the
clamped leftmost position it is two presses right (historical; the current
right-only path is one press). That prediction was made
before the first automated run and held on both boots — the X press lands on the
tile and the page renders.

Method and caveats: [docs/tile-map.md](docs/tile-map.md).

## 7. No controller was involved

The only input to the console in both runs was the second-screen control channel
on TCP `997`, authenticated with the stored credential. Nothing was paired or
pressed by hand during the runs; the console was switched on with its power
button and left alone.

Direct observation of this claim is the transcript above (key frames and their
timestamps). It cannot be proven from the log alone — a determined person could
type a fake one — but the timeline is cross-checkable against the console's own
clock and against port `2121` flipping to open, which anyone on the LAN can
watch.

## 8. Redactions and integrity

- The account credential (`account_id`, 64 hex chars) appears in the raw log at
  `DEBUG` in both the parsed login config and the hex `TX:` frame. Every such
  line is **omitted** from this document. Do not publish `-v` logs.
- No credential, PIN or browser session data is committed to this repository;
  `credentials.json` and `config.toml` are in `.gitignore`.
- Console name and RFC1918 addresses are left in place: they are the evidence,
  and they are not routable.
- `credentials.json` is stored `chmod 600`. The credential in it is a bearer
  token for the console's control service, not a PSN password.

## 9. Phone-free setup: the APK, registration, and the removal test

The PS4 Second Screen app was pulled from a phone with ADB and decoded. It is
`com.playstation.mobile2ndscreen` 26.10.0 (3,354,036 bytes, sha256
`75ce7e3fa63951395ae152cb264c0dba3a61605dfadbe24776c116b3d9b118c9`). It does not
derive the credential:

- its only sign-in is Sony SSO (`ca.*.account.sony.com`,
  `id*.sonyentertainmentnetwork.com`);
- `G0/i.smali` reads `account_id` out of the OAuth ID token;
- `b1.smali` sends that value as `user-credential:` in the DDP WAKEUP and login.

The same value sits in the console's `config.dat` and is readable over FTP. A
successful harvest + login, recorded while the device was still registered:

```
INFO harvested the account credential over FTP; no phone app needed
INFO paired; credentials written to .../credentials.json
pair exit=0
```

The credential is never printed. Registration is a separate check, and the
removal test settled what it does:

1. Local `credentials.json` deleted (nothing old to lean on).
2. Device removed on the console (`Settings > Mobile App Connection Settings`).
3. Re-harvest over FTP: the same credential (sha256 prefix `c45f0614`).
4. Login: `Login Failed; Reason: Device not registered`.

So the account credential is not the whole handshake; the console also
requires a registered device. With one registered, the same credential logs in
from a device name the console has never seen, with an empty PIN:

```
ps4-autojb          login= True loggedin= True
autojb-harvest-test login= True loggedin= True
```

Registration is still phone-free: the console displays an 8-digit code under
Add Device, and `--pair --pin <code>` sends it. The code comes from the TV, not
from the PS4 Second Screen app, and the only manual steps are the first
jailbreak and typing that code once.

## 10. Slot 3 from any starting order

`--patch-browser-slot` was run against the live console's `app.db`, starting
from seven different states. Every run was read back over FTP and checked:

| Start | Result |
|---|---|
| browser slot 1 | slot 3, other tiles' order unchanged |
| browser slot 2 | slot 3, order unchanged |
| browser slot 10 | slot 3, order unchanged |
| no integer gap at the boundary | one later tile shifted by 1, slot 3 |
| browser hidden in a folder | pulled out to slot 3 |
| already slot 3 | nothing written |
| patch run twice | second run a no-op |

All seven: `PRAGMA integrity_check = ok`, row count unchanged, browser at
index 2 (third slot), every other tile in the same relative order. The database
was then restored byte-for-byte
(sha256 `785c1dada36bd21369df05bc79c99bb8b4a467cf9f2a4118e543f5db43641eb5`),
integrity ok, browser still at slot 3; the test backups on the console were
deleted.

## 11. What this does and does not prove

**Proven**

- The protocol path works on 13.52: discovery, credential login, key presses.
- A cold boot reaches GoldHEN unattended, twice, in 61 s and 58 s.
- The tile position derived from `app.db` is correct on this console.
- A registered device logs in with no PIN from any device name; the phone app
  is never needed.
- Removing the device revokes login (`Device not registered`) even though the
  harvested credential is byte-identical.
- The slot-3 patch produces slot 3 from every tested starting order with the DB
  intact and every other tile's order preserved.
- The browser is closed once GoldHEN answers.

**Not proven**

- Any firmware other than 13.52. The same entry point is used on 12.50–13.51,
  but no console of those versions was tested.
- Behaviour after a console or host reboot with the service running as
  `systemd` — the unit was written but the runs above used a foreground watcher.
- Long-run stability: the two runs are minutes apart, not days.
- That a *different* exploit host in `host/` works. The orchestrator only cares
  that the page renders and the payload opens a port, but only one page was
  used.
