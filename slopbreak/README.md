# slopbreak

> Research preview: 13.52 is the only firmware verified end to end. This
> component is not a general-release tool; use `slopvisor` from the repository
> root for the supported path.

The jailbreak half of **slopchain**. `slopbreak` discovers the console, serves
the firmware-routed no-UI host, drives the XMB, and waits for GoldHEN. The
bridge CLI that runs it is **slopvisor** at the repository root; this directory
is the component, not the whole package.

## What it does

1. Finds the PS4 over DDP (UDP 987).
2. Serves the correct browser chain at `http://<host>:8000/`.
3. Clears the Welcome screen, selects the user, and walks the home screen to
   `NPXS20102` with one Right.
4. Opens the browser, waits for the page's HTTP GET, and polls GoldHEN FTP.
5. Waits up to 8 s for the page's `/notify-report`, then leaves and returns
   to the home screen. A report closes the browser ~0.8 s later, so **`slopbreak
   loaded`** lands after GoldHEN's toast.

On 13.52 the page auto-runs `jb.js`, so no second button press is needed. The
page posts a top-left **`slopbreak loaded`** notification through GoldHEN's
syscall-200 notification command, falling back to `/dev/notification0`; the
watcher waits for the page's report instead of closing on a fixed timer. Set
`automation.post_jail_notify_seconds = 0` to close the browser immediately,
making the toast best-effort. GoldHEN's own notification
still appears; its message lives inside the private GoldHEN payload.

## Current entry point

Run everything from the **repository root**, not this directory:

```bash
python3 slopvisor.py            # dashboard: setup, watch, tools, status
python3 slopvisor.py setup      # jail, patch the tile, load slopkit, pair
python3 slopvisor.py watch      # automatic boot loop
python3 slopvisor.py once       # one attempt
python3 slopvisor.py status     # discovery, ports, payload
```

`slopvisor` re-execs itself into the project `.venv`. The old standalone
`autojb.py` CLI still exists for component debugging, but it is not the
supported entry point and does not install slopkit or pair the console.

## Firmware routing

`GET /` reads the PS4 browser User-Agent:

| Firmware | Entry |
|---|---|
| 13.52 | `/relapse/` (locally proven, no-UI) |
| 12.00–13.50, 14.00–14.02 | `/afterglow/` (no-UI direct arm) |
| 4.50–5.07, 6.70–11.52 | `/legacy/` (WebKitty barebone) |
| 5.08–6.69 | `/unsupported.html` (no public browser chain) |
| below 4.50 / above 14.02 | `/unsupported.html` |

The **slopkit payload is 13.52-only**. `slopvisor` refuses to stage or inject
that ELF on another firmware; the browser chain can still install GoldHEN.

Restored entry pages are re-routed by the current firmware UA so a page saved
for one firmware cannot run another firmware's chain. AppCache manifests are
hashed (assets + `goldhen.bin`), served as `text/cache-manifest`, always `200`,
and never `304`.

## Browser tile

`slopvisor setup` patches `app.db` over GoldHEN FTP before pairing:

- `titleName` becomes **Enable GoldHEN**;
- `sortPriority` puts the browser at the third visible slot, shifting only the
  minimum number of later tiles when there is no integer gap;
- `icon0.png` and `icon0_4k.png` are replaced with the custom gold GoldHEN
  icons from `assets/`.

The original database and icons are backed up on the console and locally. The
patched database is integrity-checked and the upload is verified byte-for-byte.
The patch is idempotent.

## Why it has to drive the UI

On 13.52 the public entry point is the console browser (WebKit userland plus a
kernel bug). The network-pushable PPPwn route was patched in 11.02. So the
service automates the entry point: it serves the page, opens the browser, and
presses X. It does not modify the exploit chain itself; swap the page under
`host/` and the orchestrator does not care which chain loads.

The console refuses `start-title` for system titles (`NPXS20102`), which is why
the service walks the home screen instead of launching the browser directly.
It selects the profile with Enter, waits for the strip to settle, and presses
Right **once**. If DDP reports a different foreground app, the fallback repeats
the right step; the package never moves left and never presses Circle in the
normal path. The browser stays in slot 3; the first two slots were unreliable
for loading GoldHEN. A cached page can open without an HTTP GET, so the GET is
not used as the only success test.

On the Welcome screen the console refuses DDP login ("Device not registered")
while still accepting remote-control packets on the open connection. The
service sends a raw PS packet to clear that screen, then logs in normally. This
is why a cold boot no longer stalls on "Who's using this controller?".

