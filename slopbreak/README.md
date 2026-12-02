# ps4-autojb

A LAN service that jailbreaks a PS4 **by itself when you switch it on**.

You press the power button. It selects your user, walks the home screen to a
tile, opens the browser, waits for GoldHEN, then closes the browser and leaves
the console sitting on the home screen, jailbroken. No controller, no phone, no
second screen app, no clicking.

The 13.52 path is **verified on hardware** (`system-version 13520001`). The
bundled host tree also routes 12.00–13.50 and 14.00–14.02 to Afterglow, and
4.50–5.07 / 6.70–11.52 to WebKitty's barebone chains; those are upstream-
supported but not hardware-tested here. 5.08–6.69 has no public browser chain
and is refused explicitly. The service does not and cannot bypass the browser —
see [Why it has to drive the UI](#why-it-has-to-drive-the-ui).

Verified twice end to end on a real console: **61 s** and then **58 s** from the
console answering on the LAN to GoldHEN being up. Details and raw transcripts in
[PROOF.md](PROOF.md).

```
                    ┌────────────────────────────────────────┐
  you: power on     │  ps4-autojb (Pi / NAS / always-on PC)  │
        │           │                                        │
        ▼           │  1. DDP search (UDP 1987) ──► console  │
   ┌─────────┐      │  2. serve http://lan-ip:8000/          │
   │  PS4    │◄─────┤  3. select user, walk to tile, press X │
   └─────────┘      │  4. poll 2121 until jailed             │
                    │  5. press PS, browser closed           │
        │           └────────────────────────────────────────┘
        ▼ browser restores last page → host/ → chain → GoldHEN
        ▼ GoldHEN AutoRun loads your payloads
```

## What is verified

| Claim | Status |
|---|---|
| DDP discovery on 13.52 | verified on hardware |
| Credential login from a harvested credential (no PIN once registered, no phone app) | verified on hardware |
| Device removal revokes login until the TV code re-registers it | verified on hardware |
| Browser forced to slot 3 from any starting order | verified on hardware (7 start states) |
| Login / key presses accepted | verified on hardware |
| Home-screen D-pad walk reaches `NPXS20102` | verified on hardware |
| Full cold boot to GoldHEN, no input | verified twice (61 s, 58 s) |
| Browser closed after GoldHEN answers | verified on hardware |
| 12.00–13.50 / 14.00–14.02 Afterglow | upstream-supported, **not tested here** |
| 4.50–5.07 / 6.70–11.52 WebKitty | upstream-supported, **not tested here** |
| 5.08–6.69 | no public browser chain; refused |
| Survives a console reboot without the host | no; the host must be up |

Everything claimed above is backed by timestamps in [PROOF.md](PROOF.md).

## Why it has to drive the UI

On 13.52 the only public entry point is the console's web browser (a WebKit
userland bug plus a kernel exploit). The one exploit a network device could push
at boot — PPPwn, a malicious PPPoE server — was patched in 11.02. There is no
persistent CFW and no boot-time hook on this firmware.

What a paired second-screen client can still do is press buttons. So this
service is the "something on the network": it serves the exploit page, opens the
browser, and presses X. It automates the *entry point*, not the exploit — swap
the page in `host/` and the orchestrator does not care which chain it loads.

## Requirements

- The console must be **fully on** when the credential is harvested and when
  the service logs in (not rest mode). The service presses X on the boot user
  screen to select the user. If that account has a
  passcode, enable `Settings > Login Settings > Log Into PS4 Automatically`, or
  set `automation.select_user = false`.
- The service host must be on the same L2 network as the console for DDP
  discovery. Guest Wi-Fi, client isolation or a different VLAN will break
  discovery — set `console.host` explicitly if so.
- Python 3.11+ (3.11 is what Raspberry Pi OS Bookworm ships).

## Install

```bash
cd /opt/ps4-autojb
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
cp config.example.toml config.toml
```

