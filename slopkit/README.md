# ps4-slopvisor

Private, local-network MCP server for a jailbroken PS4. It gives an AI agent
hands and eyes on the console: launch, kill, install, uninstall, read logs,
upload files, inject real controller input, and take screenshots. It is not
tied to Animal Crossing; that port is just the first workload.

> **Private by default.** Local mode has no cloud service, no telemetry, no
> remote repository and no authentication. Run it only on a trusted LAN. Do not
> expose port 9103 or GoldHEN's FTP port to the internet. The optional shared
> build uses a cloud control plane; the cloud link forwards only the
> grant-gated service, never FTP or klog. See [Cloud plane](docs/CLOUD.md)
> before distributing it.

## Documentation

- [Architecture](docs/ARCHITECTURE.md): process model, components, data paths,
  design rules.
- [Cloud plane](docs/CLOUD.md): shared build, session keys, SSH link,
  revocation, and what the shared ELF does not contain.
- [Hot reload](docs/RELOAD.md): root cause, descriptor handoff, transactional
  commit/promote/rollback, failure matrix, and residual risks.
- [Field notes](docs/FIELD-NOTES.md): PS4/GoldHEN loader, syscall, credential
  and path findings.
- [Runbook](docs/RUNBOOK.md): install, update, verification, recovery.
- [Protocol](docs/PROTOCOL.md): every command and reply.
- [Changelog](CHANGELOG.md): build history and release verification.
- [Agent guidance](docs/AGENTS.md): safe MCP usage.

## Two builds

The owner build is the full payload: install, uninstall, BGFT, kill by app id,
and hot reload. The shared build is compiled with `SLOPVISOR_PROFILE=shared`,
strips the private handlers and strings, and is meant to run behind the cloud
plane. A shared developer gets only the console operations needed to test a
port: pad, screenshot, launch, kill by title, status, and wait. Every
shared command requires a short-lived grant signed by the cloud server, so a
copied ELF does not work without a live session. The grant check can be patched
by someone who controls the console. A cloud session forwards only the service;
FTP and klog stay on the console's LAN. Shared screenshots use the grant-gated
`SHOTINFO`/`SHOTGET` commands and the fixed photo root, so the VPS never gets a
filesystem path to the console. A developer who is physically on the console's
LAN can still reach GoldHEN FTP if it is enabled; firewall it or keep shared
consoles off that network. See [Cloud plane](docs/CLOUD.md) and the
[security audit](docs/SECURITY_AUDIT.md).

## What you get

- A flat GoldHEN/elfldr payload, `payload/slopvisor.elf`, that auto-starts with
  GoldHEN and stays up until the console powers off. Payload updates can be
  hot-reloaded; the first activation still needs a reboot or one manual start
  from GoldHEN's payload menu.
- A dependency-free Python MCP server (stdio JSON-RPC 2.0) that works with
  Claude Code, opencode, Freebuff, or any MCP client that can spawn a command.
- Granular tools for one-off commands, plus `slopvisor_sequence` for fast chains
  such as install -> launch -> tap -> screenshot.
- BGFT storage installation on current builds (b00042+), loaded and started
  through the sysmodule manager rather than a bare `dlopen`. `INSTALL` does not
  report success until the app metadata (`app.xml`) exists, so a large package
  cannot be returned as installed while it is still unlaunchable. `BGFT`
  initializes the service without touching a title, so readiness can be proven
  before an install.
- Sony's virtual-device API for input, so buttons reach the home screen, system
  dialogs and games, not just one homebrew app.
- Screenshots through the system SHARE shortcut. The local owner build fetches
  them over GoldHEN FTP; a cloud/shared session fetches only the newest image
  under the fixed photo root over the grant-gated service.

## Build numbering

Payload builds use `b000NN`, not semantic versions. `payload/BUILD` holds the
last successful number; `payload/build.sh` increments it only after a clean
link and writes `payload/slopvisor-b000NN.elf` (plus `payload/slopvisor.elf` for
the installer). `b00040` is the declared baseline. `b00055` is the latest local
build; the last hardware-validated owner build is `b00042`. Earlier
version-labeled payloads are historical and are not counted.
`payload/BUILDS.tsv`
records every successful build with its UTC time and SHA-256, so every build
from b00040 is a real incrementing count.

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

