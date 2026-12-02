# slopchain: technical writeup

**One complete chain to fuck Sony.**

slopchain is a no-UI PS4 jailbreak package in research preview. It discovers a console on
the LAN, serves the correct browser exploit for that firmware, waits for
GoldHEN, installs a console-side service called **slopkit**, and optionally
renames the PS4 browser tile to **Enable GoldHEN** with a custom icon and a
registered remote-play credential.

Status: unfinished, vibe-coded research code. 13.52 is the only firmware
verified end to end; everything else is upstream-supported but untested here.
The latest complete boot reached GoldHEN in **31 s**; the sub-30 target is not
yet consistently proven. Do not treat this as a general-release tool.

The project is split into three pieces:

| Piece | Path | Role |
|---|---|---|
| **slopvisor** | `slopvisor.py` | The bridge CLI. Discovery, setup, watch loop, pairing, OCR, service control. |
| **slopbreak** | `slopbreak/` | Firmware routing, HTTP host, XMB automation, browser-tile patch, GoldHEN detection. |
| **slopkit** | `slopkit/` | The on-console payload and Python client: pad, screenshots, FTP, installs, MCP. |

`slopchain` is the complete package. `slopvisor` is the bridge, not the whole
project.

---

## 1. Design constraints

1. **No UI on the console.** The browser page is the entry point; the user
   should not have to tap a button on the exploit page.
2. **One host, many firmwares.** A single HTTP endpoint routes by the PS4
   browser's User-Agent, but each firmware still gets its real chain. There is
   no pretend "universal" exploit page.
3. **13.52 is the proven path.** It stays on the local Relapse host. Other
   routes are upstream-supported but not verified on this hardware.
4. **No LLM or MCP dependency.** The setup and watch loop are plain Python.
   MCP is an optional control surface for slopkit, not part of the boot path.
5. **No empty BinLoader probes.** Port 9090 is never opened just to test it.
   A payload is sent at most once per attempt; an empty connection can kill
   GoldHEN's BinLoader.
6. **AppCache is a contract.** Manifests are served as
   `text/cache-manifest`, always `200`, never `304`, and their body includes
   hashes of every cached asset and the GoldHEN payload.
7. **Credentials stay local.** `slopbreak/config.toml` and
   `slopbreak/credentials.json` are gitignored. The credential is a bearer
   token for the console's remote-control service.

---

## 2. Firmware matrix

Firmware codes are `major * 100 + minor` (`13.52 -> 1352`, `14.02 -> 1402`),
which avoids float comparisons.

| Firmware | Route | Status |
|---|---|---|
| 4.50–5.07 | `/legacy/` (WebKitty barebone) | Upstream-supported, not tested here |
| 5.08–6.69 | `/unsupported.html` | Refused: no public browser chain in these sources |
| 6.70–11.52 | `/legacy/` (WebKitty barebone) | Upstream-supported, not tested here |
| 12.00–13.50 | `/afterglow/` | Upstream-supported, not tested here |
| **13.52** | **`/relapse/`** | **Verified on the local console** |
| 13.53–13.99 | `/unsupported.html` | Refused |
| 14.00–14.02 | `/afterglow/` | Upstream-supported, not tested here |
| > 14.02 | `/unsupported.html` | Refused |

The browser UA is parsed for both `PlayStation 4 13.52` and
`PlayStation 4/14.02` forms. On a restored tab, entry pages are re-routed
through `/` so a page saved for one firmware cannot run on another.

The **slopkit payload is 13.52-only**. It is compiled against 13.52 kernel
offsets. On every other firmware the browser chain can still install GoldHEN,
but `slopvisor setup`, `kit`, `capture` and `pair` refuse to load this ELF.
Screenshot, virtual-pad and FTP support for another firmware needs that
firmware's offsets first; they are not portable. The full porting checklist is
in [`slopbreak/docs/firmware.md`](slopbreak/docs/firmware.md).

---

## 3. Boot path

`slopvisor watch` is the service path. The loop is deliberately small:

1. Read DDP status. If the console is offline, sleep `poll_seconds` (0.25 s)
   and retry.
2. If the console is in standby and `wake_from_standby` is enabled, send the
   wake packet.
3. Probe only GoldHEN FTP (`2121`). If it is open, the console is already
   jailbroken; do nothing.
4. Otherwise wait `boot_settle_seconds` (0.3 s), then drive the XMB:
   - select the profile with Enter (`select_user_key`); if DDP login is refused
     because the Welcome screen is up, send a raw PS packet on the open control
     socket (no login), then retry the same Enter. PS is not sent during boot:
     doing that early lets auto-login finish before Enter, which opens SSPI;
   - wait `select_user_wait_seconds` for the home screen, then wait
     `nav_settle_seconds` for the strip;
   - step Right **once** to `NPXS20102` and press X;
   - if DDP reports a different foreground app, the fallback repeats the one
     Right step. The package has no left movement and no Circle in the normal
     or fallback path.
