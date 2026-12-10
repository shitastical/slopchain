#!/usr/bin/env python3
"""slopvisor - the bridge CLI for the slopchain project.

    slopvisor                   interactive dashboard (same as `tui`)
    slopvisor tui               full-screen setup and console dashboard
    slopvisor discover          find the console on the LAN
    slopvisor setup             jail, install slopkit, pair if needed
    slopvisor watch             keep the jail alive and slopkit loaded
    slopvisor once              one jail attempt, then exit
    slopvisor kit               upload/start slopkit and print its build
    slopvisor capture           screenshot the console and OCR the Add Device PIN
    slopvisor pair --auto       pair, using the TV screen when a PIN is needed
    slopvisor status            host, ports, payload and config state
    slopvisor mcp               run the slopkit MCP server over stdio

slopchain is the whole project. slopbreak is the old ps4-autojb tree; slopkit
is the old ps4-slopvisor tree.
"""

from __future__ import annotations

import argparse
import os
import re
import shutil
import socket
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent
_VENV = ROOT / ".venv"


def _reexec_in_venv() -> None:
    """Run the CLI with the project venv even if the user typed `python3`.

    The console dependencies live in `.venv`; silently running the system
    interpreter made `setup` stop halfway through with a missing
    `pyps4_2ndscreen`.  Re-exec before importing any of the project modules.
    """
    python = _VENV / "bin" / "python"
    try:
        if python.is_file() and Path(sys.prefix).resolve() != _VENV.resolve():
            os.execv(str(python), [str(python), str(Path(__file__).resolve()),
                                    *sys.argv[1:]])
    except OSError:
        pass


_reexec_in_venv()

BREAK_DIR = ROOT / "slopbreak"
KIT_DIR = ROOT / "slopkit"
PAYLOAD = KIT_DIR / "payload" / "slopvisor.elf"
DEFAULT_CONFIG = BREAK_DIR / "config.toml"
RUNS = ROOT / "runs"
KIT_PORT = 9103
# The payload is compiled against this kernel's offsets.  Browser entry and
# GoldHEN are firmware-routed, but the slopkit payload is not portable.
KIT_FIRMWARE = "13.52"

# Both subprojects are plain source trees. Put them on the path once so the
# modules can be imported without installing either package.
for _path in (str(KIT_DIR), str(BREAK_DIR)):
    if _path not in sys.path:
        sys.path.insert(0, _path)


def say(message: str = "") -> None:
    print(message, flush=True)


def fail(message: str) -> "NoReturn":
    raise SystemExit(f"slopvisor: {message}")


def _port_open(host: str, port: int, timeout: float = 0.7) -> bool:
    try:
        with socket.create_connection((host, port), timeout):
            return True
    except OSError:
        return False


def _autojb():
    import autojb  # noqa: PLC0415 - lazy, keeps `discover` fast
    return autojb


def load_config(path: str | Path | None = None):
    autojb = _autojb()
    config_path = Path(path or os.environ.get("SLOPCHAIN_CONFIG", DEFAULT_CONFIG)).expanduser().resolve()
    cfg = autojb.load_config(config_path)
    autojb.load_credentials(cfg, config_path)
    return cfg, config_path, autojb


def discover() -> str:
    """Find the PS4 with slopkit's discovery (SSDP/DDP + GoldHEN probes)."""
    from ps4_slopvisor.discovery import discover_console  # noqa: PLC0415

    found = discover_console()
    if found is None:
        fail("no PS4 found on this LAN; set --host or console.host")
    return found.host


def resolve_host(cfg) -> str:
    if cfg.host:
        return str(cfg.host)
    host = discover()
    cfg.host = host
    return host


def kit_ping(host: str, timeout: float = 3.0) -> dict | None:
    from ps4_slopvisor.client import ServiceClient  # noqa: PLC0415

    try:
        return ServiceClient(host, KIT_PORT, timeout).ping()
    except Exception:
        return None