## Pairing

The console's account credential is stored in `config.dat` and readable over
GoldHEN FTP once jailed. A registered console accepts that credential without a
PIN. If the device was removed, `slopvisor` registers it with the 8-digit code
from **Settings > Mobile App Connection Settings > Add Device**:

- **13.52:** `slopvisor` captures the TV with the virtual pad + SHARE, OCRs the
  code, and submits it automatically.
- **Other firmware:** it prompts for the code, because slopkit's pad/screenshot
  support has 13.52 offsets only.

See [PAIRING.md](PAIRING.md) for the APK reversal, the credential location, and
the registration experiment.

## Configuration

`config.toml` (local, gitignored) holds the console address, credential, host
page and timing. Copy `config.example.toml`. Key values:

```toml
[console]
host = ""                 # empty = DDP discovery
device_name = "ps4-autojb"

[host_page]
bind = "0.0.0.0"
http_port = 8000
root = "host"

[automation]
boot_settle_seconds = 0.3
select_user = true
select_user_key = "enter"
select_user_wait_seconds = 0.3
settle_seconds = 4
nav_settle_seconds = 0.9
nav_left = 0                  # normal path is right-only
nav_right = 1
nav_fallback = true
nav_fallback_left = 0
nav_fallback_right = 1
poll_seconds = 0.25
jail_timeout_seconds = 45
```

The device name is just the DDP client label; it does not have to match the
project name. Timing rationale and failure modes are in
[docs/tuning.md](docs/tuning.md).

## Verification

- **39 tests** cover routing, AppCache, the 13.52 kit gate, pairing prompts,
  the tile move/rename, icon upload, browser start-page rewriting, the
  right-only navigation/fallback, and the dashboard's status/PIN/setup handling.
- The tile was visually confirmed at slot 3 as **Enable GoldHEN** with the
  custom icon.
- The latest full run measured **31 s** detection → FTP with the notification
  hold at `0` (2026-12-02 04:27:23–04:27:53): console answered at `04:27:23`,
  the one Right and X landed at `04:27:29–30`, and jail was up at `04:27:53`.
  The current default waits for the page's `/notify-report` (up to 8 s), so
  the run length depends on when the page finishes; the sub-30 target needs
  more work. The stale
  virtual pad is removed after PS. The page came from AppCache, so there was no
  GET. Raw older runs (61 s, 58 s, 49 s, 35 s) are in [PROOF.md](PROOF.md) and
  [../TECHNICAL.md](../TECHNICAL.md).
- Full timing breakdown and limits: [../TECHNICAL.md](../TECHNICAL.md).

## Documentation

| Document | Contents |
|---|---|
| [PROOF.md](PROOF.md) | Raw evidence: DDP, port state, cold-boot timelines, latest 31 s run |
| [docs/firmware.md](docs/firmware.md) | Adding browser, navigation, and slopkit support for another firmware |
| [PAIRING.md](PAIRING.md) | APK reversal, credential model, TV code, registration |
| [docs/architecture.md](docs/architecture.md) | Components, state machine, sequence, failure paths |
| [docs/protocol.md](docs/protocol.md) | DDP and second-screen wire format, key codes |
| [docs/tile-map.md](docs/tile-map.md) | Deriving the D-pad path from `app.db` |
| [docs/verification.md](docs/verification.md) | Reproducing the proof; live harness |
| [docs/tuning.md](docs/tuning.md) | Every timing knob |
| [docs/troubleshooting.md](docs/troubleshooting.md) | Symptom → cause → fix |
| [docs/security.md](docs/security.md) | Credential model and log redaction |
| [docs/android-tv.md](docs/android-tv.md) | Running on a Termux TV stick |

## Limitations

- Verified on one real 13.52 console. Other routed firmwares use upstream
  chains but are untested here.
- The slopkit payload contains 13.52 offsets only.
- Add Device automation assumes the English XMB; the typed PIN is the fallback.
- Navigation is one Right and X, with a one-Right fallback. There is no left
  movement and no Circle in either path. A game tile must never be launched,
  so verify `nav_right` against `app.db` after reordering. A console that
  restores *inside* a folder still needs a deliberate folder-exit model.
- GoldHEN's own load notification cannot be replaced without rebuilding its
  private payload. `slopbreak` asks for a separate notification and waits for
  the page's report by default; with the hold disabled, that second toast is
  best-effort.
- Nothing survives a kernel panic; a power cut ends the jail.
- The credential is a bearer token for console control. It is gitignored; do
  not share verbose `TX:` logs.
