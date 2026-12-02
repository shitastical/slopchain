# slopchain

> ## ⚠️ UNFINISHED, PRIVATE, VIBE-CODED — DEVELOPERS ONLY
>
> This project is unfinished, private, and heavily vibe coded. It is **not**
> ready for a general release and **not** intended for normal usage yet. Expect
> broken firmware support, untested paths, sharp edges and incomplete docs.
> Right now it is only useful to developers working on PS4 research. Do not run
> it on a console you care about.

One complete chain to fuck Sony.

Remember when they added a timer to all of the games that we bought
digitally, lied about it, and called it an accident? Remember how a couple
months after that they announced they are killing physical games? I remember.
This is for the other people who remember.

slopchain is a no-UI PS4 jailbreak package. Put it on the same LAN as the
console and it finds the console itself, with no IP to enter: it serves the
correct browser exploit for the firmware it discovers, waits for GoldHEN,
installs the console-side slopkit payload, and keeps the jail alive across
reboots. A one-time setup also
renames the browser tile to **Enable GoldHEN**, gives it a custom icon, and
registers the remote-play credential without the phone app.

There is no menu on the PS4, no button to tap on the exploit page, and no LLM
or MCP server in the boot path. MCP is optional tooling for slopkit; it is not
required for setup or for the automatic jailbreak.

## What works

| Firmware | Route | State |
|---|---|---|
| **13.52** | `/relapse/` | **Verified on PS4 Slim** |
| 12.00–13.50, 14.00–14.02 | `/afterglow/` | Upstream-supported, not tested here |
| 4.50–5.07, 6.70–11.52 | `/legacy/` | Upstream-supported, not tested here |
| 5.08–6.69 | refusal page | No public browser chain in these sources |
| Below 4.50 / above 14.02 | refusal page | Outside the supported matrix |

The browser router is multi-firmware. The **slopkit payload is not**: it is
compiled against 13.52 kernel offsets, so pad, screenshots, FTP, installs and
pairing are 13.52-only until another firmware's offsets are added. On other
firmwares the browser chain can still install GoldHEN; the bridge refuses to
inject a mismatched ELF. See
[slopbreak/docs/firmware.md](slopbreak/docs/firmware.md) for the porting
checklist.

## Install

```bash
sudo apt install tesseract-ocr          # screenshot PIN OCR
python3 -m venv .venv
. .venv/bin/activate
pip install -r requirements.txt
cp slopbreak/config.example.toml slopbreak/config.toml
```

Leave `console.host` empty for normal use; DDP discovery finds the console on
the LAN without an IP. Set it only when the console is on another VLAN or
discovery is blocked. `slopvisor` automatically re-execs itself into `.venv`,
so plain `python3 slopvisor.py ...` works after the venv exists.

## Use

```bash
python3 slopvisor.py discover       # find the PS4; no IP needed
python3 slopvisor.py setup          # jail, patch the tile, load slopkit, pair
python3 slopvisor.py watch          # keep the jail alive across reboots
```

`setup` writes this machine's LAN URL (for example `http://192.168.0.7:8000/`)
into the browser's restored start page, so no manual first open is needed. It
edits `endhistory.txt` plus all three browser SQLite databases while the browser
is closed; each file is backed up first. `watch` then serves the cached no-UI
host on every boot. `setup` is the one-shot path. `once` performs a single
attempt and exits.

Other commands:

```bash
python3 slopvisor.py status         # host, ports, payload, config
python3 slopvisor.py kit            # stage /data/payloads + start on 9090 (13.52)
python3 slopvisor.py capture        # pad + SHARE screenshot, OCR the PIN
python3 slopvisor.py ocr shot.png   # OCR an existing screenshot
python3 slopvisor.py pair --auto    # credential login, then TV-screen PIN
python3 slopvisor.py mcp            # slopkit MCP over stdio (optional)
```

## What setup actually does

`slopvisor setup` runs these steps in order:

1. **Read the firmware.** Authenticated DDP if a credential exists; otherwise
   unauthenticated DDP `search()`. This is what lets a fresh 13.52 install use
   screenshot pairing instead of being treated as unknown firmware.
2. **Patch the browser tile** (via GoldHEN FTP, before pairing). The app
   database is backed up on the console and locally, then `titleName` becomes
   `Enable GoldHEN`, `sortPriority` moves the browser to the third visible
   slot, and `icon0.png` plus `icon0_4k.png` are replaced with the custom gold
   GoldHEN icon. The database is integrity-checked after the write and the
   uploaded copy is verified byte-for-byte. A failure here is reported but does
   not abort the rest of setup.
3. **Start or stage slopkit** (13.52 only). If port 9103 already answers, it is
   left alone. Otherwise the ELF is uploaded to GoldHEN AutoRun paths and sent
   **once** to BinLoader on 9090. Port 9090 is never opened with an empty
   connection; that can kill BinLoader.
4. **Pair.** A registered console accepts the harvested credential without a
   PIN. If it refuses, 13.52 captures the TV with SHARE, OCRs the 8-digit Add
   Device code, and submits it. If the Add Device sheet is not open, the bridge
   walks Settings > Mobile App Connection Settings > Add Device with the
   virtual pad and captures again. Other firmwares prompt for the code because
   their slopkit offsets are not available yet.

## How the automatic jailbreak works

`slopvisor watch` polls DDP every 250 ms. When the console comes back from a
reboot it:

1. probes GoldHEN FTP (`2121`) and does nothing if the console is already
   jailbroken;
2. waits `boot_settle_seconds`, then selects the profile with Enter. If the
   Welcome screen is up, DDP login is refused: the service sends a raw PS
   packet and retries the same Enter. It does not send PS while the console is
   still booting, because that can auto-open the wrong XMB tile; then it waits
   `nav_settle_seconds`;