1. stages `payload/slopvisor.elf` as `.next` under `/data/payloads/`, verifies
   it, and publishes it; `/data` and `/user/data` are aliases here, so it then
   checks the AutoRun path and only stages a distinct copy if needed;
2. downloads both final paths and compares their SHA-256;
3. adds `/user/data/payloads/slopvisor.elf = 1` under `[AutoRun]` in
   `/data/GoldHEN/payloads.ini`, after backing it up to
   `payloads.ini.bak-ps4-slopvisor`.

If the AutoRun list already contains a slopvisor payload (for example
`slopvisor_9103.elf`), the installer removes that entry, writes the canonical
`/user/data/payloads/slopvisor.elf = 1`, and uploads the new file as
`slopvisor.elf`. The old numeric file is left on disk as a backup but is no
longer started, so two services can never run on the same boot.

It does not use port 9090, does not touch installed games, and never writes
under `/data/acnh`. For the first activation, reboot the PS4 after installation,
or start the payload once from GoldHEN's Payloader LaunchPad. On later boots
GoldHEN starts it automatically through AutoRun. Once a reload-capable build is
live, update it without rebooting:

```bash
PS4_HOST=auto python3 -m ps4_slopvisor reload          # read-only preflight
PS4_HOST=auto python3 -m ps4_slopvisor reload --allow-9090
```

The second command is the only one that uploads and contacts GoldHEN's 9090
loader, and it fails closed unless the old payload's thread exit is verified.

Check it:

```bash
PS4_HOST=auto python3 -m ps4_slopvisor doctor
```

`doctor` checks the service, `pad`/`shot` capabilities, FTP, and the local
payload file. It also extracts the build string from `payload/slopvisor.elf`
and compares it with the live `PING` build. A mismatch fails the `build` check
and exits non-zero: the console is still running an in-memory copy of an older
ELF. Use `ps4-slopvisor reload` when the live payload advertises `reload`;
otherwise start the new payload once from GoldHEN's payload menu or reboot.

`PS4_HOST` is optional and defaults to `auto`: the scan looks for a slopvisor
`PING` reply, GoldHEN's FTP banner (`220 GoldHEN FTP server ...`), or a bound
9103 port alongside GoldHEN's FTP (2121) or klog (3232). The banner is
conclusive even when the payload is wedged and 9103 accepts but never answers,
so the console stays discoverable for a cold boot through 9090. It re-scans
every 60 seconds, and also immediately when a connection fails because the
address changed, so DHCP moves need no config edit. Run the scan directly with
`ps4-slopvisor discover`.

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

### Freebuff

Freebuff reads MCP servers from `~/.agents/mcp.json` when the process starts.
Add the server, then fully quit and reopen Freebuff. A session that was already
running when the file changed keeps the tool list it started with.

```json
{
  "mcpServers": {
    "ps4-slopvisor": {
      "type": "stdio",
      "command": "/usr/bin/python3",
      "args": ["/ABSOLUTE/PATH/ps4-slopvisor/ps4_slopvisor/mcp.py"],
      "env": {
        "PS4_HOST": "auto",
        "SLOPVISOR_PORT": "9103",
        "PS4_FTP_PORT": "2121"
      }
    }
  }
}
```

Use an absolute interpreter path when Freebuff does not inherit your shell
`PATH`. The tools appear as `slopvisor_*`; no `pip install` is needed for the
MCP server itself.

### Any other MCP client

Spawn `python3 /ABSOLUTE/PATH/ps4-slopvisor/ps4_slopvisor/mcp.py` with
the environment (nothing is required; discovery is the default). The process speaks newline-delimited
JSON-RPC 2.0 over stdin/stdout and logs nothing to stdout.

Optional environment:

