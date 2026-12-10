#!/usr/bin/env python3
"""
ps4-autojb - jailbreak a PS4 automatically from the LAN, at every boot.

Why this exists
---------------
On PS4 firmware up to 14.02 the only public entry point is the console's web
browser (a WebKit userland bug plus a kernel exploit).  The network stack
itself is patched: PPPwn, the one exploit that a LAN device could push at
boot, ended at 11.00.  So nothing on the network can *inject* the exploit any
more.  The 13.52 Relapse path is the one verified on this console; the other
firmware ranges use their upstream browser chains.

What a LAN device can still do is press the buttons.  This service:
  1. waits for the console to appear on the LAN (DDP, UDP 1987)
  2. serves the firmware-routed host tree from ./host (or redirects to a URL)
  3. clears the Welcome screen with a raw PS if DDP login is refused, picks
     the user, then steps right once to the "Enable GoldHEN" tile (NPXS20102)
  4. presses X to open the browser; the cached local page starts the chain
  5. watches for the jailbreak to come up, then leaves the browser

The console refuses to boot system titles through the second-screen
start-title command (0x25), so the browser is reached like a controller
would reach it: select the profile, step right once, press X.  There is no
Left and no Circle in the normal or fallback path; a left sweep could launch
a game tile, and the browser is already one tile from the verified focus.

The browser restores its last page by default.  `slopvisor setup` rewrites
that start page, including all three browser databases and endhistory.txt, so
the local host page is restored without a manual first open.  GoldHEN's
AutoRun then loads your payloads.

Usage
-----
  python autojb.py --pair                    # one-time; harvests over FTP
  python autojb.py --pair --pin 12345678     # re-register after removal
  python autojb.py --probe                   # check discovery / pairing
  python autojb.py --once                    # one attempt, exit 0/1
  python autojb.py                           # watch mode (service)
  python autojb.py --simulate --once -v      # self-test, no console
"""

from __future__ import annotations

import argparse
import ftplib
import hashlib
import io
import json
import logging
import os
import re
import signal
import socket
import sqlite3
import sys
import tempfile
import threading
import time
from dataclasses import dataclass, field
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import unquote

LOG = logging.getLogger("autojb")

# NPXS20102 is the browser slot.  On this console it is titled
# "Enable GoldHEN" and sits at sortPriority 10, i.e. the third visible tile
# from the left (after Homebrew Store at 6 and SSPI at 8).
BROWSER_TILE_ID = "NPXS20102"
BROWSER_TITLE_NAME = "Enable GoldHEN"
BROWSER_ICON_DIR = Path(__file__).resolve().parent / "assets"
BROWSER_ICON_FILES = (
    ("icon0.png", "GoldHEN.png"),
    ("icon0_4k.png", "GoldHEN-4k.png"),
)
BROWSER_REMOTE_ICON_DIR = "/system_ex/app/NPXS20102/sce_sys"
DEFAULT_JAIL_PORTS = (2121,)  # GoldHEN FTP only; never probe BinLoader 9090

STATE_LOCK = threading.Lock()
STATE = {
    "state": "starting",
    "host": None,
    "jailbroken": False,
    "last_attempt": None,
    "last_success": None,
    "last_error": None,
    "attempts": 0,
    # Set by the host server when the PS4 browser fetches a page.  The
    # orchestrator waits for this instead of sleeping a fixed settle time.
    "page_requested_at": None,
    "notify_reported_at": None,
}


def set_state(**kwargs):
    with STATE_LOCK:
        STATE.update(kwargs)


# --------------------------------------------------------------------------
# configuration
# --------------------------------------------------------------------------

@dataclass
class Config:
    # console
    host: str = ""
    host_name: str = ""
    credential: str = ""
    device_name: str = "ps4-autojb"
    udp_port: int = 1987
    # host page
    serve: bool = True
    bind: str = "0.0.0.0"
    http_port: int = 8000
    root: str = "host"
    exploit_url: str = ""
    # automation
    select_user: bool = True
    select_user_key: str = "enter"
    select_user_wait_seconds: float = 0.3
    boot_settle_seconds: float = 0.3
    key_delay_seconds: float = 0.15
    nav_delay_seconds: float = 0.05
    nav_left: int = 0
    nav_right: int = 1
    # Let the quick-menu close/folder exit animation finish before the walk.
    # A right sent into that animation can be repeated by the shell.
    nav_settle_seconds: float = 0.9
    # Recovery path if the foreground app after X is not the browser.  The
    # package never moves left: retry the normal one-Right path instead.
    nav_fallback: bool = True
    nav_fallback_left: int = 0
    nav_fallback_right: int = 1
    press_keys: list = field(default_factory=lambda: ["enter"])
    settle_seconds: float = 2.0
    close_after_jail: bool = True
    # Wait after GoldHEN answers for the page's /notify-report, then hold a
    # moment so the toast reaches the screen before PS.  This is a timeout,
    # not a fixed sleep: a report closes the browser sooner.  The page waits
    # 1.0 s + 0.5 s between its two posts.  Set 0 to close instantly.
    post_jail_notify_seconds: float = 8.0
    jail_timeout_seconds: float = 45.0
    attempts: int = 3
    retry_delay_seconds: float = 2.0
    poll_seconds: float = 0.25
    console_wait_seconds: float = 180.0
    wake_from_standby: bool = False
    jail_ports: list = field(default_factory=lambda: list(DEFAULT_JAIL_PORTS))
    force: bool = False
    # logging
    log_file: str = ""
    log_level: str = "INFO"


def load_config(path: Path) -> Config:
    cfg = Config()
    if not path or not path.exists():
        LOG.debug("no config at %s, using defaults", path)
        return cfg
    try:
        import tomllib
    except ModuleNotFoundError:  # Python < 3.11
        raise SystemExit("Python 3.11+ is required (tomllib). On older systems "
                         "run with --config /dev/null and CLI flags.")
    with path.open("rb") as fh:
        data = tomllib.load(fh)

    c = data.get("console", {})
    h = data.get("host_page", {})
    a = data.get("automation", {})
    l = data.get("logging", {})

    cfg.host = str(c.get("host", cfg.host))
    cfg.host_name = str(c.get("host_name", cfg.host_name))
    cfg.credential = str(c.get("credential", cfg.credential))
    cfg.device_name = str(c.get("device_name", cfg.device_name))
    cfg.udp_port = int(c.get("udp_port", cfg.udp_port))

    cfg.serve = bool(h.get("serve", cfg.serve))
    cfg.bind = str(h.get("bind", cfg.bind))
    cfg.http_port = int(h.get("port", cfg.http_port))
    cfg.root = str(h.get("root", cfg.root))
    cfg.exploit_url = str(h.get("exploit_url", cfg.exploit_url))

    cfg.select_user = bool(a.get("select_user", cfg.select_user))
    cfg.select_user_key = str(a.get("select_user_key", cfg.select_user_key))
    cfg.select_user_wait_seconds = float(
        a.get("select_user_wait_seconds", cfg.select_user_wait_seconds))
    cfg.boot_settle_seconds = float(
        a.get("boot_settle_seconds", cfg.boot_settle_seconds))
    cfg.key_delay_seconds = float(
        a.get("key_delay_seconds", cfg.key_delay_seconds))
    cfg.nav_delay_seconds = float(
        a.get("nav_delay_seconds", cfg.nav_delay_seconds))
    cfg.nav_left = int(a.get("nav_left", cfg.nav_left))
    cfg.nav_right = int(a.get("nav_right", cfg.nav_right))
    cfg.nav_settle_seconds = float(
        a.get("nav_settle_seconds", cfg.nav_settle_seconds))
    cfg.nav_fallback = bool(a.get("nav_fallback", cfg.nav_fallback))
    cfg.nav_fallback_left = int(a.get("nav_fallback_left", cfg.nav_fallback_left))
    cfg.nav_fallback_right = int(a.get("nav_fallback_right", cfg.nav_fallback_right))
    cfg.press_keys = list(a.get("press_keys", cfg.press_keys))
    cfg.settle_seconds = float(a.get("settle_seconds", cfg.settle_seconds))
    cfg.close_after_jail = bool(a.get("close_after_jail", cfg.close_after_jail))
    cfg.post_jail_notify_seconds = float(
        a.get("post_jail_notify_seconds", cfg.post_jail_notify_seconds))
    cfg.jail_timeout_seconds = float(a.get("jail_timeout_seconds", cfg.jail_timeout_seconds))
    cfg.attempts = int(a.get("attempts", cfg.attempts))
    cfg.retry_delay_seconds = float(a.get("retry_delay_seconds", cfg.retry_delay_seconds))
    cfg.poll_seconds = float(a.get("poll_seconds", cfg.poll_seconds))
    cfg.console_wait_seconds = float(a.get("console_wait_seconds", cfg.console_wait_seconds))
    cfg.wake_from_standby = bool(a.get("wake_from_standby", cfg.wake_from_standby))
    cfg.jail_ports = [int(p) for p in a.get("jail_ports", cfg.jail_ports)]
    cfg.force = bool(a.get("force", cfg.force))

    cfg.log_file = str(l.get("file", cfg.log_file))
    cfg.log_level = str(l.get("level", cfg.log_level)).upper()

    # `root = "host"` should mean "next to the config", not "next to the
    # shell", otherwise --config from another directory serves the wrong tree.
    root = Path(cfg.root)
    if not root.is_absolute():
        cfg.root = str((path.parent / root).resolve())
    return cfg


