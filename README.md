# ps4-slopvisor

Private, local-network MCP server for a jailbroken PS4. It gives an AI agent
hands and eyes on the console: launch, kill, install, uninstall, read logs,
upload files, inject real controller input, and take screenshots. It is not
tied to Animal Crossing; that port is just the first workload.

> **Private by default.** There is no cloud service, no telemetry, no remote
> repository and no authentication. Run it only on a trusted LAN. Do not expose
> port 9103 or GoldHEN's FTP port to the internet.

## What you get

- A flat GoldHEN/elfldr payload, `payload/slopvisor.elf`, that auto-starts with
  GoldHEN and stays up until the console powers off.
- A dependency-free Python MCP server (stdio JSON-RPC 2.0) that works with
  Claude Code, opencode, Freebuff, or any MCP client that can spawn a command.
- Granular tools for one-off commands, plus `ps4_sequence` for fast chains such
  as install -> launch -> tap -> screenshot.
- Sony's virtual-device API for input, so buttons reach the home screen, system
  dialogs and games, not just one homebrew app.
- Screenshots through the system SHARE shortcut, fetched over GoldHEN FTP.

## Requirements

- PS4 with GoldHEN **2.4b18.10 or newer** running (required for ELF AutoRun),
  with FTP enabled (default port **2121**).
- The console and the machine running the MCP server on the same trusted LAN.
- Python **3.10+** on the MCP machine. No packages are required; everything
  uses the standard library.
- Console service port **9103** free. The payload does not fall back to another
  port, so a stale service on 9103 fails loudly instead of answering on 9100.

## Install on the console

```bash
python3 tools/install.py --host auto --dry-run
python3 tools/install.py --host auto
```

The installer:

1. creates `/data/payloads/` if it is missing, then uploads
   `payload/slopvisor.elf` there;
2. downloads it again and compares its SHA-256;
3. adds `/user/data/payloads/slopvisor.elf = 1` under `[AutoRun]` in
   `/data/GoldHEN/payloads.ini`, after backing it up to
   `payloads.ini.bak-ps4-slopvisor`.

If the AutoRun list already contains a slopvisor payload (for example
`slopvisor_9103.elf`), the installer removes that entry, writes the canonical
`/user/data/payloads/slopvisor.elf = 1`, and uploads the new file as
`slopvisor.elf`. The old numeric file is left on disk as a backup but is no
longer started, so two services can never run on the same boot.

It does not use port 9090, does not touch installed games, and never writes
under `/data/acnh`. Reboot the PS4 after installation, or start the payload
once from GoldHEN's Payloader LaunchPad. On later boots GoldHEN starts it
automatically through AutoRun.

Check it:

```bash
PS4_HOST=auto python3 -m ps4_slopvisor doctor
```

`doctor` checks the service, `pad`/`shot` capabilities, FTP, and the local
payload file. If the console has an older payload, `CAPS` will not include
`pad` or `shot`; deploy the new ELF.

`PS4_HOST=auto` scans the local IPv4 `/24` for the service on 9103 plus
GoldHEN's FTP (2121) or klog (3232) port, then verifies with `PING` when the
service answers. It re-scans every 60 seconds while the MCP server is running,
so a DHCP address change does not require editing the config. You can run the
scan directly with `ps4-slopvisor discover`.

## MCP setup

The server is stdio-based, so no port needs to be opened on the MCP machine.
Use the absolute path to this checkout.

### Claude Desktop / Claude Code

```json
{
  "mcpServers": {
    "ps4": {
      "command": "python3",
      "args": ["/ABSOLUTE/PATH/ps4-slopvisor/ps4_slopvisor/mcp.py"],
      "env": { "PS4_HOST": "auto" }
    }
  }
}
```

### opencode

```json
{
  "mcp": {
    "ps4": {
      "type": "local",
      "command": ["python3", "/ABSOLUTE/PATH/ps4-slopvisor/ps4_slopvisor/mcp.py"],
      "environment": { "PS4_HOST": "auto" },
      "enabled": true
    }
  }
}
```