| Variable | Default | Meaning |
|---|---|---|
| `PS4_HOST` | `auto` | Console address, or `auto` to scan the local `/24` |
| `PS4_SUBNET` | route `/24` | CIDR to scan instead of the local subnet |
| `SLOPVISOR_PORT` | `9103` | Service port |
| `PS4_FTP_PORT` | `2121` | GoldHEN FTP port |
| `PS4_FTP_USER` / `PS4_FTP_PASSWORD` | `anonymous` / empty | FTP credentials |
| `PS4_TIMEOUT` | `20` | Command timeout, seconds |
| `PS4_TRANSFER_TIMEOUT` | `900` | Package upload timeout, seconds |
| `PS4_SCREENSHOT_ROOT` | `/user/av_contents/photo` | Screenshot tree |
| `PS4_SCREENSHOT_SAVE_DIR` | unset | Save every MCP screenshot here |
| `PS4_KLOG_PORT` | `3232` | GoldHEN kernel-log port |
| `PS4_KLOG_TIMEOUT` | `2` | Max seconds per klog read |

The MCP server itself needs no installation. The command-line client is
optional. On Debian/Ubuntu and other systems with PEP 668, system Python refuses
a user-level `pip install`, so use an isolated virtual environment:

```bash
python3 -m venv ~/.local/share/ps4-slopvisor/venv
~/.local/share/ps4-slopvisor/venv/bin/pip install -e /ABSOLUTE/PATH/ps4-slopvisor
~/.local/share/ps4-slopvisor/venv/bin/ps4-slopvisor --host auto doctor
```

Then use
`"command": "/home/USER/.local/share/ps4-slopvisor/venv/bin/ps4-slopvisor",
"args": ["mcp"]` in the MCP config. This is only for the CLI; the direct
`python3 .../mcp.py` entry above is the smaller, dependency-free option.

## Tools

| Tool | What it does |
|---|---|
| `slopvisor_console_info` | Build, uptime, PID, capabilities and local-build match |
| `slopvisor_app_launch` | Launch an installed title |
| `slopvisor_app_kill` | Kill by title id or app id |
| `slopvisor_app_status` | Running state, app id, uptime |
| `slopvisor_app_wait` | Wait for exit/crash/hang, in bounded chunks |
| `slopvisor_package_install` | Upload + install; optional launch and wait |
| `slopvisor_package_uninstall` | Uninstall a title |
| `slopvisor_file_upload` | Upload a file and verify SHA-256 |
| `slopvisor_service_log` | Read the slopvisor service log |
| `slopvisor_kernel_log` | Read the kernel/system log via GoldHEN klog |
| `slopvisor_file_list` | List any console directory over FTP |
| `slopvisor_file_download` | Download any readable console file; text inline |
| `slopvisor_directory_create` | Create a directory, including missing parents |
| `slopvisor_file_move` | Rename or move a file/directory |
| `slopvisor_file_delete` | Delete one file; requires `confirm: true` |
| `slopvisor_directory_remove` | Remove one empty directory; requires `confirm: true` |
| `slopvisor_controller_connect` | Attach and assign the virtual DualShock 4 |
| `slopvisor_controller_disconnect` | Remove it |
| `slopvisor_controller_status` | Handle, user and current mask |
| `slopvisor_controller_tap` | Press a button/chord for a bounded time |
| `slopvisor_controller_set` | Set buttons and stick positions |
| `slopvisor_controller_run` | Hold the current state for 20 ms - 60 s |
| `slopvisor_controller_neutral` | Release everything |
| `slopvisor_screenshot` | Capture and return a PNG image |
| `slopvisor_payload_reload` | Read-only preflight by default; hot-reload with explicit 9090 approval |
| `slopvisor_sequence` | Run up to 50 tool calls in one round trip |

Button names: `cross`, `circle`, `square`, `triangle`, `up`, `down`, `left`,
`right`, `l1`, `r1`, `l2`, `r2`, `l3`, `r3`, `options`, `share`, `ps`,
`touchpad`. Combine with `+` (`l1+cross`) or pass a hex mask (`0x4000`).
Aliases: `x`/`a` = cross, `o`/`b` = circle, `select` = share, `start` = options.

Example sequence:

```json
{
  "steps": [
    {"tool": "slopvisor_package_install", "arguments": {"local_path": "/tmp/game.pkg", "launch": true}},
    {"tool": "slopvisor_controller_tap", "arguments": {"buttons": "cross", "duration_ms": 200}},
    {"tool": "slopvisor_screenshot", "arguments": {"save_to": "runs/after-launch.png"}}
  ]
}
```