def upload_payload(host: str) -> list[str]:
    """Stage the payload where GoldHEN AutoRun looks on the next boot."""
    from ps4_slopvisor.client import ConsoleFTP  # noqa: PLC0415

    if not PAYLOAD.is_file():
        fail(f"payload is missing: {PAYLOAD}")
    ftp = ConsoleFTP(host)
    written: list[str] = []
    for directory in ("/data/payloads", "/user/data/payloads"):
        try:
            ftp.ensure_dir(directory)
            remote = f"{directory}/slopvisor.elf"
            ftp.upload(PAYLOAD, remote)
            written.append(remote)
        except Exception as err:  # one of the two paths may not exist
            say(f"  ! could not stage {directory}: {err}")
    if not written:
        raise RuntimeError("could not upload the payload over GoldHEN FTP")
    return written


def console_firmware(cfg, host: str) -> str | None:
    """Read the console's DDP ``system-version`` without probing any port.

    DDP discovery itself is unauthenticated, so this must work before the
    first pairing.  Otherwise a fresh 13.52 install looks like "unknown
    firmware", skips the screenshot path, and asks for a typed PIN.
    """
    version = None
    if getattr(cfg, "credential", ""):
        try:
            from pyps4_2ndscreen.ps4 import Ps4Legacy  # noqa: PLC0415

            ps4 = Ps4Legacy(host, cfg.credential,
                            device_name=cfg.device_name,
                            port=cfg.udp_port)
            try:
                status = ps4.get_status()
            finally:
                try:
                    ps4.close()
                except Exception:
                    pass
            version = (status or {}).get("system-version")
        except Exception as err:
            say(f"  ! credential status failed ({err}); using DDP")

    if version is None:
        try:
            from pyps4_2ndscreen.ddp import search  # noqa: PLC0415

            for device in search(timeout=2):
                if str(device.get("host-ip")) == str(host):
                    version = device.get("system-version")
                    break
        except Exception as err:
            say(f"  ! could not read firmware: {err}")
            return None

    if not version:
        return None
    return _autojb().firmware_from_system_version(version)


def ensure_kit(host: str, *, upload: bool = True, wait: float = 30.0,
               quiet: bool = False, cfg=None) -> dict:
    """Make port 9103 answer. Upload for next boot; send one payload to 9090.

    The ELF is 13.52-only.  Refuse to inject it into another kernel: the
    browser chain can still jailbreak that console, but the screenshot/pad/
    FTP payload needs offsets for its firmware first.
    """
    ping = kit_ping(host)
    if ping:
        if not quiet:
            say("slopkit is already running")
        return ping

    firmware = console_firmware(cfg, host) if cfg is not None else None
    if firmware != KIT_FIRMWARE:
        raise RuntimeError(
            "slopkit payload is built for 13.52 offsets; refusing to load it "
            f"on {firmware or 'unknown firmware'}. The browser jailbreak and "
            "GoldHEN are unaffected; add offsets for this firmware first."
        )

    written: list[str] = []
    if upload:
        try:
            written = upload_payload(host)
            if not quiet:
                say("staged payload: " + ", ".join(written))
        except Exception as err:
            if not quiet:
                say(f"  ! payload staging failed: {err}")

    # EV2 rule: never open a bare connection to 9090 just to test it; an
    # empty connection can kill GoldHEN's BinLoader.  Sending the ELF is the
    # only contact, and it is sent at most once here.  If 9090 is closed the
    # send fails harmlessly and AutoRun loads the staged file next boot.
    try:
        from ps4_slopvisor.client import PayloadLoader  # noqa: PLC0415

        if not quiet:
            say("sending slopkit to GoldHEN BinLoader on 9090 (one send, no probe)")
        PayloadLoader(host).send(PAYLOAD.read_bytes())
    except Exception as err:
        if not quiet:
            say(f"BinLoader send skipped: {err} (AutoRun will load it next boot)")

    deadline = time.monotonic() + wait
    while time.monotonic() < deadline:
        ping = kit_ping(host, 2.0)
        if ping:
            if not quiet:
                say(f"slopkit is up: {ping.get('build')} (pid {ping.get('pid')})")
            return ping
        time.sleep(1.0)
    raise RuntimeError(
        "slopkit did not answer on 9103. If GoldHEN is running, enable BinLoader "
        "(9090) or reboot so AutoRun loads /data/payloads/slopvisor.elf."
    )