### Any other MCP client

Spawn `python3 /ABSOLUTE/PATH/ps4-slopvisor/ps4_slopvisor/mcp.py` with
`PS4_HOST` set in its environment. The process speaks newline-delimited
JSON-RPC 2.0 over stdin/stdout and logs nothing to stdout.

Optional environment:

| Variable | Default | Meaning |
|---|---|---|
| `PS4_HOST` | required | Console address, or `auto` to scan the local `/24` |
| `SLOPVISOR_PORT` | `9103` | Service port |
| `PS4_FTP_PORT` | `2121` | GoldHEN FTP port |
| `PS4_FTP_USER` / `PS4_FTP_PASSWORD` | `anonymous` / empty | FTP credentials |
| `PS4_TIMEOUT` | `20` | Command timeout, seconds |
| `PS4_TRANSFER_TIMEOUT` | `900` | Package upload timeout, seconds |
| `PS4_SCREENSHOT_ROOT` | `/user/av_contents/photo` | Screenshot tree |
| `PS4_SCREENSHOT_SAVE_DIR` | unset | Save every MCP screenshot here |
| `PS4_KLOG_PORT` | `3232` | GoldHEN kernel-log port |
| `PS4_KLOG_TIMEOUT` | `2` | Max seconds per klog read |

You can also install the command:

```bash
python3 -m pip install -e .
ps4-slopvisor --host auto doctor
```

Then use `"command": "ps4-slopvisor", "args": ["mcp"]` in the MCP config.

## Tools

| Tool | What it does |
|---|---|
| `ps4_info` | Build, uptime, PID and capabilities |
| `ps4_launch` | Launch an installed title |
| `ps4_kill` | Kill by title id or app id |
| `ps4_status` | Running state, app id, uptime |
| `ps4_wait` | Wait for exit/crash/hang, in bounded chunks |
| `ps4_install` | Upload + install; optional launch and wait |
| `ps4_uninstall` | Uninstall a title |
| `ps4_upload` | Upload a file and verify SHA-256 |
| `ps4_logs` | Read the slopvisor service log |
| `ps4_klog` | Read the kernel/system log via GoldHEN klog |
| `ps4_list` | List any console directory over FTP |
| `ps4_download` | Download any readable console file; text inline |
| `ps4_mkdir` | Create a directory, including missing parents |
| `ps4_move` | Rename or move a file/directory |
| `ps4_delete` | Delete one file; requires `confirm: true` |
| `ps4_rmdir` | Remove one empty directory; requires `confirm: true` |
| `ps4_pad_connect` | Attach and assign the virtual DualShock 4 |
| `ps4_pad_disconnect` | Remove it |
| `ps4_pad_status` | Handle, user and current mask |
| `ps4_pad_tap` | Press a button/chord for a bounded time |
| `ps4_pad_set` | Set buttons and stick positions |
| `ps4_pad_run` | Hold the current state for 20 ms - 60 s |
| `ps4_pad_neutral` | Release everything |
| `ps4_screenshot` | Capture and return a PNG image |
| `ps4_sequence` | Run up to 50 tool calls in one round trip |

Button names: `cross`, `circle`, `square`, `triangle`, `up`, `down`, `left`,
`right`, `l1`, `r1`, `l2`, `r2`, `l3`, `r3`, `options`, `share`, `ps`,
`touchpad`. Combine with `+` (`l1+cross`) or pass a hex mask (`0x4000`).
Aliases: `x`/`a` = cross, `o`/`b` = circle, `select` = share, `start` = options.

Example sequence:

```json
{
  "steps": [
    {"tool": "ps4_install", "arguments": {"local_path": "/tmp/game.pkg", "launch": true}},
    {"tool": "ps4_pad_tap", "arguments": {"buttons": "cross", "duration_ms": 200}},
    {"tool": "ps4_screenshot", "arguments": {"save_to": "runs/after-launch.png"}}
  ]
}
```