## Logs and files

- `slopvisor_service_log` is slopvisor's own ring buffer: launch, install, pad and screenshot
  actions.
- `slopvisor_kernel_log` is the kernel/system stream from GoldHEN on port 3232. It is a
  bounded one-shot read for boot failures, loader errors and crashes.
- `slopvisor_file_list` and `slopvisor_file_download` use FTP. Point `slopvisor_file_download` at an app's log or
  config file to read it inline; pass `save_to` for binaries.
- `slopvisor_directory_create`, `slopvisor_file_move`, `slopvisor_file_delete` and `slopvisor_directory_remove` use FTP for build
  staging and cleanup. Paths are absolute, destructive calls require
  `confirm: true`, and every file tool rejects `/data/acnh` and
  `/user/data/acnh` so a stray agent command cannot touch that tree.

### Virtual pad assignment

`slopvisor_controller_connect` creates a virtual DualShock 4. The console opens its
"Who's using this controller?" screen. The default `assign=true` waits for the
sheet to render, then taps Cross to accept the focused profile. With several
profiles, choose the intended user manually instead. AddDevice returning
`0x803b0006` is
expected: the device exists, and its handle arrives in `/dev/klog` as a
`SCE_MBUS_EVENT_DEVICE_ADDED ... [subType:2]` line. slopvisor recovers that
handle instead of patching SceShellCore. If no handle arrives, `slopvisor_service_log` shows
the attempt, and the next connect is delayed so orphaned virtual pads cannot
pile up.

### Stale payload

The payload runs from memory. Uploading a new ELF replaces the file but not the
running process, so `PING` can keep answering with the old build. If `doctor`
reports `build: live ... != local ...`, or `slopvisor_console_info` returns
`"build_matches_local": false`, first run `ps4-slopvisor reload` without
`--allow-9090`. It checks the local ELF and the live `reload` capability without
uploading anything. With explicit approval, `--allow-9090` activates the
candidate in memory, waits for its token-tagged claim, sends `COMMIT`, stages and
verifies both disk copies, then sends `PROMOTE`. No final copy is changed until
the candidate answers. If it never claims the listener, the host re-injects the
verified last-good build automatically; if it claims but hangs, the host does
not overwrite it and tells you manual recovery is required. The host never
health-checks 9090 with a bare connection: GoldHEN's BinLoader treats an empty
connection as a failed payload. Every 9090 contact is an actual ELF send. If the
live build predates `RELOAD`, use GoldHEN's payload menu or reboot for that one
activation. `/data/slopvisor-boot.txt` is rewritten on each real start; compare
its timestamp with the ELF's upload time, and check the start line in
`/user/data/slopvisor/service.log`.

## Stability

The console side is deliberately conservative:

- **No background threads.** The flat libc has stub pthreads, so all input is
  sent on the command thread while an action is running. There is no keepalive
  thread to die silently or race the command handler.
- **No libkernel thread entry points.** `LAUNCHT` always calls LNC directly. A
  0.3.0 experiment resolved `libkernel_web`'s real `scePthreadCreate` and
  crashed the GoldHEN host at `rip=0`; 0.3.1 removed the resolver, and the
  legacy `thread` token is ignored.
- **Bounded waits.** `WAIT` is capped at 10 seconds per protocol call by the
  host, which repeats it until the requested timeout. Screenshots and input are
  not blocked for minutes by one call.
- **Bounded input.** Tap holds are 20 ms - 10 s; `PAD RUN` is 20 ms - 60 s.
  Every loop has a deadline and always releases the buttons.
- **No guessed screenshot syscall.** `SHOT` uses the system SHARE shortcut.
  Calling an undocumented VSH export with a guessed prototype could take down
  the host process.
- **No shell patches.** The virtual pad is created through Sony's VDA. If the
  assignment screen is pending, slopvisor waits for the klog handle; it does
  not patch SceShellCore or another system process.