def console_for(host: str):
    from ps4_slopvisor.console import Config, Console  # noqa: PLC0415

    return Console(Config(host=host))


def capture(host: str, save_to: str | Path | None = None, cfg=None):
    """Screenshot the console through the virtual pad; returns (path, Screenshot)."""
    ensure_kit(host, quiet=True, cfg=cfg)
    con = console_for(host)
    target = Path(save_to).expanduser() if save_to else (
        RUNS / time.strftime("screen-%Y%m%d-%H%M%S.png"))
    target.parent.mkdir(parents=True, exist_ok=True)
    say("attaching the virtual pad (this may accept 'Who's using this controller?')")
    con.pad_connect(user_id=1, assign=True)
    try:
        shot = con.screenshot(save_to=target)
    finally:
        try:
            con.pad_disconnect()
        except Exception:
            pass
    return target, shot


def open_add_device(host: str, cfg=None) -> None:
    """Drive the XMB to Settings > Mobile App Connection Settings > Add Device.

    Only used after a first screenshot found no code.  The pad is already
    attached by `capture`; leaving it attached avoids the profile cross-tap
    that would cancel an Add Device sheet.
    """
    ensure_kit(host, quiet=True, cfg=cfg)
    con = console_for(host)
    con.pad_connect(user_id=1, assign=True)

    def tap(button: str, pause: float = 0.12) -> None:
        con.pad_tap(button, 40)
        time.sleep(pause)

    say("opening Add Device on the console")
    tap("ps", 0.8)
    tap("circle", 0.4)
    tap("up", 0.4)
    # Clamp to the notifications icon, then walk to Settings (7th icon).
    for _ in range(10):
        tap("left", 0.04)
    for _ in range(7):
        tap("right", 0.18)
    tap("cross", 0.8)
    # Settings remembers its last selection; clamp to the top, then move to
    # Mobile App Connection Settings.  This list includes the GoldHEN entry.
    for _ in range(20):
        tap("up", 0.04)
    for _ in range(12):
        tap("down", 0.12)
    tap("cross", 0.8)
    tap("cross", 1.2)


def _ocr_lines(path: Path, psm: str) -> list[tuple[str, int, int, int, int]]:
    """Return (digits, left, top, width, height) for each OCR line."""
    result = subprocess.run(
        ["tesseract", str(path), "stdout", "--psm", psm,
         "-c", "tessedit_char_whitelist=0123456789", "tsv"],
        capture_output=True, text=True,
    )
    if result.returncode != 0:
        return []
    groups: dict[tuple[str, str, str], list[tuple[str, int, int, int, int]]] = {}
    for row in result.stdout.splitlines()[1:]:
        fields = row.split("\t")
        if len(fields) < 12 or fields[0] != "5":
            continue
        text = "".join(ch for ch in fields[11] if ch.isdigit())
        if not text:
            continue
        try:
            left, top, width, height = map(int, fields[6:10])
        except ValueError:
            continue
        key = (fields[2], fields[3], fields[4])
        groups.setdefault(key, []).append((text, left, top, width, height))

    lines: list[tuple[str, int, int, int, int]] = []
    for words in groups.values():
        words.sort(key=lambda word: word[1])
        digits = "".join(word[0] for word in words)
        left = min(word[1] for word in words)
        top = min(word[2] for word in words)
        right = max(word[1] + word[3] for word in words)
        bottom = max(word[2] + word[4] for word in words)
        lines.append((digits, left, top, right - left, bottom - top))
    return lines