def is_standby(status) -> bool:
    """True for a console in rest mode (DDP 620).

    status_code is an int (200 / 620); the older string form is accepted
    too because that is what DDP replies look like on the wire.
    """
    code = status.get("status_code")
    if code in (620, "620"):
        return True
    return str(status.get("status", "")).lower().startswith("server standby")


def load_credentials(cfg: Config, config_path: Path) -> None:
    """Merge credentials.json written by --pair (config values win)."""
    side = config_path.parent / "credentials.json"
    if not side.exists():
        return
    try:
        data = json.loads(side.read_text())
    except (OSError, ValueError) as err:
        LOG.warning("could not read %s: %s", side, err)
        return
    if not cfg.host:
        cfg.host = str(data.get("host", "") or "")
    if not cfg.credential:
        cfg.credential = str(data.get("credential", "") or "")
    LOG.debug("credentials loaded from %s", side)


# --------------------------------------------------------------------------
# console backends
# --------------------------------------------------------------------------

class ConsoleError(RuntimeError):
    pass


class RealConsole:
    """Thin wrapper over pyps4_2ndscreen's Ps4Legacy."""

    def __init__(self, cfg: Config):
        self.cfg = cfg
        self._host = cfg.host
        self._ps4 = None
        try:
            from pyps4_2ndscreen.ps4 import Ps4Legacy  # noqa: F401
        except Exception as err:  # pragma: no cover - environment dependent
            raise ConsoleError(
                "pyps4-2ndscreen is not importable (%s). Run: "
                "pip install -r requirements.txt" % err)
        self._cls = Ps4Legacy
        if self._host:
            self._make()

    # -- setup ------------------------------------------------------------
    def _make(self):
        if not self.cfg.credential:
            raise ConsoleError(
                "no credential configured. Pair once with: "
                "python autojb.py --pair --pin <8 digits>")
        self._ps4 = self._cls(
            self._host,
            self.cfg.credential,
            device_name=self.cfg.device_name,
            auto_close=False,
            port=self.cfg.udp_port,
        )

    def discover(self) -> list:
        from pyps4_2ndscreen.ddp import search
        found = search(timeout=3)
        return [d for d in found if d.get("host-type", "PS4") == "PS4"]

    def ensure_host(self) -> str:
        if self._host:
            return self._host
        devices = self.discover()
        if not devices:
            raise ConsoleError("no PS4 found on the LAN")
        chosen = None
        if self.cfg.host_name:
            for d in devices:
                if str(d.get("host-name", "")).lower() == self.cfg.host_name.lower():
                    chosen = d
                    break
            if chosen is None:
                raise ConsoleError(
                    "no console named %r (found: %s)" % (
                        self.cfg.host_name,
                        ", ".join(str(d.get("host-name")) for d in devices)))
        else:
            chosen = devices[0]
        self._host = str(chosen["host-ip"])
        LOG.info("console found at %s (%s)", self._host, chosen.get("host-name"))
        self._make()
        return self._host

    @property
    def host(self) -> str:
        return self._host

    # -- actions ----------------------------------------------------------
    def status(self):
        self.ensure_host()
        try:
            return self._ps4.get_status()
        except Exception as err:
            LOG.debug("status failed: %s", err)
            return None

    def reconnect(self) -> bool:
        """Drop any socket left over from before a console reboot."""
        self.ensure_host()
        try:
            self._ps4.close()
        except Exception:
            pass
        try:
            self._ps4.open()
            return True
        except Exception as err:
            LOG.warning("reconnect to console failed: %s", err)
            return False

    def press_ps_raw(self) -> bool:
        """Send PS on the DDP socket without logging in first.

        The Welcome screen answers DDP status but refuses login.  It still
        accepts the raw PS packet, which dismisses the controller screen and
        lets the next status/login call succeed.
        """
        self.ensure_host()
        try:
            from pyps4_2ndscreen.ps4 import BUTTONS
            if not self._ps4.connected:
                self._ps4.open()
            self._ps4.connection.remote_control(BUTTONS["ps"])
            LOG.info("sent raw PS for the controller screen")
            return True
        except Exception as err:
            LOG.debug("raw PS failed: %s", err)
            return False

    def key(self, name: str) -> bool:
        self.ensure_host()
        try:
            if not self._ps4.connected:
                self._ps4.open()
            LOG.info("key %s", name)
            return bool(self._ps4.remote_control(name))
        except Exception as err:
            LOG.warning("remote_control(%s) failed: %s", name, err)
            # The Welcome screen refuses DDP login but still accepts a raw PS
            # packet on the open connection.  Send it before retrying; this is
            # what lets a cold boot clear the controller screen by itself.
            try:
                from pyps4_2ndscreen.ps4 import BUTTONS
                if not self._ps4.connected:
                    self._ps4.open()
                self._ps4.connection.remote_control(BUTTONS["ps"])
                LOG.info("sent unauthenticated PS for the controller screen")
                time.sleep(0.3)
                if name == "ps":
                    return True
                return bool(self._ps4.remote_control(name))
            except Exception as err2:
                LOG.warning("unauthenticated PS fallback failed: %s", err2)
            # A console reboot drops the socket. Reopen once and retry.
            try:
                self._ps4.close()
                self._ps4.open()
                return bool(self._ps4.remote_control(name))
            except Exception as err2:
                LOG.warning("reconnect failed: %s", err2)
                return False

    def wake(self) -> bool:
        self.ensure_host()
        try:
            self._ps4.wakeup()
            return True
        except Exception as err:
            LOG.warning("wakeup failed: %s", err)
            return False


class SimConsole:
    """Scripted console used by --simulate; no network, no dependencies."""

    def __init__(self, fail: bool = False):
        self.fail = fail
        self.polls = 0
        self.started = False
        self.keys = []
        self.host = "127.0.0.1"

    def discover(self):
        return [{"host-ip": self.host, "host-name": "PS4-SIM", "host-type": "PS4"}]

    def ensure_host(self):
        return self.host

    def reconnect(self):
        return True

    def status(self):
        self.polls += 1
        if self.polls < 2:
            return None
        return {
            "status_code": "200 OK",
            "host-name": "PS4-SIM",
            "host-type": "PS4",
            "host-ip": self.host,
            "running-app-titleid": None,
            "running-app-name": None,
        }

    def key(self, name):
        LOG.info("[sim] key %s", name)
        self.keys.append(name)
        return True

    def wake(self):
        LOG.info("[sim] wake")
        return True


# --------------------------------------------------------------------------
# jailbreak probes
# --------------------------------------------------------------------------

class PortProbe:
    """Jailbroken if any of the GoldHEN ports accepts a connection."""

    def __init__(self, ports, timeout: float = 0.5):
        self.ports = list(ports)
        self.timeout = timeout

    def __call__(self, host: str):
        for port in self.ports:
            try:
                with socket.create_connection((host, port), timeout=self.timeout):
                    return True, port
            except OSError:
                continue
        return False, None


class SimProbe:
    def __init__(self, ok_after: int = 3, fail: bool = False):
        self.ok_after = ok_after
        self.fail = fail
        self.calls = 0

    def __call__(self, host: str):
        self.calls += 1
        if self.fail:
            return False, None
        if self.calls >= self.ok_after:
            return True, 2121
        return False, None


# --------------------------------------------------------------------------
# host page server
# --------------------------------------------------------------------------

# --------------------------------------------------------------------------
# firmware routing
# --------------------------------------------------------------------------

# The PS4 browser has used both "PlayStation 4/13.52" and
# "PlayStation 4 13.52" in its UA over the years.  Accept either.
_PS4_UA_RE = re.compile(
    r"PlayStation\s*4(?:\s*/?\s*)(\d+)\.(\d+)", re.IGNORECASE)


def firmware_from_ua(user_agent: str) -> tuple[int, str] | None:
    """Return (numeric firmware code, display version) for a PS4 UA.

    The code is major * 100 + minor, so 13.52 -> 1352 and 14.02 -> 1402.
    That ordering is what the public firmware tables use, and it avoids
    float comparisons like 12.02 < 12.2.
    """
    if not user_agent:
        return None
    match = _PS4_UA_RE.search(user_agent)
    if not match:
        return None
    major = int(match.group(1))
    minor = int(match.group(2))
    if major < 0 or major > 99 or minor < 0 or minor > 99:
        return None
    return major * 100 + minor, "%d.%02d" % (major, minor)


def firmware_from_system_version(raw) -> str | None:
    """Turn the DDP ``system-version`` field into a display version.

    The console reports values like ``13520001`` for 13.52, ``9000000`` for
    9.00 and ``11020001`` for 11.02.  The field is major+minor+four-digit
    build, so split by its length rather than assuming two-digit majors.
    """
    text = str(raw or "").strip()
    if not text:
        return None
    if "." in text:
        parts = text.split(".", 1)
        try:
            return "%d.%02d" % (int(parts[0]), int(parts[1][:2]))
        except ValueError:
            return None
    digits = "".join(ch for ch in text if ch.isdigit())
    if len(digits) >= 8:
        major, minor = int(digits[:2]), int(digits[2:4])
    elif len(digits) >= 7:
        major, minor = int(digits[:1]), int(digits[1:3])
    else:
        return None
    if major < 0 or major > 99 or minor < 0 or minor > 99:
        return None
    return "%d.%02d" % (major, minor)