## Logs and files

- `ps4_logs` is slopvisor's own ring buffer: launch, install, pad and screenshot
  actions.
- `ps4_klog` is the kernel/system stream from GoldHEN on port 3232. It is a
  bounded one-shot read for boot failures, loader errors and crashes.
- `ps4_list` and `ps4_download` use FTP. Point `ps4_download` at an app's log or
  config file to read it inline; pass `save_to` for binaries.
- `ps4_mkdir`, `ps4_move`, `ps4_delete` and `ps4_rmdir` use FTP for build
  staging and cleanup. Paths are absolute, destructive calls require
  `confirm: true`, and every file tool rejects `/data/acnh` and
  `/user/data/acnh` so a stray agent command cannot touch that tree.

## Stability

The console side is deliberately conservative:

- **No background threads.** The flat libc has stub pthreads, so all input is
  sent on the command thread while an action is running. There is no keepalive
  thread to die silently or race the command handler.
- **Bounded waits.** `WAIT` is capped at 10 seconds per protocol call by the
  host, which repeats it until the requested timeout. Screenshots and input are
  not blocked for minutes by one call.
- **Bounded input.** Tap holds are 20 ms - 10 s; `PAD RUN` is 20 ms - 60 s.
  Every loop has a deadline and always releases the buttons.
- **No guessed screenshot syscall.** `SHOT` uses the system SHARE shortcut.
  Calling an undocumented VSH export with a guessed prototype could take down
  the host process.
- **Clean teardown.** `QUIT` deletes the virtual pad and restores the saved
  authid/caps before parking. The payload never calls `exit()` inside GoldHEN's
  host process.
- **Serialized commands.** The service handles one connection at a time. That
  is intentional: there is no shared-state race between pad injection and a
  long install. Do not expect concurrent tool calls.
- **Host-side errors are contained.** Every MCP tool catches its own exception;
  a bad path, unreachable console, or missing FTP returns `isError` instead of
  terminating the server.
- **Destructive tools are explicit.** Delete is file-only and rmdir is
  empty-directory-only; both need `confirm: true`. The ACNH tree is denied in
  the shared path guard used by upload, install, list, download, mkdir, move,
  delete and rmdir.

No software can guarantee that an arbitrary homebrew title will not crash the
console; that is outside this layer's control. The goal here is that slopvisor
itself does not add a new freeze path.

## Limitations

- Input and screenshots were added against firmware 10.01 and are **not yet
  hardware-verified on this console**. The 0.2.1 payload is installed at
  `/data/payloads/slopvisor.elf` with AutoRun migrated to it, but the live 9103
  process is the previous 0.2.0 build until the next reboot. The old 0.1.0 ELF
  and `/data/GoldHEN/payloads.ini.bak-ps4-slopvisor` are retained for rollback.
- Screenshot capture depends on the console's SHARE shortcut. If a game or
  system setting changes it, `SHOT` will not produce a file. The host returns a
  clear error rather than hanging.
- The virtual pad is unassigned until `ps4_pad_connect` taps Cross at the
  "Who's using this controller?" prompt. `ps4_pad_connect` does that by default;
  use `assign=false` if a game is already running and no prompt is expected,
  because the assignment tap is a real Cross press.
- There is no authentication. Keep the LAN trusted.
- There is no arbitrary shell/reboot tool. System access is through package
  lifecycle, pad input, screenshots, klog, and FTP file operations.
- No video, audio, framebuffer or kernel-debugger access yet.

## Development

```bash
python3 -m unittest discover -s tests -v
```

Payload rebuild:

```bash
PS4_PAYLOAD_SDK=/path/to/ps4-payload-sdk SLOPVISOR_PORT=9103 payload/build.sh
```

The build must end with zero undefined symbols and zero relocations. See
`payload/README.md` and `docs/PROTOCOL.md`.