Drop an exploit host into `host/` (see [host/relapse/README.md](host/relapse/README.md)) **or**
set `host_page.exploit_url` to point at an ESP32-S3 WebKitty box or an online
host. Serving it locally is the reliable option: no DNS, no internet, no cache
misses.

## Pair once — no phone app, one code from the TV

The credential is the account id the console already stores; the app only
looks it up after a PSN sign-in. Once the console is jailbroken, the same value
is readable over GoldHEN FTP.

1. Jailbreak once by hand: open the browser, run the host page, wait for
   GoldHEN.
2. Harvest and register:

```bash
.venv/bin/python autojb.py --pair --host 192.168.0.2
```

If the console has never had this device registered, or you removed it under
`Settings > Mobile App Connection Settings`, it refuses with `Device not
registered`. Open **Add Device** on the console, read the 8-digit code off the
TV, and run:

```bash
.venv/bin/python autojb.py --pair --pin 12345678 --host 192.168.0.2
```

That is the only time a code is needed. The phone app would ask for the same
digits; it is not part of setup and no PSN sign-in happens on a phone.
`--pair` writes `credentials.json` (mode 600) and never prints the credential.
`harvest_credential.py --host <ip>` harvests without registering.

The phone app is not part of setup. `--capture` still exists as a legacy
fallback and `--credential` accepts a value from ps4-waker or Home Assistant,
but neither is needed. See
[PAIRING.md](PAIRING.md#the-bootstrap-problem-read-this).

## Point the console at the host page

1. On the PS4, open the **Internet Browser** once and navigate to
   `http://<service-host>:8000/`. The browser restores the last page on every
   launch, which is what makes the automation work.
2. Do not clear the browser cache or history afterwards.
3. Recommended: block updates (DNS or a HEN payload) and turn off
   `Stay Connected to the Internet` in rest mode, so the console does not
   update itself out of the exploit.

## Run

```bash
.venv/bin/python autojb.py --probe      # discovery, status, ports, URL
.venv/bin/python autojb.py --once       # one pass; exit 0 if jailbroken
.venv/bin/python autojb.py              # watch mode (what systemd runs)
.venv/bin/python autojb.py --simulate --once -v   # self-test, no console
```

`--probe` is the 30-second sanity check:

```
config:      host='' name='' credential=set device='ps4-autojb'
host page:   serve=True root=/opt/ps4-autojb/host exploit_url=-
bookmark:    http://192.168.1.10:8000/

discovered 1 console(s):
  192.168.1.50    PS4-ABC123           200
status: 200 / running Home Screen (NPXS20001)
jailbreak probe: down
```

Watch mode also serves a small JSON status endpoint, handy for dashboards:

```bash
curl -s http://127.0.0.1:8000/status
# {"state": "jailbroken", "host": "192.168.1.50", "jailbroken": true, ...}
```

States: `waiting`, `offline`, `standby`, `jailbroken`, `skipped-game`,
`exploiting`, `retrying`, `failed`.

As a service:

```bash
sudo cp systemd/ps4-autojb.service /etc/systemd/system/
sudo systemctl enable --now ps4-autojb
journalctl -u ps4-autojb -f
```

The unit assumes `/opt/ps4-autojb`; edit `ExecStart`/`WorkingDirectory` if you
put it elsewhere.

## Firmware routing

`GET /` reads the PS4 browser's `User-Agent` and redirects:

| Firmware | Entry |
|---|---|
| 13.52 | `/relapse/` (the locally proven chain) |
| 12.00-13.50, 14.00-14.02 | `/afterglow/` (no-UI direct arm) |
| 4.50-5.07, 6.70-11.52 | `/legacy/` (WebKitty barebone) |
| 5.08-6.69 | `/unsupported.html` (no public browser chain) |

A desktop browser gets a link page, not an exploit. Both appcache manifests
are hashed on the wire and served as `text/cache-manifest` with a 200 even for
conditional requests.

## How the tile is found

The console refuses to launch system titles (the browser is `NPXS20102`) through
the second-screen start-title command — it answers `0x25`. So the service walks
the home screen: press left 35 times (a deliberate clamp to the leftmost tile),
then right twice, then X.

Two setup commands keep this portable:

- `--patch-browser-slot` rewrites `app.db` so `NPXS20102` is the third visible
  tile on any console. Slot 3 is deliberate: slots 1-2 are known to make the
  browser too slow to load GoldHEN reliably. It only changes `sortPriority`,
  verifies the upload and does nothing if the browser is already third.
- `--derive-index` instead reads the current order and writes
  `nav_left`/`nav_right`, for consoles whose DB is left alone.

Either way the values come from the console's own tile database,
`/system_data/priv/mms/app.db`, not from guesswork. On this console after the
patch:

| sortPriority | titleId | title |
|---|---|---|
| 6 | `NPXS39041` | Store |
| 8 | `SRCH00001` | Super Simple Package Installer |
| 10 | `NPXS20102` | **Enable GoldHEN** |

Full method, SQL and re-derivation steps: [docs/tile-map.md](docs/tile-map.md).

A jailbreak is "up" when any port in `automation.jail_ports` accepts a TCP
connection. The default is GoldHEN FTP (`2121`) only; BinLoader (`9090`) is
never probed, because an empty connection can kill it.

## Documentation

| Document | Contents |
|---|---|
| [PROOF.md](PROOF.md) | Raw evidence: DDP transcript, port state, two cold-boot timelines, tile DB output, redactions |
| [PAIRING.md](PAIRING.md) | The APK reversal, registration vs credential, the TV code, where the credential lives, the one-time bootstrap |
| [docs/architecture.md](docs/architecture.md) | Components, state machine, sequence, failure paths, ports |
| [docs/protocol.md](docs/protocol.md) | DDP and second-screen wire format, key codes, why start-title fails |
| [docs/tile-map.md](docs/tile-map.md) | Deriving the D-pad path from `app.db` |
| [docs/verification.md](docs/verification.md) | Reproducing the proof; the 6-stage live harness |
| [docs/tuning.md](docs/tuning.md) | Every timing knob, what too fast/too slow looks like |
| [docs/troubleshooting.md](docs/troubleshooting.md) | Symptom → cause → fix, diagnostics |
| [docs/security.md](docs/security.md) | Credential model, threat model, log redaction |
| [docs/android-tv.md](docs/android-tv.md) | Running it on a $10 Android TV stick with Termux, unrooted |

## Limits (read this)

- **Verified on one real 13.52 console** (`system-version: 13520001`), two cold
  boots. The other routed firmwares use upstream chains but are untested here.
- **The slopkit payload is 13.52-only.** It contains 13.52 kernel offsets, so
  `slopvisor` refuses to stage or inject it on any other firmware. The browser
  jailbreak and GoldHEN still work there; screenshots, the virtual pad and FTP
  need offsets for that firmware before they can be enabled.
- `start-title` cannot boot the browser, which is why the service walks the home
  screen instead of launching anything directly.
- The left clamp is deliberate. Boot focus is unknowable, and pressing X on a
  game tile would launch the game. 35 is a floor; `--derive-index` raises it to
  the strip length + 5. The taps take about a second.
- If a chain fails or Sony patches it, update the matching directory under
  `host/`; the orchestrator does not care which chain it loads.
- The console must reach the host page. Offline serving is strongly preferred
  over an online host.
- Nothing here survives a kernel panic. Rest mode is still the only
  semi-persistence (plus a UPS), and a power cut ends it.
- The credential is a bearer token for the console's remote-control service. It
  is gitignored, but see [docs/security.md](docs/security.md) before sharing
  verbose logs: the login packet is logged at DEBUG and contains it.
- The credential is stored on the console in a file that also holds the
  account's email, online ID and date of birth. `harvest_credential.py` keeps
  only the credential and never writes that file to disk; do not start copying
  it around.

## Prior art

`ps4-waker` and `pyps4-2ndscreen` established the DDP + second-screen protocol
and the credential capture trick; this project wraps them in a cold-boot
orchestrator and documents the parts that were not written down for 13.52.