def route_for_firmware(code: int | None) -> str | None:
    """Pick the entry page for a firmware code.

    13.52 stays on the locally proven Relapse host.  Afterglow covers
    12.00-14.02 except that one version.  WebKitty's barebone tree covers
    4.50-5.07 and 6.70-11.52.  Everything else is explicitly unsupported:
    there is no public browser chain for 5.08-6.69 in these sources.
    """
    if code is None:
        return None
    if code == 1352:
        return "relapse"
    if 1200 <= code <= 1402:
        return "afterglow"
    if 450 <= code <= 507 or 670 <= code <= 1152:
        return "legacy"
    return None


def _manifest_dir(root: str, request_path: str) -> str | None:
    """Map /sub/cache.appcache to <root>/sub without escaping root."""
    rel = request_path.lstrip("/")
    base = os.path.dirname(rel)
    root_real = os.path.realpath(root)
    target = os.path.realpath(os.path.join(root_real, base))
    try:
        if os.path.commonpath((root_real, target)) != root_real:
            return None
    except ValueError:
        return None
    return target


def _cache_manifest_body(root: str) -> bytes | None:
    """Return the appcache manifest with a content hash added on the wire.

    The PS4 browser re-fetches cached files only when the manifest bytes
    change.  The static file on disk cannot know that goldhen.bin or any JS
    asset was replaced, so hash every CACHE entry here.  This is the same
    fix EV2 used for WebKitty, but it covers the whole bundle rather than
    only the payload slot.
    """
    manifest = os.path.join(root, "cache.appcache")
    try:
        with open(manifest, "rb") as fh:
            raw = fh.read()
    except OSError:
        return None

    digest = hashlib.sha256()
    section = "CACHE"
    for line in raw.decode("utf-8", "replace").splitlines():
        entry = line.strip()
        if not entry or entry.startswith("#"):
            continue
        if entry == "CACHE MANIFEST":
            continue
        if entry in ("CACHE:", "NETWORK:", "FALLBACK:"):
            section = entry[:-1]
            continue
        if section != "CACHE":
            continue
        asset = entry.split("?", 1)[0]
        if not asset or asset == "*" or ".." in Path(asset).parts:
            continue
        digest.update(asset.encode("utf-8"))
        digest.update(b"\0")
        try:
            with open(os.path.join(root, asset), "rb") as fh:
                digest.update(fh.read())
        except OSError:
            digest.update(b"<missing>")

    try:
        with open(os.path.join(root, "goldhen.bin"), "rb") as fh:
            payload = hashlib.sha256(fh.read()).hexdigest()
    except OSError:
        payload = "none"

    # Drop any previous injected tags so a hand-edited manifest stays sane.
    lines = [
        line for line in raw.decode("utf-8", "replace").splitlines()
        if not line.startswith("# bundle ") and not line.startswith("# payload ")
    ]
    text = "\n".join(lines).rstrip()
    text += "\n# bundle " + digest.hexdigest() + "\n# payload " + payload + "\n"
    return text.encode("utf-8")


class HostServer:
    def __init__(self, cfg: Config):
        self.cfg = cfg
        self.root = Path(cfg.root).resolve()
        self._httpd = None
        self._thread = None

    def url(self) -> str:
        return "http://%s:%d/" % (lan_ip(), self.cfg.http_port)

    def start(self):
        cfg = self.cfg
        root = str(self.root)
        exploit_url = cfg.exploit_url

        class Handler(SimpleHTTPRequestHandler):
            server_version = "ps4-autojb"
            extensions_map = {
                **SimpleHTTPRequestHandler.extensions_map,
                ".appcache": "text/cache-manifest",
                ".bin": "application/octet-stream",
                ".js": "text/javascript",
                ".mjs": "text/javascript",
                ".html": "text/html; charset=utf-8",
                ".css": "text/css; charset=utf-8",
            }

            def __init__(self, *args, **kwargs):
                super().__init__(*args, directory=root, **kwargs)

            def log_message(self, fmt, *args):
                LOG.debug("http %s - %s", self.address_string(), fmt % args)

            def end_headers(self):
                path = self.path.split("?", 1)[0]
                if path == "/" or path.endswith((".html", ".js", ".mjs", ".css")):
                    self.send_header("Cache-Control", "no-cache")
                super().end_headers()

            def send_head(self):
                # The AppCache contract is stricter than a normal browser
                # cache: every cached entry must be a real 200.  Python would
                # otherwise answer If-Modified-Since/If-None-Match with 304,
                # so make every static asset unconditional.  The manifests
                # have their own handler below and never reach this path.
                for header in ("If-Modified-Since", "If-None-Match",
                               "If-Range", "Range"):
                    if header in self.headers:
                        del self.headers[header]
                return super().send_head()

            def _json(self, payload, code=200):
                body = json.dumps(payload).encode()
                self.send_response(code)
                self.send_header("Content-Type", "application/json")
                self.send_header("Content-Length", str(len(body)))
                self.send_header("Cache-Control", "no-store")
                self.end_headers()
                self.wfile.write(body)

            def _redirect(self, url):
                self.send_response(302)
                self.send_header("Location", url)
                self.send_header("Cache-Control", "no-store")
                self.end_headers()

            def _serve_manifest(self, head: bool = False) -> None:
                manifest_dir = _manifest_dir(
                    root, self.path.split("?", 1)[0])
                body = _cache_manifest_body(manifest_dir) if manifest_dir else None
                if body is None:
                    self.send_error(404)
                    return
                # Deliberately no Last-Modified and no 304: a conditional
                # request must still receive the freshly hashed manifest.
                self.send_response(200)
                self.send_header("Content-Type", "text/cache-manifest")
                self.send_header("Content-Length", str(len(body)))
                self.send_header("Cache-Control", "no-cache, no-store, must-revalidate")
                self.send_header("Pragma", "no-cache")
                self.send_header("Expires", "0")
                super().end_headers()
                if not head:
                    self.wfile.write(body)

            def do_HEAD(self):  # noqa: N802 - stdlib naming
                if self.path.split("?", 1)[0].endswith(".appcache"):
                    self._serve_manifest(head=True)
                    return
                super().do_HEAD()

            def _ps4_firmware(self):
                return firmware_from_ua(self.headers.get("User-Agent", ""))

            def _done(self, head: bool = False) -> None:
                body = (
                    "<!doctype html><meta charset=utf-8>"
                    "<title>slopbreak</title>"
                    "<body style='margin:0;height:100vh;display:grid;"
                    "place-items:center;background:#000;color:#6f6;"
                    "font:700 clamp(28px,7vw,84px)/1.1 system-ui,sans-serif;"
                    "letter-spacing:.04em;text-align:center;padding:5vw;"
                    "box-sizing:border-box'>JAILBROKEN</body>"
                ).encode()
                self.send_response(200)
                self.send_header("Content-Type", "text/html; charset=utf-8")
                self.send_header("Content-Length", str(len(body)))
                self.send_header("Cache-Control", "no-store")
                self.end_headers()
                if not head:
                    self.wfile.write(body)

            def _afterglow_boot(self, head: bool = False) -> None:
                # Served at /afterglow/ and /afterglow/index.html for a PS4
                # UA.  The referrer guard in jb.js accepts a same-directory
                # index.html (or the directory itself), so this arms the chain
                # without the vendor landing page's five-second countdown.
                body = (
                    "<!doctype html><meta charset=utf-8>"
                    "<title>afterglow</title>"
                    "<body style='margin:0;height:100vh;background:#000'>"
                    "<script>location.replace("
                    "'jb.html?afterglow=run&mode=goldhen');</script>"
                ).encode()
                self.send_response(200)
                self.send_header("Content-Type", "text/html; charset=utf-8")
                self.send_header("Content-Length", str(len(body)))
                self.send_header("Cache-Control", "no-store")
                self.end_headers()
                if not head:
                    self.wfile.write(body)

            def _route_root(self) -> None:
                parsed = self._ps4_firmware()
                if parsed is None:
                    self._info_page()
                    return
                code, fw = parsed
                if STATE["jailbroken"]:
                    self._done()
                    return
                route = route_for_firmware(code)
                if route == "relapse":
                    self._redirect("/relapse/")
                elif route == "afterglow":
                    self._redirect("/afterglow/")
                elif route == "legacy":
                    self._redirect("/legacy/")
                else:
                    self._redirect("/unsupported.html?fw=" + fw)

            def do_GET(self):  # noqa: N802 - stdlib naming
                path = self.path.split("?", 1)[0]
                # The PS4's page request is the real "exploit host is being
                # loaded" event.  Asset GETs also count: the important part is
                # that the browser reached this server after the Enter press.
                if self._ps4_firmware() is not None:
                    set_state(page_requested_at=time.monotonic())
                if path.endswith(".appcache"):
                    self._serve_manifest()
                    return
                if path == "/notify-report":
                    raw = self.path.split("r=", 1)[1] if "r=" in self.path else ""
                    report = unquote(raw.split("&", 1)[0])
                    LOG.info("page notify: %s", report)
                    if report.startswith(("goldhen", "device")):
                        set_state(notify_reported_at=time.monotonic())
                    self._json({"ok": True})
                    return
                if path == "/status":
                    with STATE_LOCK:
                        self._json(dict(STATE))
                    return
                if path == "/go":
                    if exploit_url:
                        self._redirect(exploit_url)
                    else:
                        self._json({"error": "exploit_url is not set"}, 404)
                    return
                if path == "/":
                    self._route_root()
                    return

                parsed = self._ps4_firmware()
                fw_route = route_for_firmware(parsed[0]) if parsed else None

                # The browser restores its last page after a reboot.  While
                # the service already sees a jailbroken console, every entry
                # page is a terminal "done" page instead of a second run.
                entry_pages = {
                    "/relapse/", "/relapse/index.html",
                    "/legacy/", "/legacy/index.html", "/legacy/exploit.html",
                    "/afterglow/", "/afterglow/index.html",
                    "/afterglow/jb.html",
                }
                if parsed and STATE["jailbroken"] and path in entry_pages:
                    self._done()
                    return

                # A restored tab can land directly on another firmware's
                # entry page.  Do not run that chain just because it is the
                # page in history: send it back through "/", where the
                # console's current UA picks the route again.
                route_entries = {
                    "relapse": {"/relapse/", "/relapse/index.html"},
                    "legacy": {"/legacy/", "/legacy/index.html",
                               "/legacy/exploit.html"},
                    "afterglow": {"/afterglow/", "/afterglow/index.html",
                                  "/afterglow/jb.html"},
                }
                if parsed:
                    for route, page_paths in route_entries.items():
                        if path in page_paths and fw_route != route:
                            self._redirect("/")
                            return

                if path == "/afterglow":
                    self._redirect("/afterglow/")
                    return
                if path in ("/afterglow/", "/afterglow/index.html"):
                    if fw_route == "afterglow":
                        self._afterglow_boot()
                    else:
                        super().do_GET()
                    return
                if path == "/relapse":
                    self._redirect("/relapse/")
                    return
                if path == "/legacy":
                    self._redirect("/legacy/")
                    return
                if path == "/" and not self._has_index():
                    if exploit_url:
                        self._redirect(exploit_url)
                    else:
                        self._info_page()
                    return
                super().do_GET()

            def do_POST(self):  # noqa: N802 - stdlib naming
                # /t used to be a telemetry sink; keep the 204 so an old cached
                # wrapper never hangs, but do not log or store anything.
                length = int(self.headers.get("Content-Length") or 0)
                if length:
                    self.rfile.read(length)
                if self.path.split("?", 1)[0] == "/t":
                    self.send_response(204)
                    self.send_header("Cache-Control", "no-store")
                    self.end_headers()
                    return
                self.send_error(404)

            def _has_index(self):
                return os.path.isfile(os.path.join(root, "index.html"))

            def _info_page(self):
                body = (
                    "<!doctype html><meta charset=utf-8>"
                    "<title>slopbreak</title>"
                    "<body style='font:16px/1.5 sans-serif;margin:3em;"
                    "max-width:46em'>"
                    "<h1>slopbreak</h1>"
                    "<p>Open this address in the PS4 browser.  The server "
                    "picks the chain from the browser's firmware UA.</p>"
                    "<ul>"
                    "<li><a href='/relapse/'>13.52 Relapse</a> (locally proven)</li>"
                    "<li><a href='/afterglow/'>12.00-14.02 Afterglow</a> "
                    "(13.52 excluded)</li>"
                    "<li><a href='/legacy/'>4.50-5.07, 6.70-11.52 "
                    "WebKitty barebone</a></li>"
                    "<li><a href='/unsupported.html'>Unsupported firmware</a></li>"
                    "</ul>"
                    "<p>5.08-6.69 has no public browser chain in this bundle. "
                    "Nothing is run on an unsupported firmware.</p>"
                    "</body>"
                ).encode()
                self.send_response(200)
                self.send_header("Content-Type", "text/html; charset=utf-8")
                self.send_header("Content-Length", str(len(body)))
                self.end_headers()
                self.wfile.write(body)

        self._httpd = ThreadingHTTPServer((cfg.bind, cfg.http_port), Handler)
        self._httpd.daemon_threads = True
        self._thread = threading.Thread(
            target=self._httpd.serve_forever, name="http", daemon=True)
        self._thread.start()
        LOG.info("host page on %s (root=%s, exploit_url=%s)",
                 self.url(), self.root, exploit_url or "-")

    def stop(self):
        if self._httpd:
            self._httpd.shutdown()
            self._httpd.server_close()
            self._httpd = None