5. Wait briefly for the browser to request the host page (`page_requested_at`).
   A restored page can come from AppCache without any HTTP request, so a
   missing request alone is not treated as a failed navigation; the jail probe
   is the real success signal.
6. For 13.52, `press_keys` is empty: `relapse/index.html` starts `jb.js` on
   load, so no extra button press is needed.
7. Poll FTP every 250 ms until `jail_timeout_seconds` expires.
8. On success, press PS to leave the browser and return to the home screen.

The host routes `/` by firmware:

- `/relapse/` serves the proven 13.52 page;
- `/afterglow/` serves a no-countdown boot page that redirects to
  `jb.html?afterglow=run&mode=goldhen`;
- `/legacy/` serves the WebKitty barebone tree;
- anything else gets an explicit unsupported page.

### AppCache

The HTTP handler is not a plain static server. For any `.appcache` request it:

- resolves the manifest relative to the requested directory, refusing `..`;
- reads every `CACHE:` entry (not `NETWORK:` / `FALLBACK:`);
- hashes each asset's bytes plus `goldhen.bin`;
- injects `# bundle <sha256>` and `# payload <sha256>` into the body;
- returns `200` with `Content-Type: text/cache-manifest`, no
  `Last-Modified`, and no conditional `304` path;
- adds `Cache-Control: no-cache, no-store, must-revalidate`.

Static assets also strip `If-Modified-Since`, `If-None-Match`, `If-Range` and
`Range`, because the PS4 AppCache requires real `200` responses for every
cached entry.

### System notification

After a successful chain, `relapse/jb.js` writes a real PS4 notification to
`/dev/notification0`, the same interface the old WebKitty chain used:

- `open("/dev/notification0", O_WRONLY, 0)` through the libkernel syscall
  table (`open` is syscall 5; it is optional and never fails the jailbreak);
- a zeroed 3,117-byte notification request, with `target_id = -1`, the system
  icon, and `slopbreak loaded` at the message offset;
- one `write`, then `close`.

The result is a top-left system notification, not a browser banner, when it
lands before the browser closes. GoldHEN sends its own notification first; its
message is baked into the private payload, so the project adds ours rather than
editing theirs. Since PS is sent immediately when GoldHEN answers, the second
toast is best-effort: there is no notification hold. The page title and the
terminal page are `slopbreak`, not `ps4-autojb`.

### Browser start page and the raw13g restore

Changing only `endhistory.txt` is not enough on 13.52. The browser also
restores the last URL from three SQLite files in the same profile directory:

```text
/user/home/<profile>/webbrowser/endhistory.txt
/user/home/<profile>/webbrowser/webbrowser_history.db
/user/home/<profile>/webbrowser/webbrowser_bookmark.db
/user/home/<profile>/webbrowser/webbrowser_frequency.db
```

`autojb.point_browser_at_host()` discovers the profile, closes `NPXS20102`,
rewrites every `raw13g.github.io` row and the newest history/bookmark row to
the local URL, uploads each file, and reads it back. Each original is kept on
the console with a `.pre_slopchain_<timestamp>` suffix. `slopvisor setup` calls
this after slopkit is ready, then relaunches the browser once.

The local URL is the host's LAN address, not a hostname: for the verified
console it is `http://192.168.0.7:8000/`. The root router sends 13.52 to
`/relapse/`; its `cache.appcache` was checked live with a conditional request
and returned `HTTP/1.0 200 OK`, `Content-Type: text/cache-manifest`, with the
injected `# bundle` and `# payload` hashes. The browser therefore has a local
page it can serve from AppCache on later boots.

---

## 4. Browser tile patch

`slopbreak/autojb.py` patches the browser tile over GoldHEN FTP:

- database: `/system_data/priv/appmeta/...` (the `app.db` discovered by
  `ftp_get_db`);
- tile: `NPXS20102`;
- icon directory: `/system_ex/app/NPXS20102/sce_sys`;
- icons: `icon0.png` (512×512 RGBA) and `icon0_4k.png` (660×660 RGB).

The database patch finds every `tbl_appbrowse%` table and changes only
`titleName` and `sortPriority` (plus `visible` / `parentFolderId` /
`positionInFolder` when the browser has to be moved into the root strip).
The target is `titleName = "Enable GoldHEN"`, third visible tile, with a
strict integer gap around it. If there is no gap, the tiles after the browser
are shifted by the smallest amount while preserving their relative order.