def ocr_pin(image_path: str | Path) -> list[str]:
    """Return exact 8-digit PIN lines that are large enough to be the TV code."""
    if not shutil.which("tesseract"):
        fail("tesseract is not installed (apt install tesseract-ocr)")
    source = Path(image_path)
    if not source.is_file():
        fail(f"no such screenshot: {source}")

    try:
        from PIL import Image  # noqa: PLC0415

        with Image.open(source) as img:
            image_width, image_height = img.size
    except Exception:
        image_width = image_height = 1080

    # The Add Device code is one big line, usually split as 1234 5678. Never
    # slide an 8-digit window through unrelated UI text: a false candidate
    # would make pair --auto try a junk PIN. Require an exact 8-digit line and
    # a glyph height that ordinary browser/menu text cannot reach.
    min_height = max(34, int(image_height * 0.045))
    min_width = max(120, int(image_width * 0.08))
    best: dict[str, int] = {}
    for psm in ("11", "6"):
        for digits, left, top, width, height in _ocr_lines(source, psm):
            if len(digits) != 8 or height < min_height or width < min_width:
                continue
            center = left + width / 2
            centered = abs(center - image_width / 2) <= image_width * 0.30
            score = height + (200 if centered else 0)
            if digits not in best or score > best[digits]:
                best[digits] = score
    return [digits for digits, _ in sorted(best.items(), key=lambda item: -item[1])]


def _ask_pin(firmware: str | None) -> str:
    """Read the 8-digit Add Device code from the person at the terminal.

    Screenshot/OCR needs the 13.52 slopkit payload.  Every other firmware
    (and an unknown firmware) uses this prompt instead of pretending the
    pad and screenshot path is portable.
    """
    if firmware and firmware != KIT_FIRMWARE:
        say(f"firmware {firmware}: screenshot pairing is unavailable "
            f"(slopkit has {KIT_FIRMWARE} offsets only)")
    else:
        say("screenshot pairing is unavailable; enter the code from the TV")
    say("On the PS4: Settings > Mobile App Connection Settings > Add Device")
    for _ in range(3):
        try:
            code = input("8-digit Add Device code: ").strip()
        except EOFError:
            return ""
        if re.fullmatch(r"\d{8}", code):
            return code
        say("that is not exactly 8 digits; try again")
    return ""


def pair(cfg, config_path: Path, host: str, *, pin: str = "",
         auto: bool = True) -> int:
    """Register this host with the console.

    Pairing only needs GoldHEN's FTP/DDP endpoint; it does not need the
    13.52-only slopkit ELF.  The screenshot/OCR shortcut is kept for 13.52.
    On any other firmware, ask for the code shown on the TV instead.
    """
    autojb = _autojb()
    firmware = console_firmware(cfg, host)

    if pin and not re.fullmatch(r"\d{8}", pin):
        say("PIN must be exactly 8 digits")
        return 2
    if pin:
        return autojb.do_pair(cfg, config_path, pin, "", 2121, False)

    say("pairing: using the saved login (no PIN needed)")
    rc = autojb.do_pair(cfg, config_path, "", "", 2121, False)
    if rc == 0:
        return 0
    if not auto:
        say("pairing needs the Add Device code; re-run with --pin or "
            "without --no-auto")
        return rc

    if firmware != KIT_FIRMWARE:
        code = _ask_pin(firmware)
        if not code:
            return rc
        return autojb.do_pair(cfg, config_path, code, "", 2121, False)

    say("login was refused; looking at the TV for the Add Device PIN")
    try:
        image, _ = capture(host, cfg=cfg)
    except Exception as err:
        say(f"  ! could not capture the screen: {err}")
        code = _ask_pin(firmware)
        return (autojb.do_pair(cfg, config_path, code, "", 2121, False)
                if code else rc)
    say(f"screenshot: {image}")
    candidates = ocr_pin(image)
    if not candidates:
        # The person may not have opened Add Device yet.  Walk there with the
        # same pad used for the screenshot, then look again.  No LLM, no phone
        # app, and no typed code on 13.52.
        try:
            open_add_device(host, cfg=cfg)
            image, _ = capture(host, cfg=cfg)
            say(f"screenshot: {image}")
            candidates = ocr_pin(image)
        except Exception as err:
            say(f"  ! could not open Add Device: {err}")
    if not candidates:
        say("no 8-digit PIN found in the screenshot")
        code = _ask_pin(firmware)
        return (autojb.do_pair(cfg, config_path, code, "", 2121, False)
                if code else rc)

    say("PIN candidates: " + ", ".join(candidates[:3]))
    for candidate in candidates[:3]:
        say(f"trying PIN {candidate}")
        if autojb.do_pair(cfg, config_path, candidate, "", 2121, False) == 0:
            return 0
    say("none of the screenshot candidates were accepted")
    code = _ask_pin(firmware)
    return (autojb.do_pair(cfg, config_path, code, "", 2121, False)
            if code else rc)