def lan_ip() -> str:
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    try:
        sock.connect(("8.8.8.8", 80))  # no packet is sent for UDP connect
        return sock.getsockname()[0]
    except OSError:
        return "127.0.0.1"
    finally:
        sock.close()


# --------------------------------------------------------------------------
# orchestration
# --------------------------------------------------------------------------

class Orchestrator:
    def __init__(self, cfg: Config, console, probe):
        self.cfg = cfg
        self.console = console
        self.probe = probe

    # -- helpers ----------------------------------------------------------
    def _jail(self):
        host = self.console.host
        if not host:
            return False, None
        return self.probe(host)

    def _is_game(self, status) -> bool:
        """True when an app other than the browser owns the foreground.

        Homebrew title ids (QUAK03000, LAPY20009, ...) do not use the CUSA
        prefix, so "starts with CUSA" is not a safe test. Anything we did not
        start ourselves has to be treated as blocking, because the next key
        press would land inside it.
        """
        tid = str(status.get("running-app-titleid") or "").upper()
        return bool(tid) and tid != BROWSER_TILE_ID

    def wait_for_console(self, timeout: float | None):
        deadline = None if timeout is None else time.monotonic() + timeout
        while True:
            status = self.console.status()
            if status is not None:
                return status
            # DDP is dead on the Welcome screen but the socket still takes a
            # raw PS.  Send it while we wait; once the screen clears, the
            # next status call succeeds and the normal walk starts.
            self.console.press_ps_raw()
            if deadline is not None and time.monotonic() >= deadline:
                return None
            # coarse for a 3-minute wait, fine-grained for short ones
            time.sleep(min(3.0, max(0.05, (timeout or 3.0) / 20.0)))

    def wait_for_jail(self, timeout: float):
        deadline = time.monotonic() + timeout
        while time.monotonic() < deadline:
            ok, port = self._jail()
            if ok:
                return True, port
            # GoldHEN's FTP listener is usually up within a second of the
            # chain finishing.  A two-second poll added avoidable latency.
            time.sleep(0.25)
        return False, None

    def hold_jail(self, port: int) -> None:
        """Block on GoldHEN's FTP socket instead of rescanning every second.

        The console closes this TCP connection when it powers off or reboots.
        While it is open the watcher does no DDP queries and opens no new
        probes.  TCP keepalive notices an ungraceful power loss without a
        user-space poll loop.
        """
        host = self.console.host
        if not host:
            return
        sock = None
        try:
            sock = socket.create_connection((host, port), timeout=5)
            sock.setsockopt(socket.SOL_SOCKET, socket.SO_KEEPALIVE, 1)
            for name, value in (
                ("TCP_KEEPIDLE", 10),
                ("TCP_KEEPINTVL", 3),
                ("TCP_KEEPCNT", 3),
            ):
                opt = getattr(socket, name, None)
                if opt is None:
                    continue
                try:
                    sock.setsockopt(socket.IPPROTO_TCP, opt, value)
                except OSError:
                    pass
            sock.settimeout(None)
            LOG.info("jail confirmed; holding port %d until the console "
                     "closes it", port)
            while sock.recv(4096):
                pass
        except OSError as err:
            LOG.debug("jail hold ended: %s", err)
        finally:
            if sock is not None:
                try:
                    sock.close()
                except OSError:
                    pass

    def _x_and_wait(self) -> bool:
        """Press X and wait for the browser's own HTTP request."""
        cfg = self.cfg
        set_state(page_requested_at=None, notify_reported_at=None)
        self.console.key("enter")
        started = time.monotonic()
        deadline = started + max(0.2, cfg.settle_seconds)
        while time.monotonic() < deadline:
            with STATE_LOCK:
                hit = STATE.get("page_requested_at")
            if hit is not None and hit >= started:
                LOG.info("host page requested after %.2fs", hit - started)
                return True
            time.sleep(0.03)
        return False

    def _walk(self, left: int, right: int) -> None:
        cfg = self.cfg
        for _ in range(max(0, left)):
            self.console.key("left")
            time.sleep(cfg.nav_delay_seconds)
        time.sleep(cfg.key_delay_seconds)
        for _ in range(max(0, right)):
            self.console.key("right")
            time.sleep(cfg.key_delay_seconds)
        time.sleep(cfg.key_delay_seconds)

    def open_browser(self, select_user: bool = False) -> None:
        """Drive the XMB to the browser tile.

        The second-screen API refuses to boot system titles (0x25), so the
        only path is the controller: select the user, wait for the strip,
        step right once to NPXS20102 and press X.  There is no Left and no
        Circle.  A cached page can open without an HTTP request, so only a
        different foreground app in DDP status triggers the explicit fallback
        retry.
        """
        cfg = self.cfg
        self.console.reconnect()
        if select_user:
            LOG.info("selecting the user at the login screen")
            self.console.key(cfg.select_user_key)
            time.sleep(cfg.select_user_wait_seconds)

        # There is no quick menu to dismiss on a cold boot.  Selecting the
        # user already put us on the home screen, so do not send PS or Circle
        # at all: either one can move the restored focus before the walk.
        # DDP status takes several seconds while the shell is still settling;
        # after selecting a user there cannot be a foreground app, so skip it.
        running = ""
        if not select_user:
            status = self.console.status() or {}
            running = str(status.get("running-app-titleid") or "").upper()
        if running:
            self.console.key("ps")
            time.sleep(0.5)
        time.sleep(max(0.2, cfg.nav_settle_seconds))

        if cfg.nav_left:
            LOG.info("home screen: left x%d, right x%d, X",
                     cfg.nav_left, cfg.nav_right)
        else:
            LOG.info("home screen: right x%d, X", cfg.nav_right)
        self._walk(cfg.nav_left, cfg.nav_right)
        if self._x_and_wait():
            return

        status = self.console.status() or {}
        running = str(status.get("running-app-titleid") or "").upper()
        LOG.info("after X: foreground %s", running or "none")

        if not cfg.nav_fallback:
            LOG.info("no host request within %.1fs (cached page or wrong tile); "
                     "continuing", cfg.settle_seconds)
            return

        # A cached page can open without any HTTP request.  Only treat the
        # miss as a navigation failure when DDP reports a different foreground
        # app; otherwise let wait_for_jail decide and avoid a pointless sweep
        # on every cached boot.
        if not running:
            # A wrong tile can still be launching when the first DDP reply
            # lands.  Give it one short grace period before assuming this was
            # a cached browser page with no HTTP request.
            time.sleep(1.0)
            status = self.console.status() or {}
            running = str(status.get("running-app-titleid") or "").upper()
            LOG.info("after X + 1s: foreground %s", running or "none")
        if not running or running == BROWSER_TILE_ID:
            LOG.info("no host request within %.1fs; assuming the cached "
                     "browser page opened", cfg.settle_seconds)
            return

        if cfg.nav_fallback_left:
            LOG.warning("navigation opened %s instead of the browser; "
                        "falling back to left x%d, right x%d", running,
                        cfg.nav_fallback_left, cfg.nav_fallback_right)
        else:
            LOG.warning("navigation opened %s instead of the browser; "
                        "retrying right x%d", running,
                        cfg.nav_fallback_right)
        # PS returns from a wrong foreground app to the home screen.  There
        # is no quick menu on this path, so do not send a second PS or Circle.
        self.console.key("ps")
        time.sleep(0.6)
        self._walk(cfg.nav_fallback_left, cfg.nav_fallback_right)
        if self._x_and_wait():
            LOG.info("browser opened on the fallback path")
        else:
            LOG.warning("host page not requested within %.1fs; continuing",
                        cfg.settle_seconds)

    def _drop_stale_virtual_pad(self) -> None:
        """Remove a virtual DualShock left over from an interrupted capture.

        The console prompts "Who's using this controller?" on every boot while
        that pad exists, which stalls the walk.  This is the slopkit service's
        own PAD DISCONNECT command; a physical controller is never touched.
        """
        host = getattr(self.console, "host", "")
        if not host:
            return
        for _ in range(3):
            try:
                with socket.create_connection((host, 9103), 0.4) as sock:
                    sock.settimeout(1.5)
                    sock.sendall(b"PAD DISCONNECT\n")
                    try:
                        sock.recv(256)
                    except OSError:
                        pass
                LOG.info("removed the stale virtual pad")
                return
            except OSError:
                time.sleep(0.2)

    # -- one pass ---------------------------------------------------------
    def run_once(self, wait_for_console: bool = True) -> bool:
        cfg = self.cfg
        set_state(state="waiting", last_attempt=time.time())

        status = (self.wait_for_console(cfg.console_wait_seconds)
                  if wait_for_console else self.console.status())
        if status is None:
            LOG.warning("console did not appear on the LAN")
            set_state(state="offline", jailbroken=False)
            return False

        host = self.console.host
        set_state(host=host)
        t0 = time.monotonic()
        LOG.info("console %s: %s / %s", host,
                 status.get("status_code"),
                 status.get("running-app-name") or status.get("running-app-titleid"))

        if is_standby(status):
            if not cfg.wake_from_standby:
                LOG.warning("console is in standby "
                            "(set automation.wake_from_standby = true to wake it)")
                set_state(state="standby", jailbroken=False)
                return False
            LOG.info("console in standby; waking it")
            self.console.wake()
            status = self.wait_for_console(cfg.console_wait_seconds)
            if status is None:
                LOG.warning("console did not wake")
                set_state(state="offline", jailbroken=False)
                return False

        ok, port = self._jail()
        if ok:
            LOG.info("already jailbroken (port %s open) - nothing to do", port)
            set_state(state="jailbroken", jailbroken=True)
            return True

        # The browser is about to be opened.  A previous boot's state must
        # not make the host page answer with the "done" page before this
        # attempt can run.
        set_state(jailbroken=False)

        if self._is_game(status) and not cfg.force:
            LOG.warning("an app is running (%s); refusing to send input "
                        "(set automation.force = true to override)",
                        status.get("running-app-titleid"))
            set_state(state="skipped-game", jailbroken=False)
            return False

        time.sleep(cfg.boot_settle_seconds)

        LOG.info("picking the user and walking to the browser tile (%s)",
                 BROWSER_TILE_ID)
        self.open_browser(select_user=True)

        for attempt in range(1, max(1, cfg.attempts) + 1):
            set_state(state="exploiting", attempts=attempt)
            LOG.info("attempt %d/%d: pressing %s on the page", attempt,
                     cfg.attempts, "+".join(cfg.press_keys))
            for key in cfg.press_keys:
                self.console.key(key)
                time.sleep(0.4)

            ok, port = self.wait_for_jail(cfg.jail_timeout_seconds)
            if ok:
                LOG.info("jailbreak is up (port %s open) in %.0fs",
                         port, time.monotonic() - t0)
                if cfg.close_after_jail:
                    # The page posts its toast after GoldHEN's; keep the
                    # browser alive long enough for that write, then leave.
                    if cfg.post_jail_notify_seconds > 0:
                        LOG.info("waiting up to %.1fs for the slopbreak "
                                 "notification",
                                 cfg.post_jail_notify_seconds)
                        deadline = (time.monotonic()
                                    + cfg.post_jail_notify_seconds)
                        while time.monotonic() < deadline:
                            with STATE_LOCK:
                                reported = STATE.get("notify_reported_at")
                            if reported is not None and reported >= t0:
                                # Give the notification service a moment to
                                # put the toast on screen before PS.
                                time.sleep(0.8)
                                break
                            time.sleep(0.05)
                        else:
                            LOG.warning("no page notification report; "
                                        "closing anyway")
                    LOG.info("leaving the browser (PS)")
                    self.console.key("ps")
                self._drop_stale_virtual_pad()
                set_state(state="jailbroken", jailbroken=True,
                          last_success=time.time(), last_error=None)
                return True

            LOG.warning("attempt %d failed after %gs",
                        attempt, cfg.jail_timeout_seconds)
            set_state(state="retrying", jailbroken=False)
            if attempt < cfg.attempts:
                time.sleep(cfg.retry_delay_seconds)
                self.open_browser(select_user=False)

        LOG.error("giving up after %d attempt(s)", cfg.attempts)
        set_state(state="failed", jailbroken=False,
                  last_error="exploit did not come up")
        return False

    # -- service loop -----------------------------------------------------
    def watch(self):
        cfg = self.cfg
        LOG.info("watch mode: %.0fs discovery poll; polling stops once "
                 "jailbroken", cfg.poll_seconds)
        while True:
            try:
                status = self.console.status()
                if status is None:
                    set_state(state="offline", jailbroken=False)
                    LOG.debug("console offline")
                    time.sleep(cfg.poll_seconds)
                    continue

                host = self.console.host
                set_state(host=host)

                if is_standby(status):
                    LOG.debug("console in standby")
                    set_state(state="standby", jailbroken=False)
                    if cfg.wake_from_standby:
                        LOG.info("waking console")
                        self.console.wake()
                    time.sleep(cfg.poll_seconds)
                    continue

                ok, port = self._jail()
                if ok:
                    if not STATE["jailbroken"]:
                        LOG.info("jailbroken and idle (port %s open)", port)
                    set_state(state="jailbroken", jailbroken=True)
                    # GoldHEN FTP is the liveness signal.  Hold the socket
                    # instead of polling DDP and 2121 every second; the
                    # console closing it means it powered off or rebooted.
                    if port == 2121:
                        self.hold_jail(port)
                        LOG.info("console closed the jail connection; "
                                 "resuming discovery")
                    else:
                        time.sleep(cfg.poll_seconds)
                    continue

                if self._is_game(status) and not cfg.force:
                    set_state(state="skipped-game", jailbroken=False)
                    time.sleep(cfg.poll_seconds)
                    continue

                self.run_once(wait_for_console=False)
            except ConsoleError as err:
                LOG.error("%s", err)
                set_state(state="error", last_error=str(err))
            except Exception as err:  # keep the service alive
                LOG.exception("unexpected error: %s", err)
                set_state(state="error", last_error=str(err))
            time.sleep(cfg.poll_seconds)