3. steps right **once** to `NPXS20102` and presses X. There is no Circle and
   no left movement in the normal path. It waits briefly for the browser's
   HTTP GET; if DDP then reports a different foreground app, the fallback
   repeats one Right. A cached page can open without a GET, so a missing
   request alone does not trigger the retry;
4. serves the firmware-specific page and polls FTP every 250 ms;
5. on success, presses PS immediately to leave the browser and returns to the
   home screen. There is no notification hold.

For 13.52 the page auto-runs `jb.js` on load, so there is no second button
press. The host is not a normal static server: every AppCache manifest is
served as `text/cache-manifest`, hashed (assets + `goldhen.bin`), always `200`,
and never `304`. Restored entry pages are re-routed by the current firmware UA
so a page saved for one firmware cannot run another firmware's chain.

### Browser start page and cache

The browser restores raw13g's GitHub page from four places, not just
`endhistory.txt`: `webbrowser_history.db`, `webbrowser_bookmark.db`,
`webbrowser_frequency.db`, and `endhistory.txt` in
`/user/home/<profile>/webbrowser/`. `setup` kills `NPXS20102`, rewrites the
raw13g rows and the newest row in each file to the local URL, uploads them,
verifies each upload, and leaves a `.pre_slopchain_<timestamp>` backup beside
every original. The browser is relaunched only after the writes.

The correct URL is this host's LAN address and port, for example
`http://192.168.0.7:8000/`, **not** `raw13g.github.io`. The 13.52 page is
`/relapse/`, and its AppCache manifest is checked live: `text/cache-manifest`,
hashed, `200` even with a conditional request, never `304`. The page keeps
working after the host is unreachable because the browser serves it from
AppCache; the exploit itself still needs the host while it runs.

## Components

| Piece | Path | Role |
|---|---|---|
| **slopvisor** | `slopvisor.py` | The bridge CLI: discovery, setup, watch, pairing, OCR, service control. |
| **slopbreak** | `slopbreak/` | Firmware routing, HTTP host, XMB automation, tile patch, GoldHEN probes. |
| **slopkit** | `slopkit/` | On-console payload and Python client: pad, screenshots, FTP, installs, MCP. |

`slopchain` is the complete package. `slopvisor` is the bridge, not the whole
project.

## Layout

```text
slopvisor.py                    bridge CLI
slopbreak/                      jailbreak/boot automation
slopbreak/host/                 firmware-routed no-UI exploit hosts
slopbreak/host/relapse/         proven 13.52 host
slopbreak/host/afterglow/       12.00-13.50 and 14.00-14.02
slopbreak/host/legacy/          WebKitty barebone, 4.50-5.07 / 6.70-11.52
slopbreak/assets/               GoldHEN tile icons
slopkit/                        console kit + payload (was ps4-slopvisor)
slopkit/payload/slopvisor.elf   full-profile payload
systemd/slopvisor.service       project service
TECHNICAL.md                    complete shareable writeup
```

## Verification

- **26 automated tests pass**: firmware parsing/routing, unsupported ranges,
  restored-tab rerouting, AppCache hashing/no-304, MIME types, status JSON, the
  13.52-only kit gate, pairing prompts, browser rename/move, icon upload,
  browser start-page rewriting, and the right-only navigation/fallback.
- `slopvisor setup --no-auto` completed in **5.00 s** on 13.52 with the tile
  already patched and slopkit already live.
- The browser tile was visually confirmed at the third slot as
  **Enable GoldHEN** with the custom icon.
- The latest full run measured **31 s** from DDP detection to GoldHEN FTP
  (2026-12-02 04:27:23–04:27:53), with the cached page opening without a GET
  and the browser chain taking about 23 s. The console answered at `04:27:23`,
  the one Right and X landed at `04:27:29–30`, GoldHEN was up at `04:27:53`,
  and PS was sent in the same second. The raw-PS fallback, one-Right walk, and
  stale-pad cleanup were all exercised. The sub-30 target is close but **not
  consistently proven**; 31 s is the accepted stable balance. See
  `TECHNICAL.md` for the breakdown.

## Limits

- 5.08–6.69 has no public browser chain in these sources and is refused.
- Sub-4.50 is outside the WebKitty matrix and is refused.
- Non-13.52 pad/screenshot/FTP needs that firmware's slopkit offsets.
- Add Device automation assumes the English XMB and falls back to a typed PIN.
- Afterglow/WebKitty routes are upstream-supported but untested locally.
- The PS4 browser can restore a cached page without an HTTP GET; the GET wait
  is an optimization, not a correctness dependency. Navigation is one Right
  and X, with a one-Right fallback; there is no Circle or Left in either path.
  A restored folder still needs a deliberate folder-exit model on a console
  that boots into one.

## systemd

`systemd/slopvisor.service` assumes the repo is at `/opt/slopchain`:

```bash
sudo cp systemd/slopvisor.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now slopvisor
```

Change `WorkingDirectory` and `ExecStart` if the repo lives elsewhere.

## Secrets

- `slopbreak/config.toml` — local paths, console address, tuning.
- `slopbreak/credentials.json` — console account credential (mode 600).

Both are gitignored. The credential is a bearer token for the console's
remote-control service; treat it like a password. The host bundle is tracked
with its AGPL/provenance notice.

## More documentation

- `TECHNICAL.md` — full end-to-end writeup, timing evidence, limitations.
- `slopbreak/docs/firmware.md` — adding browser, navigation, and slopkit
  support for another firmware.
- `slopbreak/PAIRING.md` — pairing details.
- `slopbreak/PROOF.md` — verification notes.
- `slopbreak/docs/` — protocol, architecture, tuning, troubleshooting.
- `slopkit/docs/` — payload protocol, reload, runbook, field notes.