- **Clean teardown.** `QUIT` deletes the virtual pad and restores the saved
  authid/caps before parking. `RELOAD` deletes the pad and hands the live
  listening socket to the replacement before ending its own thread with
  `thr_exit`; it never closes the port, so the replacement does not need
  `bind()` (the call that fails EPERM in GoldHEN's host process) and never
  calls `exit()` inside that process. Marker, claim, state, and last-good files
  are atomic. If the marker or state cannot be written, the old generation
  aborts the reload and keeps serving instead of exiting into a failed bind.
  It deliberately keeps the raised authid/caps for the replacement ELF; a
  reboot is the only full credential restore after a hot reload. The host will
  not contact 9090 without matching exit evidence, never opens an empty
  connection just to test 9090, and never changes the final payload copies
  until the candidate answers and commits.
- **Serialized commands.** The service handles one connection at a time. That
  is intentional: there is no shared-state race between pad injection and a
  long install. Do not expect concurrent tool calls.
- **Host-side errors are contained.** Every MCP tool catches its own exception;
  a bad path or an unreachable console returns `isError` instead of
  terminating the server. Local owner file tools still need FTP; a cloud
  session has no FTP client and uses the service screenshot pair instead.
- **Destructive tools are explicit.** Delete is file-only and rmdir is
  empty-directory-only; both need `confirm: true`. The ACNH tree is denied in
  the shared path guard used by upload, install, list, download, mkdir, move,
  delete and rmdir.

No software can guarantee that an arbitrary homebrew title will not crash the
console; that is outside this layer's control. The goal here is that slopvisor
itself does not add a new freeze path.

## Credits

- `ps4-kit` by [IHaiDeeZ](https://github.com/IHaiDeeZ) for the SDK and runtime
  objects this payload builds against.
- `slopvisor` by [shitastical](https://github.com/shitastical) for the original
  payload implementation and service protocol.

## Limitations

- Input and screenshots target firmware 13.52. The latest locally built
  payload is **b00055**; the last hardware-validated owner build is **b00042**
  (`slopvisor-b00042`). The MCP package reports the payload build it reaches,
  not a package version. Build numbers are the only payload identifiers.
  b00040 was the declared baseline; b00042 starts libSceBgft through the
  sysmodule manager and adds the `BGFT` readiness probe. The 0.2.8 descriptor
  handoff was live-tested
  (`0.2.8 -> 0.2.9-test -> 0.2.8`, same pid and descriptor, `doctor` 6/6). The
  transactional reload is locally built and unit-tested. The b00055 owner
  payload and the b00055 shared build are locally built and unit-tested. The
  grant gate and cloud screenshot path are not hardware-validated. The b00042 BGFT probe and install path are built and
  unit-tested; their first live use is the ACNH install. 0.4.0 and b00041 both
  crashed inside BGFT init, so neither can act as a reload source: b00042 needs
  one 9090 send or one manual payload-menu start. A reboot is also the only full credential restore after a hot reload.
- Automatic fallback is deliberately limited. A candidate that never claims
  the listener is replaced by verified last-good. A candidate that claims but
  hangs is not overwritten; the host reports manual recovery. Failures after
  activation are reported as `ReloadError` with the observed partial state.
- 0.2.4's klog polling and AddDevice latch remain in 0.3.0. `doctor` and
  `slopvisor_console_info` report a live/local build mismatch instead of trusting an old
  in-memory build. The 0.1.0 and 0.2.1 payloads plus
  `/data/GoldHEN/payloads.ini.bak-ps4-slopvisor` remain on the console; the
  previous 0.2.3 ELF is saved locally at `/tmp/slopvisor-0.2.3.elf` and the
  0.2.2 ELF at `/tmp/slopvisor-0.2.2-remote.elf`.
- Screenshot capture depends on the console's SHARE shortcut. If a game or
  system setting changes it, `SHOT` will not produce a file. The host returns a
  clear error rather than hanging.
- The virtual pad is created unassigned. The PS4 opens its "Who's using this
  controller?" screen; accept it on the console or let the default assignment
  tap press Cross. Until then, pad and screenshot calls fail with a clear
  error. Use `assign=false` if a game is already running and no prompt is
  expected, because the assignment tap is a real Cross press.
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
`payload/README.md`, `docs/ARCHITECTURE.md`, `docs/RELOAD.md`,
`docs/FIELD-NOTES.md`, and `docs/RUNBOOK.md`.