# --------------------------------------------------------------------------
# pairing and diagnostics
# --------------------------------------------------------------------------

def do_pair(cfg: Config, config_path: Path, pin: str, credential: str,
            ftp_port: int = 2121, capture: bool = False) -> int:
    from pyps4_2ndscreen.helpers import Helper
    from pyps4_2ndscreen.ddp import search

    if not credential:
        if cfg.host:
            try:
                from harvest_credential import harvest
                found = harvest(cfg.host, ftp_port)
            except Exception as err:
                LOG.debug("could not harvest over FTP: %s", err)
                found = None
            if found:
                _, credential, _ = found
                LOG.info("harvested the account credential over FTP; "
                         "no phone app needed")
        if not credential and capture:
            from pyps4_2ndscreen.credential import Credentials
            LOG.info("waiting up to 120s for the phone app to hand over a "
                     "credential (--capture)")
            credential = Credentials(cfg.device_name).listen(timeout=120)
        if not credential:
            LOG.error("no credential. Jailbreak the console once (open the "
                      "browser, run the host page), then re-run this "
                      "command: it reads the credential over GoldHEN FTP. "
                      "The phone app is not required.")
            return 2

    devices = [d for d in search(timeout=3)
               if d.get("host-type", "PS4") == "PS4"]
    if not devices:
        LOG.error("no PS4 found; is it on and on the same LAN?")
        return 2
    host = cfg.host or str(devices[0]["host-ip"])
    LOG.info("pairing with %s (%s)", host, devices[0].get("host-name"))

    if pin:
        helper = Helper()
        is_ready, is_login = helper.link(host, credential, pin,
                                         device_name=cfg.device_name,
                                         port=cfg.udp_port)
    else:
        # Helper.link rejects an empty PIN, but a registered console accepts
        # an empty one: the credential alone is enough once this console has
        # a device registered. Removing the device revokes that until a PIN
        # from the console's own Add Device screen registers it again.
        from pyps4_2ndscreen.ps4 import Ps4Legacy
        ps4 = Ps4Legacy(host, credential, device_name=cfg.device_name,
                        auto_close=False)
        is_ready = is_login = False
        try:
            ps4.open()
            is_ready = True
            is_login = bool(ps4.login(""))
        except Exception as err:
            LOG.debug("login without a PIN failed: %s", err)
        finally:
            try:
                ps4.close()
            except Exception:
                pass
    if not is_ready:
        LOG.error("console not reachable for login (must be fully on)")
        return 2
    if not is_login:
        LOG.error("login refused: the console did not accept this device. If "
                  "it was removed under Settings > Mobile App Connection "
                  "Settings, open Add Device there and re-run with "
                  "--pin <code shown on the TV>; no phone app is needed. "
                  "Otherwise the console is in standby or the credential "
                  "belongs to another account.")
        return 2

    side = config_path.parent / "credentials.json"
    side.write_text(json.dumps(
        {"host": host, "credential": credential,
         "device_name": cfg.device_name}, indent=2) + "\n")
    try:
        os.chmod(side, 0o600)
    except OSError as err:
        LOG.debug("could not chmod %s: %s", side, err)
    LOG.info("paired; credentials written to %s", side)
    return 0


