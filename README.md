# slopchain

One complete package to fuck Sony. Remember when they added a timer to all of the games that we bought digitally, lied about it, and called it an accident? Remember how a couple months after that they announced they are killing physical games? I remember. This is for the other people who remember.

- **slopbreak** — finds the console, walks the XMB, runs the exploit page, and
  waits for GoldHEN (`slopbreak/autojb.py`).
- **slopkit** — the payload service, virtual controller, screenshots, FTP,
  installs and MCP server (`slopkit/ps4_slopvisor`).
- **slopchain** — the bridge: one CLI that discovers the console, jails it,
  loads slopkit on every successful jail, and pairs without the phone app.

This repository is private. The console credential and the local config are
gitignored; do not publish them.

## Layout

```
slopchain.py              the unified CLI
slopbreak/                jailbreak/boot automation (was ps4-autojb)
slopbreak/host/           firmware-routed no-UI exploit hosts
slopkit/                  console kit + payload (was ps4-slopvisor)
slopkit/payload/slopvisor.elf   full-profile payload b00055
systemd/slopchain.service
```

## Install

```bash
sudo apt install tesseract-ocr          # PIN OCR
python3 -m venv .venv
. .venv/bin/activate
pip install -r requirements.txt
cp slopbreak/config.example.toml slopbreak/config.toml
```

The host tree is bundled at `slopbreak/host/` and routed by the PS4 browser's
firmware UA:

- `host/relapse/` — the locally proven 13.52 no-UI Slopkit/Relapse page with
  its kpatch and GoldHEN 2.4b18.12 payload.
- `host/afterglow/` — Afterglow for 12.00-13.50 and 14.00-14.02, including
  its per-firmware patchsets and GoldHEN/ps4-hen payloads.
- `host/legacy/` — WebKitty's barebone tree for 4.50-5.07 and 6.70-11.52.
- `host/unsupported.html` — an explicit refusal for 5.08-6.69, which has no
  public browser chain in these sources.

13.52 stays on Relapse because that path is the one verified on this console;
Afterglow also supports it. `host_page.root` and `host_page.exploit_url` are
still available if you want to point the service at a different host.

## Use

```bash
python3 slopchain.py discover       # find the PS4; no IP needed
python3 slopchain.py setup          # jail, load slopkit, pair if needed
python3 slopchain.py watch          # keep it alive
```

On the console, open `http://<this-machine>:8000/` in the PS4 browser once.
The browser restores that page after a reboot, so this is a one-time step;
`watch` then serves the cached no-UI page on every boot.

`setup` is the one-shot path. `watch` is the service path; it re-jails when the
console reboots and re-stages/reloads slopkit after each successful jail.
`once` performs a single attempt and exits.

Other commands:

```bash
python3 slopchain.py status         # host, ports, payload, config
python3 slopchain.py kit            # stage /data/payloads + start on 9090 (13.52)
python3 slopchain.py capture        # pad + SHARE screenshot, OCR the PIN
python3 slopchain.py ocr shot.png   # OCR an existing screenshot
python3 slopchain.py pair --auto    # credential login, then TV-screen PIN
python3 slopchain.py mcp            # slopkit MCP over stdio (optional LLM)
```

## Discovery

`discover` uses slopkit's DDP search plus GoldHEN/FTP/klog probes. If the
console moves, it is found again without editing the config. `--host` and
`console.host` still override discovery when you want a fixed address.

## The chain

1. **Discover** the console on the LAN.
2. **Jail** with slopbreak if GoldHEN is not already up.
3. **Stage** `slopkit/payload/slopvisor.elf` at `/data/payloads/slopvisor.elf`
   so GoldHEN AutoRun loads it on the next boot. This step is 13.52-only:
   the payload is compiled against 13.52 kernel offsets. On other firmware
   the chain stops after the browser jailbreak/GoldHEN instead of injecting
   a mismatched ELF.
4. **Start it now** through GoldHEN BinLoader on 9090 when that port is open,
   then wait for 9103 (13.52 only). If 9090 is closed the payload starts on
   the next boot.
5. **Pair** by harvesting the existing account credential over FTP. A
   registered console accepts the credential alone. If it refuses, the chain
   attaches the virtual pad, taps SHARE, screenshots the TV, and OCRs the
   8-digit code from Settings > Mobile App Connection Settings > Add Device.

The chain deliberately does not need an LLM. The slopkit MCP server is only
there if you opt into LLM control.

## Payload profile

`slopkit/payload/slopvisor.elf` is build **b00055**, `profile=full`. The full
payload includes the pad, screenshots, FTP, install/launch, BGFT and reload.
The cloud package, cloud build profile and grant/action sources are not part of
this repository.

The payload currently carries **13.52 offsets only**. The browser-side router
can jailbreak the other listed firmwares, but `slopchain setup`, `kit`,
`capture` and `pair` refuse to load this ELF on them. Screenshot, virtual-pad
and FTP support for another firmware needs that firmware's offsets first; do
not expect them to be portable.

## systemd

`systemd/slopchain.service` assumes the repo is at `/opt/slopchain`:

```bash
sudo cp systemd/slopchain.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now slopchain
```

Change `WorkingDirectory` and `ExecStart` if the repo lives elsewhere.

## Secrets

- `slopbreak/config.toml` — local paths, console address, tuning.
- `slopbreak/credentials.json` — the console account credential (mode 600).

The config and credential are gitignored. The host bundle is tracked with its
AGPL/provenance notice. The credential is a bearer token for the console's
remote-control service; treat it like a password.

## History

The old `ps4-autojb` and `ps4-slopvisor` repositories were folded into this one.
Their local working trees and the pre-revert archive are kept outside git;
only the old GitHub repositories are removed.