def ensure_jail(cfg, config_path: Path, host: str, autojb) -> bool:
    if any(_port_open(host, port) for port in cfg.jail_ports):
        return True
    say("console is not jailbroken; running one slopbreak pass")
    return autojb.main(["--config", str(config_path), "--once", "--host", host]) == 0


def chain_orchestrator(autojb):
    """Subclass the service loop so every successful jail also loads slopkit."""
    class ChainOrchestrator(autojb.Orchestrator):
        _last_kit = 0.0

        def _jail(self):
            ok, port = super()._jail()
            now = time.monotonic()
            if ok and now - self._last_kit >= 30:
                self._last_kit = now
                host = self.console.host
                if host:
                    try:
                        ensure_kit(host, quiet=True, cfg=self.cfg)
                    except Exception as err:
                        autojb.LOG.warning("slopkit did not start: %s", err)
            return ok, port

    return ChainOrchestrator


def cmd_discover(args) -> int:
    host = discover()
    say(host)
    return 0


def cmd_status(args) -> int:
    cfg, config_path, _ = load_config(args.config)
    host = cfg.host or None
    if host is None:
        try:
            host = discover()
            say(f"discovered: {host}")
        except SystemExit as err:
            say(str(err))
            return 2
    else:
        say(f"configured: {host}")

    ping = kit_ping(host)
    firmware = console_firmware(cfg, host)
    say(f"firmware: {firmware or 'unknown'} (slopkit payload: {KIT_FIRMWARE} only)")
    say(f"slopkit 9103: {'up ' + str(ping.get('build')) if ping else 'down'}")
    for port, label in ((2121, "GoldHEN FTP"), (3232, "klog")):
        say(f"{label} {port}: {'open' if _port_open(host, port) else 'closed'}")
    say("BinLoader 9090: not probed (empty connections can kill it)")
    local = "unknown"
    if PAYLOAD.is_file():
        local = PAYLOAD.stat().st_size
    say(f"local payload: {PAYLOAD} ({local} bytes)")
    say(f"config: {config_path}")
    return 0


def cmd_kit(args) -> int:
    cfg, _, _ = load_config(args.config)
    host = resolve_host(cfg)
    try:
        ping = ensure_kit(host, upload=not args.no_upload, cfg=cfg)
    except Exception as err:
        say(f"slopkit: {err}")
        return 2
    say(f"build={ping.get('build')} pid={ping.get('pid')} uptime_ms={ping.get('uptime_ms')}")
    return 0


def cmd_capture(args) -> int:
    cfg, _, _ = load_config(args.config)
    host = resolve_host(cfg)
    try:
        image, _ = capture(host, args.out, cfg=cfg)
    except Exception as err:
        say(f"capture: {err}")
        return 2
    say(f"saved: {image}")
    if args.ocr:
        pins = ocr_pin(image)
        say("PIN candidates: " + (", ".join(pins) if pins else "none"))
    return 0


def cmd_ocr(args) -> int:
    pins = ocr_pin(args.image)
    say("\n".join(pins) if pins else "no 8-digit PIN found")
    return 0 if pins else 1


def cmd_pair(args) -> int:
    cfg, config_path, autojb = load_config(args.config)
    host = resolve_host(cfg)
    if not ensure_jail(cfg, config_path, host, autojb):
        say("jailbreak failed; pair needs GoldHEN FTP to harvest the credential")
        return 2
    return pair(cfg, config_path, host, pin=args.pin or "", auto=not args.no_auto)