def do_probe(cfg: Config) -> int:
    print("config:      host=%r name=%r credential=%s device=%r"
          % (cfg.host, cfg.host_name,
             "set" if cfg.credential else "MISSING", cfg.device_name))
    print("host page:   serve=%s root=%s exploit_url=%s"
          % (cfg.serve, Path(cfg.root).resolve(), cfg.exploit_url or "-"))
    print("bookmark:    http://%s:%d/" % (lan_ip(), cfg.http_port))
    print()

    try:
        from pyps4_2ndscreen.ddp import search
    except Exception as err:
        print("pyps4-2ndscreen not importable: %s" % err)
        return 2

    devices = [d for d in search(timeout=3)
               if d.get("host-type", "PS4") == "PS4"]
    if not devices:
        print("no PS4 answered the DDP search")
        return 1

    print("discovered %d console(s):" % len(devices))
    for d in devices:
        print("  %-15s %-20s %s"
              % (d.get("host-ip"), d.get("host-name"), d.get("status_code")))

    if cfg.credential:
        try:
            from pyps4_2ndscreen.ps4 import Ps4Legacy
            ps4 = Ps4Legacy(cfg.host or devices[0]["host-ip"], cfg.credential,
                            device_name=cfg.device_name, port=cfg.udp_port)
            st = ps4.get_status()
            if st:
                print("\nstatus: %s / running %s (%s)"
                      % (st.get("status_code"),
                         st.get("running-app-name"),
                         st.get("running-app-titleid")))
        except Exception as err:
            print("\nstatus check failed: %s" % err)

    host = cfg.host or devices[0]["host-ip"]
    probe = PortProbe(cfg.jail_ports)
    ok, port = probe(host)
    print("\njailbreak probe: %s%s"
          % ("UP on port %s" % port if ok else "down",
             "" if cfg.jail_ports else " (no ports configured)"))
    return 0


# --------------------------------------------------------------------------
# main
# --------------------------------------------------------------------------

def setup_logging(cfg: Config, verbose: bool):
    level = logging.DEBUG if verbose else getattr(
        logging, cfg.log_level, logging.INFO)
    handlers = [logging.StreamHandler(sys.stdout)]
    if cfg.log_file:
        handlers.append(logging.FileHandler(cfg.log_file))
    logging.basicConfig(
        level=level,
        format="%(asctime)s %(levelname)-7s %(message)s",
        datefmt="%H:%M:%S",
        handlers=handlers,
        force=True,
    )


# --------------------------------------------------------------------------
# derive the browser slot from the console's own database
# --------------------------------------------------------------------------

DB_PATHS = ("/system_data/priv/mms/app.db", "/user/app/app.db")


def ftp_get_db(host: str, ftp_port: int = 2121,
               timeout: float = 20.0):
    """Return (bytes, remote_path) for the console's app.db over FTP."""
    ftp = ftplib.FTP()
    ftp.connect(host, ftp_port, timeout=timeout)
    ftp.login()
    data = used = None
    for path in DB_PATHS:
        buf = io.BytesIO()
        try:
            ftp.retrbinary("RETR " + path, buf.write)
            data, used = buf.getvalue(), path
            break
        except ftplib.error_perm:
            continue
    ftp.quit()
    if data is None:
        raise RuntimeError("no app.db over FTP; is the console jailbroken?")
    return data, used


def derive_browser_index(host: str, ftp_port: int = 2121,
                         timeout: float = 20.0):
    """Return (slot, tiles_before, strip_length) for the browser tile.

    The console refuses to boot system titles over DDP (0x25) and never
    executes link rows, so X on the focused browser tile is the only entry.
    Its slot differs per console, so read the order from the console's own
    app.db instead of hardcoding it. Read-only: nothing is written.
    """
    data, _ = ftp_get_db(host, ftp_port, timeout)

    with tempfile.NamedTemporaryFile(suffix=".db", delete=False) as fh:
        fh.write(data)
        tmp = fh.name
    try:
        con = sqlite3.connect(tmp)
        tables = [r[0] for r in con.execute(
            "SELECT name FROM sqlite_master WHERE type='table' "
            "AND name LIKE 'tbl_appbrowse%'")]
        found = {}
        for table in tables:
            rows = list(con.execute(
                "SELECT sortPriority, titleId, titleName FROM %s "
                "WHERE visible=1 AND (parentFolderId IS NULL "
                "OR parentFolderId='') ORDER BY sortPriority, titleId" % table))
            for i, row in enumerate(rows):
                if row[1] == BROWSER_TILE_ID:
                    found[table] = (i, rows[:i], len(rows))
        con.close()
    finally:
        os.unlink(tmp)

    if not found:
        raise RuntimeError("%s is not a visible tile in app.db" % BROWSER_TILE_ID)
    slots = {v[0] for v in found.values()}
    if len(slots) != 1:
        raise RuntimeError("browse tables disagree on the browser slot: %r" % found)
    slot, before, total = next(iter(found.values()))
    return slot, before, total