The operation is idempotent: if the browser is already third, named, and has a
gap, nothing is written. Before replacing `app.db`, the old file is uploaded
to the console as `app.db.pre_slot3_<timestamp>` and verified byte-for-byte
after the new file is written. Icons are backed up and verified by SHA-256 the
same way. The patch is applied during `setup` **before** slopkit/pairing and a
failure is reported without aborting the rest of setup.

Observed result on the PS4 Slim: the browser tile is at the third
position, titled `Enable GoldHEN`, with the custom gold `GoldHEN` icon. The
screenshot is at `runs/pairing-screen.png`.

---

## 5. Pairing and the Add Device code

Pairing needs only the console account credential and GoldHEN FTP; it does
not need slopkit.

1. **Credential harvest.** If a credential already exists, `do_pair` tries it.
   A registered console accepts it and the command exits `0`.
2. **Firmware read without a credential.** `console_firmware()` first tries
   authenticated DDP, then falls back to unauthenticated DDP `search()`. This
   matters before the first pairing: without it, a fresh 13.52 install looked
   like "unknown firmware" and skipped the screenshot path.
3. **13.52 screenshot/OCR.** If login is refused, `pair()`:
   - connects the virtual pad and captures the TV with SHARE;
   - crops the PIN region and runs Tesseract with a digits-only whitelist;
   - picks an 8-digit candidate;
   - if the code is not on screen, calls `open_add_device()` to walk
     Settings > Mobile App Connection Settings > Add Device, captures again,
     and OCRs again;
   - submits the code with `do_pair`.
4. **Other firmwares.** Screenshot/pad OCR is refused because slopkit has
   13.52 offsets only. `pair()` prompts for the 8-digit TV code instead.
   `--no-auto` disables both screenshotting and prompting.

The production CLI re-execs itself into `slopchain/.venv/bin/python` before
importing any project module, so a plain `python3 slopvisor.py ...` still has
`pyps4_2ndscreen`, Pillow and Tesseract available.

The Add Device walker is intentionally a separate, best-effort step. It uses
the same virtual pad and assumes the English XMB layout; if it cannot find the
code, the command falls back to the typed PIN prompt. It is not allowed to
break the rest of setup.

---

## 6. slopkit injection

slopkit is the console-side payload (`slopkit/payload/slopvisor.elf`,
`profile=full`, live build `b00054`/`b00055` depending on the staged copy).
The bridge:

1. checks port 9103; if it already answers, does nothing;
2. refuses to stage or send the ELF unless the console is 13.52;
3. uploads it to `/data/payloads/slopvisor.elf` and
   `/user/data/payloads/slopvisor.elf` (GoldHEN AutoRun);
4. sends it **once** to GoldHEN BinLoader on 9090, without a prior empty
   connection;
5. waits for 9103 and reports the build/pid.

After a successful jailbreak, `watch` re-stages the payload so the next cold
boot has it available before the exploit runs.

---

## 7. Verification and timing

### Automated tests

`slopchain/slopbreak/tests/` currently has 26 tests:

- 14 router/host tests: firmware parsing, every route range, unsupported
  ranges, restored-tab re-routing, MIME types, AppCache hashing and no-304
  behavior, status JSON, and the 13.52-only kit gate;
- 2 kit-gate tests;
- 10 pairing/tile tests: non-13.52 PIN prompt behavior, `--no-auto`, invalid
  PIN rejection before login, rename-in-place, move-to-slot-3, icon
  upload/database verification, browser start-page rewriting, and the
  right-only navigation/fallback path.

Command:

```bash
cd slopchain/slopbreak
../.venv/bin/python -m unittest discover -s tests -v
```

Latest result: **26 tests, OK**. `python3 slopvisor.py status` also passes
after the venv re-exec change.

### Setup

`.venv/bin/python slopvisor.py setup --no-auto` completed in **5.00 s** on
13.52 with:

```text
browser icons already up to date
browser tile: already patched
slopkit already live: slopvisor-b00054 (pid 46)
firmware: 13.52
setup complete: GoldHEN + browser tile + slopkit + pairing
```

The same command under the system Python previously failed on a missing
`pyps4_2ndscreen`; the CLI now re-execs the project venv automatically.

### Cold-boot timing

A full restart on 2026-12-02 produced this log:

```text
01:37:04 INFO    console 192.168.0.2: 200 / None
01:37:09 INFO    picking the user and walking to the browser tile (NPXS20102)
01:37:10 INFO    selecting the user at the login screen
01:37:22 INFO    home screen: left x37, right x2, X
01:37:33 WARNING host page not requested within 8.0s; continuing
01:37:33 INFO    attempt 1/3: pressing  on the page
01:37:54 INFO    jailbreak is up (port 2121 open) in 49s
```

That is **detection -> FTP in 49 s**, over the 45 s target. The breakdown was
5 s boot settle, 5 s user wait, ~8 s of XMB key latency and `nav_left=37`, an
8 s cache fallback wait, and ~20 s for the browser chain.