def close_browser(host: str) -> bool:
    """Kill NPXS20102 so its in-memory URL cannot overwrite the patch."""
    try:
        from ps4_slopvisor.console import Console  # noqa: PLC0415

        Console.from_env({"PS4_HOST": host}).kill("NPXS20102")
        time.sleep(0.5)
        return True
    except Exception as err:
        say(f"browser close: {err}")
        return False


def prime_browser(host: str, cfg, autojb) -> bool:
    """Write the local host URL into the browser's restored start page."""
    if not cfg.serve:
        say("browser start page: skipped (host_page.serve is false)")
        return False
    url = autojb.HostServer(cfg).url()
    try:
        profiles = autojb.point_browser_at_host(host, url)
    except Exception as err:
        say(f"browser start page: {err}")
        return False
    if not profiles:
        say(f"browser start page: no webbrowser profile found; open {url} once")
        return False
    say(f"start page: set to {url}")
    return True


def cmd_setup(args) -> int:
    cfg, config_path, autojb = load_config(args.config)
    host = resolve_host(cfg)
    say(f"console found: {host}")

    if not ensure_jail(cfg, config_path, host, autojb):
        say("jailbreak failed")
        return 2

    browser_ready = False
    try:
        report, icons, db_changed, _ = autojb.patch_browser_slot(host)
        if report:
            first = report[0]
            slot = first[1] + 1 if first[1] is not None else "?"
            renamed = any(row[6] for row in report)
            state = "moved to position" if db_changed else "already at position"
            say(f"browser tile: {state} {slot} of {first[4]}" +
                (" (renamed)" if renamed else ""))
        installed = [name for name, _, changed, _, wanted in icons
                     if wanted is not None and changed]
        missing = [name for name, _, _, _, wanted in icons
                   if wanted is None]
        if installed:
            say("browser icons installed: " + ", ".join(installed))
        elif missing:
            say("browser icon assets missing: " + ", ".join(missing))
        else:
            say("browser icons ready")
        browser_ready = True
    except Exception as err:
        say(f"browser tile: {err} (continuing; pairing does not need it)")

    firmware = console_firmware(cfg, host)
    kit_ready = False
    if firmware == KIT_FIRMWARE:
        try:
            ensure_kit(host, cfg=cfg, quiet=True)
            kit_ready = True
            say("slopkit ready")
        except Exception as err:
            # Pairing only needs GoldHEN.  Do not turn a missing slopkit
            # payload into a failed setup; the browser jailbreak is separate.
            say(f"slopkit: {err}")
            say("continuing with pairing; slopkit can be retried with 'kit'")
    else:
        say(f"slopkit: skipped on {firmware or 'unknown firmware'}; the "
            f"payload has {KIT_FIRMWARE} offsets only")

    browser_home = False
    if kit_ready:
        if close_browser(host):
            browser_home = prime_browser(host, cfg, autojb)
        else:
            say("browser start page: skipped (browser did not close; "
                "rerun setup or reboot before relying on the cached page)")
    else:
        say("browser start page: skipped (slopkit is not running, so the "
            "browser cannot be closed safely)")

    rc = pair(cfg, config_path, host, pin=args.pin or "", auto=not args.no_auto)
    if rc == 0:
        extras = ["GoldHEN"]
        if browser_ready:
            extras.append("tile")
        if kit_ready:
            extras.append("slopkit")
        if browser_home:
            extras.append("start page")
        extras.append("paired")
        say("setup complete: ready (" + ", ".join(extras) + ")")
    else:
        say("setup reached the pairing step but it did not complete")
    return rc


def cmd_once(args) -> int:
    cfg, config_path, autojb = load_config(args.config)
    host = resolve_host(cfg)
    autojb.Orchestrator = chain_orchestrator(autojb)
    argv = ["--config", str(config_path), "--once", "--host", host]
    if args.no_serve:
        argv.append("--no-serve")
    return autojb.main(argv)