def _patch_table(con, table: str):
    """Force NPXS20102 to slot 3 and name it Enable GoldHEN.

    sortPriority and titleName are the only columns written. If the browser
    is already third with a strict gap around it and already named, nothing
    is touched. When there is no integer gap between slots 2 and 3, the
    tiles after the browser are shifted up by the smallest amount,
    preserving their relative order.
    """
    browser = con.execute(
        "SELECT sortPriority, visible, parentFolderId, titleName FROM %s "
        "WHERE titleId=?" % table, (BROWSER_TILE_ID,)).fetchone()
    if browser is None:
        return None
    current, visible, parent, title = browser
    rename = str(title or "") != BROWSER_TITLE_NAME
    in_strip = bool(visible) and not parent
    rows = list(con.execute(
        "SELECT titleId, sortPriority FROM %s WHERE visible=1 AND "
        "(parentFolderId IS NULL OR parentFolderId='') "
        "ORDER BY sortPriority, titleId" % table))
    ids = [r[0] for r in rows]
    old = ids.index(BROWSER_TILE_ID) if BROWSER_TILE_ID in ids else None
    others = [r for r in rows if r[0] != BROWSER_TILE_ID]
    first_two, rest = others[:2], others[2:]

    if in_strip and old == 2:
        above = first_two[-1][1] if first_two else None
        below = rest[0][1] if rest else None
        if ((above is None or above < current) and
                (below is None or current < below)):
            if rename:
                con.execute(
                    "UPDATE %s SET titleName=? WHERE titleId=?" % table,
                    (BROWSER_TITLE_NAME, BROWSER_TILE_ID))
            return old, current, 0, len(rows), False, rename

    if len(first_two) < 2:
        target = (first_two[-1][1] + 1) if first_two else 0
        shift = 0
    else:
        second = first_two[-1][1]
        third = rest[0][1] if rest else second + 2
        if third - second >= 2:
            target, shift = second + 1, 0
        else:
            shift = (second + 2) - third
            for tid, prio in rest:
                con.execute("UPDATE %s SET sortPriority=? WHERE titleId=?" % table,
                            (prio + shift, tid))
            target = second + 1

    con.execute(
        "UPDATE %s SET sortPriority=?, titleName=?, visible=1, "
        "parentFolderId=NULL, positionInFolder=NULL WHERE titleId=?" % table,
        (target, BROWSER_TITLE_NAME, BROWSER_TILE_ID))
    return old, target, shift, len(rows), True, rename


def patch_browser_slot(host: str, ftp_port: int = 2121,
                       dry_run: bool = False, timeout: float = 20.0,
                       icon_dir: str | Path | None = None):
    """Move the browser to slot 3, rename it, and install the GoldHEN icon.

    Returns (report, icons, changed, patched_bytes).  The DB is written with
    the titleName and sortPriority together, then both the standard and 4K
    icons are backed up and replaced.  A pre-patch copy of every file is
    stored on the console and beside the local backup before it is replaced.
    """
    original, remote = ftp_get_db(host, ftp_port, timeout)
    with tempfile.NamedTemporaryFile(suffix=".db", delete=False) as fh:
        fh.write(original)
        tmp = fh.name
    try:
        con = sqlite3.connect(tmp)
        tables = [r[0] for r in con.execute(
            "SELECT name FROM sqlite_master WHERE type='table' "
            "AND name LIKE 'tbl_appbrowse%'")]
        report, changed = [], False
        for table in tables:
            result = _patch_table(con, table)
            if result:
                old, target, shift, total, wrote, renamed = result
                report.append((table, old, target, shift, total, wrote, renamed))
                changed = changed or wrote or renamed
        if changed:
            con.commit()
            integrity = con.execute("PRAGMA integrity_check").fetchone()[0]
            if integrity != "ok":
                raise RuntimeError("patched db failed integrity: %s" % integrity)
        con.close()
        patched = Path(tmp).read_bytes()
    finally:
        os.unlink(tmp)

    base = Path(icon_dir) if icon_dir else BROWSER_ICON_DIR
    icons = []
    for remote_name, local_name in BROWSER_ICON_FILES:
        local = base / local_name
        remote_icon = BROWSER_REMOTE_ICON_DIR + "/" + remote_name
        wanted = local.read_bytes() if local.is_file() else None
        icons.append((remote_name, remote_icon, local, wanted))

    if dry_run:
        return (report, [(name, remote_icon, None, local, wanted)
                         for name, remote_icon, local, wanted in icons],
                changed, patched)

    ftp = ftplib.FTP()
    ftp.connect(host, ftp_port, timeout=timeout)
    ftp.login()
    stamp = time.strftime("%Y%m%d-%H%M%S")
    try:
        if changed:
            pre = remote + ".pre_slot3_" + stamp
            ftp.storbinary("STOR " + pre, io.BytesIO(original))
            ftp.storbinary("STOR " + remote, io.BytesIO(patched))
            check = io.BytesIO()
            ftp.retrbinary("RETR " + remote, check.write)
            if check.getvalue() != patched:
                raise RuntimeError("upload verification failed; pre-patch copy is %s" % pre)
            LOG.info("pre-patch copy on console: %s", pre)
            backup = Path.home() / "Desktop" / "ps4-db-backup"
            if backup.is_dir():
                (backup / ("app.db.pre_slot3." + stamp + ".bak")).write_bytes(original)

        icon_report = []
        backup = Path.home() / "Desktop" / "ps4-db-backup"
        for name, remote_icon, local, wanted in icons:
            if wanted is None:
                LOG.warning("icon asset missing: %s", local)
                icon_report.append((name, remote_icon, None, local, None))
                continue
            old = io.BytesIO()
            try:
                ftp.retrbinary("RETR " + remote_icon, old.write)
                previous = old.getvalue()
            except ftplib.error_perm:
                previous = None
            if previous == wanted:
                icon_report.append((name, remote_icon, False, local, wanted))
                continue
            if previous is not None:
                pre = remote_icon + ".pre_goldhen_" + stamp
                ftp.storbinary("STOR " + pre, io.BytesIO(previous))
                if backup.is_dir():
                    (backup / (name + ".pre_goldhen_" + stamp + ".bak")).write_bytes(previous)
            ftp.storbinary("STOR " + remote_icon, io.BytesIO(wanted))
            check = io.BytesIO()
            ftp.retrbinary("RETR " + remote_icon, check.write)
            if check.getvalue() != wanted:
                raise RuntimeError("icon upload verification failed: %s" % remote_icon)
            icon_report.append((name, remote_icon, True, local, wanted))
    finally:
        ftp.quit()
    return report, icon_report, changed, patched


BROWSER_PROFILE_DBS = (
    ("webbrowser_history.db", True),
    ("webbrowser_bookmark.db", True),
    ("webbrowser_frequency.db", False),
)


def _browser_db_with_local_start(raw: bytes, url: str, now: str,
                                 newest: bool) -> bytes:
    """Point the browser's last-used/history rows at the local host.

    The browser restores more than endhistory.txt: on this firmware the latest
    history row is enough to bring back raw13g even after endhistory.txt is
    changed.  Rewrite the raw13g rows and (for history/bookmarks) make the
    newest row the local page, then verify SQLite is still healthy.  The
    original bytes are returned unchanged when there is nothing to do.
    """
    with tempfile.NamedTemporaryFile(suffix=".db", delete=False) as fh:
        fh.write(raw)
        tmp = fh.name
    try:
        con = sqlite3.connect(tmp)
        changed = 0
        tables = [r[0] for r in con.execute(
            "SELECT name FROM sqlite_master WHERE type='table'")]
        for table in tables:
            cols = {r[1] for r in con.execute("PRAGMA table_info(%s)" % table)}
            if not {"id", "url"} <= cols:
                continue
            sets = ["url=?", "title=?"]
            values = [url, BROWSER_TITLE_NAME]
            if "lastaccess_time" in cols:
                sets.append("lastaccess_time=?")
                values.append(now)
            if "update_time" in cols:
                sets.append("update_time=?")
                values.append(now)
            cur = con.execute(
                "UPDATE %s SET %s WHERE url LIKE ?" % (table, ", ".join(sets)),
                values + ["%raw13g.github.io%"])
            changed += cur.rowcount
            if newest:
                order = "lastaccess_time DESC, id DESC" if \
                    "lastaccess_time" in cols else "id DESC"
                row = con.execute(
                    "SELECT id, url FROM %s ORDER BY %s LIMIT 1" %
                    (table, order)).fetchone()
                if row is not None and row[1] != url:
                    con.execute(
                        "UPDATE %s SET %s WHERE id=?" %
                        (table, ", ".join(sets)), values + [row[0]])
                    changed += 1
        if not changed:
            con.close()
            return raw
        con.commit()
        integrity = con.execute("PRAGMA integrity_check").fetchone()[0]
        if integrity != "ok":
            raise RuntimeError("browser database failed integrity: %s" % integrity)
        con.close()
        return Path(tmp).read_bytes()
    finally:
        os.unlink(tmp)