After trimming, a second full cold boot on 2026-12-02 measured **38 s** from
detection to FTP:

```text
01:52:16 detection
01:52:18 control port open
01:52:54 FTP open
```

A later full cold boot on 2026-12-02, including a restored folder, measured
**35 s** from detection to FTP:

```text
02:34:50 console 200
02:35:04 host page requested after 3.21s
02:35:25 jailbreak is up (port 2121 open) in 35s
```

The latest full run on 2026-12-02 measured **31 s** with the current right-only
path, login-refusal raw-PS fallback, and no notification hold:

```text
04:27:23 console 192.168.0.2: 200 / None
04:27:24 selecting the user at the login screen
04:27:29 home screen: right x1, X
04:27:53 jailbreak is up (port 2121 open) in 31s
04:27:53 leaving the browser (PS)
04:27:53 key ps
```

The page was served from AppCache, so there was no HTTP GET line. The 31 s
breakdown is roughly 0.3 s boot settle, 0.3 s profile wait, 0.9 s navigation
settle, a few seconds of DDP key/login latency, and about 23 s for the browser
chain. PS is sent the instant GoldHEN answers; the pad cleanup happens after
PS and cannot delay it. The fallback has no left movement
(`nav_fallback_left=0`, `nav_fallback_right=1`). The sub-30 target is close but
**not consistently proven**: this run was 1 s over. Do not claim sub-30 until
it is measured repeatedly on a cold boot.

### Pairing

- Live Add Device code was captured by the virtual pad + SHARE screenshot,
  OCR'd, and accepted by `pair --pin` (exit `0`).
- After registration, `pair --no-auto` exits `0` using the harvested
  credential without a PIN.
- The temporary no-credential path exercised the 13.52 firmware read over DDP
  and the credential-harvest fast path; the screenshot/OCR branch is covered
  by the live capture above and the non-13.52 tests, but a full no-credential
  automatic run still needs a console with the device removed.

---

## 8. Reproducing it

```bash
git clone https://github.com/shitastical/slopchain.git
cd slopchain
sudo apt install tesseract-ocr
python3 -m venv .venv
. .venv/bin/activate
pip install -r requirements.txt
cp slopbreak/config.example.toml slopbreak/config.toml
# leave console.host empty; discovery finds the console
python3 slopvisor.py setup
python3 slopvisor.py watch
```

`setup` writes `http://<LAN-IP>:8000/` into the browser's restored start page
(history, bookmarks, frequency DB, and `endhistory.txt`) while the browser is
closed. No manual first open is required. After a reboot the browser restores
that local page and `watch` serves the cached no-UI page on every boot.

Systemd unit: `systemd/slopvisor.service` (runs `slopvisor.py watch`).

---

## 9. Limitations and open work

- **5.08–6.69** has no public browser chain in these sources and is refused.
- **Sub-4.50** is outside the WebKitty matrix and is refused.
- **Non-13.52 slopkit** (pad, screenshots, FTP) needs kernel offsets for that
  firmware; the browser jailbreak still works.
- **Add Device automation** is English-XMB and menu-position dependent. It is
  best-effort and falls back to the typed PIN. A deterministic state-machine
  based on OCR of the current screen is the next robustness step.
- **Afterglow/WebKitty routes** are upstream-supported but not tested on local
  hardware.
- **Cold-boot target** is not yet consistently proven under 30 s; the latest
  complete run was 31 s. The remaining second is boot-dependent (mainly the
  DDP login/key gap and chain variance), not a fixed config value. The current
  0.3 s boot/profile waits and 0.25 s poll are the accepted speed/stability
  balance; the next step is repeated cold boots, not another blind trim.
- **GoldHEN's own notification** cannot be disabled or renamed through a
  documented config key; it is inside the private payload. `slopbreak` asks the
  page for its own notification, but PS is sent immediately when GoldHEN
  answers, so that second toast is best-effort and may be cut off.
- The PS4 browser can serve the restored page from AppCache without an HTTP
  GET. The GET wait is therefore an optimization, not a correctness
  dependency; `settle_seconds` remains a fallback. A missing GET alone does not
  trigger the navigation fallback.
- Browser start-page priming depends on the profile layout under
  `/user/home/<profile>/webbrowser/`; a console with a different layout still
  needs one manual open.

---

## 10. Security notes

- `slopbreak/credentials.json` is a bearer token for the console's
  remote-control service. It is gitignored and must stay that way.
- The host is LAN-only by default (`0.0.0.0:8000`) and does not expose an
  authenticated control API. Do not port-forward it.
- The browser tile patch writes only tile metadata and two icon files. The
  original database is backed up on the console and locally before a write.
- The service never opens a bare connection to 9090. Any tooling added later
  must preserve that rule.