def cmd_watch(args) -> int:
    cfg, config_path, autojb = load_config(args.config)
    host = resolve_host(cfg)
    autojb.Orchestrator = chain_orchestrator(autojb)
    argv = ["--config", str(config_path), "--host", host]
    if args.no_serve:
        argv.append("--no-serve")
    return autojb.main(argv)


def cmd_mcp(args) -> int:
    from ps4_slopvisor.mcp import main  # noqa: PLC0415

    if args.host:
        os.environ["PS4_HOST"] = args.host
    return main()


def cmd_tui(args) -> int:
    """Open the interactive dashboard; this is the no-argument entry point."""
    from slopvisor_tui import run_tui  # noqa: PLC0415

    return run_tui(config=args.config, host=args.host)


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="slopvisor",
        description="slopchain bridge: PS4 jailbreak + console kit",
    )
    parser.add_argument("--config", default=str(DEFAULT_CONFIG),
                        help="slopbreak TOML (default: slopbreak/config.toml)")
    parser.add_argument("--host", help="console IP (overrides discovery/config)")
    # No subcommand opens the dashboard. Scripts should continue to name a
    # subcommand explicitly; argparse help is unchanged.
    sub = parser.add_subparsers(dest="command", required=False)

    sub.add_parser("tui", help="open the interactive dashboard").set_defaults(func=cmd_tui)
    sub.add_parser("discover", help="find the console on the LAN").set_defaults(func=cmd_discover)
    sub.add_parser("status", help="show host, ports and payload state").set_defaults(func=cmd_status)

    kit = sub.add_parser("kit", help="stage and start slopkit")
    kit.add_argument("--no-upload", action="store_true",
                     help="do not write /data/payloads/slopvisor.elf")
    kit.set_defaults(func=cmd_kit)

    cap = sub.add_parser("capture", help="screenshot the console")
    cap.add_argument("--out", help="save path (default: runs/screen-<time>.png)")
    cap.add_argument("--no-ocr", dest="ocr", action="store_false",
                     help="skip PIN OCR")
    cap.set_defaults(func=cmd_capture, ocr=True)

    ocr = sub.add_parser("ocr", help="OCR an existing screenshot for a PIN")
    ocr.add_argument("image")
    ocr.set_defaults(func=cmd_ocr)

    pairing = sub.add_parser("pair", help="pair the console, with a PIN prompt")
    pairing.add_argument("--pin", default="", help="8 digits from Add Device")
    pairing.add_argument("--no-auto", action="store_true",
                         help="do not screenshot/OCR or prompt for a PIN")
    pairing.set_defaults(func=cmd_pair)

    setup = sub.add_parser("setup", help="jail + pair (+ slopkit on 13.52)")
    setup.add_argument("--pin", default="", help="8 digits from Add Device")
    setup.add_argument("--no-auto", action="store_true",
                       help="do not screenshot/OCR or prompt for a PIN")
    setup.set_defaults(func=cmd_setup)

    once = sub.add_parser("once", help="one jail attempt, then exit")
    once.add_argument("--no-serve", action="store_true")
    once.set_defaults(func=cmd_once)

    watch = sub.add_parser("watch", help="keep the jail and slopkit alive")
    watch.add_argument("--no-serve", action="store_true")
    watch.set_defaults(func=cmd_watch)

    mcp = sub.add_parser("mcp", help="run the slopkit MCP server on stdio")
    mcp.set_defaults(func=cmd_mcp)
    return parser


def main(argv=None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    if args.host:
        os.environ["PS4_HOST"] = args.host
    if not getattr(args, "func", None):
        if sys.stdout.isatty() and sys.stdin.isatty():
            return cmd_tui(args)
        parser.print_help()
        say("\nslopvisor: the dashboard needs an interactive terminal; "
            "name a subcommand when scripting.")
        return 2
    try:
        return int(args.func(args) or 0)
    except KeyboardInterrupt:
        return 130
    except Exception as err:
        say(f"slopvisor: {err}")
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