def point_browser_at_host(host: str, url: str, ftp_port: int = 2121,
                          timeout: float = 20.0) -> list[tuple[str, list[str]]]:
    """Make the local host the PS4 browser's restored start page.

    Run only after the browser is killed/closed: the browser rewrites these
    files from its in-memory state on exit, so patching while it is open is a
    no-op.  Every changed file gets a pre_slopchain_ backup on the console and
    is read back before this returns.  Returns [(profile, changed files)].
    """
    ftp = ftplib.FTP()
    ftp.connect(host, ftp_port, timeout=timeout)
    ftp.login()
    stamp = time.strftime("%Y%m%d-%H%M%S")
    now = time.strftime("%Y-%m-%dT%H:%M:%S")
    results: list[tuple[str, list[str]]] = []

    def get(path: str) -> bytes:
        buf = io.BytesIO()
        ftp.retrbinary("RETR " + path, buf.write)
        return buf.getvalue()

    def put(path: str, data: bytes) -> None:
        ftp.storbinary("STOR " + path, io.BytesIO(data))
        if get(path) != data:
            raise RuntimeError("upload verification failed: %s" % path)

    try:
        for entry in ftp.nlst("/user/home"):
            profile = Path(entry).name
            base = "/user/home/%s/webbrowser" % profile
            try:
                files = {Path(name).name for name in ftp.nlst(base)}
            except ftplib.error_perm:
                continue
            if "endhistory.txt" not in files:
                continue

            changed: list[str] = []
            for name, newest in BROWSER_PROFILE_DBS:
                if name not in files:
                    continue
                path = base + "/" + name
                original = get(path)
                patched = _browser_db_with_local_start(original, url, now,
                                                       newest)
                if patched == original:
                    continue
                put(path + ".pre_slopchain_" + stamp, original)
                put(path, patched)
                changed.append(name)

            path = base + "/endhistory.txt"
            original = get(path)
            lines = original.decode("utf-8", "replace").splitlines()
            replaced = False
            for i, line in enumerate(lines):
                if line.startswith("url=") and line.strip() != "url=":
                    if line != "url=" + url:
                        lines[i] = "url=" + url
                        replaced = True
                    break
            if replaced:
                patched = ("\r\n".join(lines) + "\r\n").encode("utf-8")
                put(path + ".pre_slopchain_" + stamp, original)
                put(path, patched)
                changed.append("endhistory.txt")
            results.append((profile, changed))
    finally:
        ftp.quit()
    return results


def write_nav_config(path: Path, nav_left: int, nav_right: int) -> None:
    """Rewrite nav_left/nav_right under [automation], keeping comments."""
    text = path.read_text() if path.exists() else ""
    out, section = [], ""
    seen = {"nav_left": False, "nav_right": False}
    for line in text.splitlines():
        stripped = line.strip()
        if stripped.startswith("[") and stripped.endswith("]"):
            section = stripped[1:-1]
        m = re.match(r"^(\s*)(nav_left|nav_right)\s*=", line)
        if m and section == "automation":
            key = m.group(2)
            value = nav_left if key == "nav_left" else nav_right
            out.append("%s%s = %d" % (m.group(1), key, value))
            seen[key] = True
        else:
            out.append(line)
    if not all(seen.values()):
        if "[automation]" not in text:
            out += ["", "[automation]"]
        for key, value in (("nav_left", nav_left), ("nav_right", nav_right)):
            if not seen[key]:
                out.append("%s = %d" % (key, value))
    path.write_text("\n".join(out) + "\n")


def parse_args(argv=None):
    p = argparse.ArgumentParser(
        description="Automatically jailbreak a PS4 from the LAN.")
    p.add_argument("--config", default="config.toml",
                   help="TOML config (default: config.toml)")
    p.add_argument("--host", help="console IP (overrides config)")
    p.add_argument("--once", action="store_true",
                   help="single attempt, then exit (0 = jailbroken)")
    p.add_argument("--probe", action="store_true",
                   help="show discovery, status and jailbreak ports")
    p.add_argument("--derive-index", action="store_true",
                   help="read app.db over FTP and write the right-only nav values "
                        "for this console (needs a jailbroken console)")
    p.add_argument("--patch-browser-slot", action="store_true",
                   help="rewrite app.db so the browser is the third visible "
                        "tile; other tiles keep their order (reboot needed)")
    p.add_argument("--dry-run", action="store_true",
                   help="with --patch-browser-slot: plan only, do not upload")
    p.add_argument("--ftp-port", type=int, default=2121,
                   help="GoldHEN FTP port for --derive-index (default 2121)")
    p.add_argument("--pair", action="store_true",
                   help="one-time setup: harvest the credential over FTP and "
                        "verify the login (no phone app needed)")
    p.add_argument("--pin", default="",
                   help="optional 8-digit PIN from Add Device; only needed if "
                        "the console refuses the credential")
    p.add_argument("--capture", action="store_true",
                   help="with --pair: wait for the phone app to hand over a "
                        "credential (legacy fallback; normally unnecessary)")
    p.add_argument("--credential", default="",
                   help="reuse an existing user-credential string")
    p.add_argument("--simulate", action="store_true",
                   help="run against a scripted console (self-test)")
    p.add_argument("--simulate-fail", action="store_true",
                   help="with --simulate: the exploit never succeeds")
    p.add_argument("--no-serve", action="store_true",
                   help="do not start the host page server")
    p.add_argument("-v", "--verbose", action="store_true")
    return p.parse_args(argv)


def main(argv=None) -> int:
    args = parse_args(argv)
    config_path = Path(args.config).resolve()
    cfg = load_config(config_path)
    load_credentials(cfg, config_path)
    if args.host:
        cfg.host = args.host
    if args.no_serve:
        cfg.serve = False
    setup_logging(cfg, args.verbose)

    if args.pair:
        pin = (args.pin or "").replace(" ", "")
        if pin and (not pin.isdigit() or len(pin) != 8):
            LOG.error("--pin must be the 8 digits shown by "
                      "Settings > Mobile App Connection Settings > Add Device")
            return 2
        return do_pair(cfg, config_path, pin, args.credential,
                       args.ftp_port, args.capture)

    if args.probe:
        return do_probe(cfg)

    if args.patch_browser_slot:
        if not cfg.host:
            LOG.error("--patch-browser-slot needs --host or console.host")
            return 2
        try:
            report, icons, changed, _ = patch_browser_slot(
                cfg.host, args.ftp_port, dry_run=args.dry_run)
        except Exception as err:
            LOG.error("cannot patch the browser tile: %s", err)
            return 2
        for table, old, target, shift, total, wrote, renamed in report:
            was = ("slot %d" % (old + 1)) if old is not None else "off-strip"
            now = 3 if wrote or old is None else old + 1
            print("  %s: browser was %s of %d -> slot %d%s%s" % (
                table, was, total, now,
                " (shifted %d later tile(s))" % shift if shift else "",
                ", renamed" if renamed else ""))
        for name, remote_icon, icon_changed, local, wanted in icons:
            if wanted is None:
                print("  %s: local icon missing (%s); icon not changed" %
                      (name, local))
            elif icon_changed is False:
                print("  %s: already up to date" % name)
            elif args.dry_run:
                print("  %s: would install %s (%d bytes)" %
                      (name, local.name, len(wanted)))
            else:
                print("  %s: installed %s (%d bytes)" %
                      (name, local.name, len(wanted)))
        if not changed:
            print("browser already in slot 3 and named Enable GoldHEN; "
                  "database unchanged")
        elif args.dry_run:
            print("dry run: database and icons not written")
        else:
            print("browser tile patched; reboot the console to load the "
                  "new name and icons")
        return 0

    if args.derive_index:
        if not cfg.host:
            LOG.error("--derive-index needs --host or console.host in the config")
            return 2
        try:
            slot, before, total = derive_browser_index(cfg.host, args.ftp_port)
        except Exception as err:
            LOG.error("cannot derive the browser slot: %s", err)
            return 2
        nav_left = 0
        # The verified home-screen focus is one tile before the browser; the
        # measured normal path is one Right, not slot presses or a left clamp.
        nav_right = 1
        write_nav_config(config_path, nav_left, nav_right)
        LOG.info("browser tile is visible slot %d of %d; wrote the right-only "
                 "path (nav_left=%d, nav_right=%d) to %s", slot, total, nav_left,
                 nav_right, config_path)
        for i, (prio, tid, name) in enumerate(before):
            print("  slot %d: %s (%s, priority %d)" % (i, name, tid, prio))
        print("  slot %d: %s <- browser" % (slot, BROWSER_TILE_ID))
        return 0

    simulating = args.simulate or args.simulate_fail
    if simulating:
        console = SimConsole(fail=args.simulate_fail)
        probe = SimProbe(fail=args.simulate_fail)
        cfg.serve = False
        cfg.settle_seconds = 0.05
        cfg.select_user_wait_seconds = 0.05
        cfg.boot_settle_seconds = 0.05
        cfg.key_delay_seconds = 0.01
        cfg.nav_left = 0
        cfg.nav_right = 1
        cfg.jail_timeout_seconds = 0.2
        cfg.retry_delay_seconds = 0.05
        cfg.console_wait_seconds = 5.0
        cfg.poll_seconds = 0.1
    else:
        if not cfg.credential:
            LOG.error("no credential. Pair once: python autojb.py --pair --pin XXXXXXXX")
            return 2
        console = RealConsole(cfg)
        probe = PortProbe(cfg.jail_ports)

    server = None
    if cfg.serve:
        try:
            server = HostServer(cfg)
            server.start()
        except OSError as err:
            LOG.error("cannot serve host page on %s:%d: %s",
                      cfg.bind, cfg.http_port, err)
            return 2

    orch = Orchestrator(cfg, console, probe)

    def _stop(signum, frame):
        LOG.info("signal %s, stopping", signum)
        if server:
            server.stop()
        raise SystemExit(0)

    signal.signal(signal.SIGINT, _stop)
    signal.signal(signal.SIGTERM, _stop)

    try:
        if args.once or simulating:
            return 0 if orch.run_once(wait_for_console=True) else 1
        orch.watch()
        return 0
    finally:
        if server:
            server.stop()


if __name__ == "__main__":
    sys.exit(main())
