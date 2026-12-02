"""High-level PS4 operations used by both the CLI and the MCP server."""

from __future__ import annotations

import hashlib
import os
import posixpath
import re
import time
from dataclasses import dataclass, field
from pathlib import Path, PurePosixPath
from typing import Callable

from .client import (ConsoleFTP, KlogClient, MissingFile, NoReply, PayloadLoader,
                     ProtocolError, ReloadError, RemoteFile, ScreenshotError,
                     ServerError, ServiceClient, SlopvisorError, Unreachable)
from .discovery import discover_console

BUTTONS = {
    "l3": 0x00000002,
    "r3": 0x00000004,
    "options": 0x00000008,
    "up": 0x00000010,
    "right": 0x00000020,
    "down": 0x00000040,
    "left": 0x00000080,
    "l2": 0x00000100,
    "r2": 0x00000200,
    "l1": 0x00000400,
    "r1": 0x00000800,
    "triangle": 0x00001000,
    "circle": 0x00002000,
    "cross": 0x00004000,
    "square": 0x00008000,
    "ps": 0x00010000,
    "share": 0x00000001,
    "touchpad": 0x00100000,
}
BUTTON_ALIASES = {
    "x": "cross",
    "a": "cross",
    "o": "circle",
    "b": "circle",
    "select": "share",
    "start": "options",
    "touch": "touchpad",
}


PROTECTED_PATHS = ("/data/acnh", "/user/data/acnh")
_TITLE_RE = re.compile(r"[A-Z0-9]{9}\Z")
AUTORUN_PAYLOAD = "/user/data/payloads/slopvisor.elf"
PAYLOAD_COPIES = ("/data/payloads/slopvisor.elf", AUTORUN_PAYLOAD)
RELOAD_STATE_PATHS = ("/user/data/slopvisor/reload-state",
                      "/data/slopvisor/reload-state")
HANDOFF_PATHS = ("/user/data/slopvisor/handoff",
                 "/user/data/slopvisor/handoff.recovery",
                 "/data/slopvisor/handoff",
                 "/data/slopvisor/handoff.recovery")
CLAIM_PATHS = ("/user/data/slopvisor/claim", "/data/slopvisor/claim")
LAST_GOOD_PATH = "/user/data/slopvisor/last-good"
MAX_PAYLOAD_BYTES = 4 * 1024 * 1024
# file_download defaults: a save_to target may be a system library or log of
# several megabytes, while inline text is returned truncated anyway.
INLINE_DOWNLOAD_BYTES = 1024 * 1024
MAX_DOWNLOAD_BYTES = 16 * 1024 * 1024

_BUILD_RE = re.compile(
    rb"slopvisor-(?:b\d{5}|\d+\.\d+\.\d+(?:-[A-Za-z0-9.]+)?)")


def _kv(text: str | None) -> dict[str, str]:
    """Parse the payload's whitespace-separated key=value evidence files."""
    fields: dict[str, str] = {}
    if not text:
        return fields
    for part in text.replace("\n", " ").split():
        if "=" in part:
            key, value = part.split("=", 1)
            fields[key] = value
    return fields


def _token_matches(text: str | None, token: str) -> bool:
    return _kv(text).get("token") == str(token)


def payload_build_bytes(data: bytes) -> str | None:
    matches = _BUILD_RE.findall(data)
    return matches[-1].decode("ascii", "replace") if matches else None


def local_payload_build() -> str | None:
    """Return the build string embedded in this checkout's payload ELF."""
    path = Path(__file__).resolve().parent.parent / "payload" / "slopvisor.elf"
    try:
        data = path.read_bytes()
    except OSError:
        return None
    return payload_build_bytes(data)


def checked_remote(path: str) -> str:
    """Normalize an absolute console path and reject the protected ACNH tree.

    Normalization happens before the protected-prefix check. Without that, a
    path such as ``/data/tmp/../../data/acnh/game`` reached the FTP server even
    though its literal prefix was not protected. Control characters are also
    rejected so a path cannot inject another FTP or service command.
    """
    raw = str(path)
    if any(ord(char) < 0x20 or ord(char) == 0x7F for char in raw):
        raise SlopvisorError("console path contains a control character")
    if len(raw) > 512:
        raise SlopvisorError("console path is longer than 512 characters")
    if not raw.startswith("/"):
        raise SlopvisorError(f"console path must be absolute: {path}")
    normalized = posixpath.normpath(raw)
    text = "/" + normalized.lstrip("/")
    lowered = text.casefold()
    for prefix in PROTECTED_PATHS:
        if lowered == prefix or lowered.startswith(prefix + "/"):
            raise SlopvisorError(f"refusing protected console path: {path}")
    return text


def checked_title(title: str) -> str:
    """Return a PS4 title id after enforcing the payload's title syntax."""
    text = str(title)
    if not _TITLE_RE.fullmatch(text):
        raise SlopvisorError(
            "title_id must be 9 uppercase letters or digits, for example CUSA12345")
    return text


def button_mask(value: str | int | None) -> int:
    if value is None or value == "":
        return 0
    if isinstance(value, int):
        return value & 0xFFFFFFFF
    text = value.strip().lower()
    if text in ("0", "none", "neutral"):
        return 0
    if text.startswith("0x"):
        return int(text, 16) & 0xFFFFFFFF
    if text.isdigit():
        return int(text) & 0xFFFFFFFF
    mask = 0
    for part in text.replace(",", "+").split("+"):
        part = part.strip()
        if not part:
            continue
        part = BUTTON_ALIASES.get(part, part)
        if part not in BUTTONS:
            raise ValueError(f"unknown button {part!r}; known: {', '.join(sorted(BUTTONS))}")
        mask |= BUTTONS[part]
    return mask


def buttons_text(mask: int) -> str:
    names = [name for name, bit in BUTTONS.items() if mask & bit]
    leftover = mask & ~sum(BUTTONS.values())
    if leftover:
        names.append(f"0x{leftover:x}")
    return "+".join(names) if names else "none"


def _mix(default: str, value: str | None) -> str:
    return default if value is None or value == "" else value


@dataclass
class Config:
    host: str
    port: int = 9103
    ftp_port: int = 2121
    ftp_user: str = "anonymous"
    ftp_password: str = ""
    timeout: float = 20.0
    transfer_timeout: float = 900.0
    screenshot_root: str = "/user/av_contents/photo"
    screenshot_timeout: float = 20.0
    screenshot_hold_ms: int = 150
    payload_dir: str = "/data/payloads"
    klog_port: int = 3232
    klog_timeout: float = 2.0
    auto_host: bool = False
    # A fixed PS4_HOST is a hint, not a lock: if the console cannot be reached
    # (DHCP moved it), discovery still runs. PS4_HOST_STRICT=1 disables that.
    strict_host: bool = False

    @classmethod
    def from_env(cls, env: dict[str, str] | None = None) -> "Config":
        env = os.environ if env is None else env
        host = env.get("PS4_HOST", "").strip()
        # Discovery is the default: DHCP moves the console, and GoldHEN's banner
        # is a reliable PS4 signal even when the payload itself is wedged.
        auto = not host or host.lower() in ("auto", "discover")
        if auto:
            found = discover_console(subnet=(env.get("PS4_SUBNET") or None))
            if found is None:
                raise SlopvisorError(
                    "PS4_HOST=auto found no console on the local /24. Start GoldHEN "
                    "(its FTP banner identifies the console even when the payload "
                    "is wedged), or set PS4_HOST to a fixed address.")
            host = found.host
        return cls(
            host=host,
            auto_host=auto,
            strict_host=env.get("PS4_HOST_STRICT", "").strip().lower() in ("1", "true", "yes"),
            port=int(env.get("SLOPVISOR_PORT") or env.get("PS4_PORT") or 9103),
            ftp_port=int(env.get("PS4_FTP_PORT") or 2121),
            ftp_user=env.get("PS4_FTP_USER") or "anonymous",
            ftp_password=env.get("PS4_FTP_PASSWORD") or "",
            timeout=float(env.get("PS4_TIMEOUT") or 20),
            transfer_timeout=float(env.get("PS4_TRANSFER_TIMEOUT") or 900),
            screenshot_root=env.get("PS4_SCREENSHOT_ROOT") or "/user/av_contents/photo",
            screenshot_timeout=float(env.get("PS4_SCREENSHOT_TIMEOUT") or 20),
            screenshot_hold_ms=int(env.get("PS4_SCREENSHOT_HOLD_MS") or 150),
            payload_dir=env.get("PS4_PAYLOAD_DIR") or "/data/payloads",
            klog_port=int(env.get("PS4_KLOG_PORT") or 3232),
            klog_timeout=float(env.get("PS4_KLOG_TIMEOUT") or 2),
        )


@dataclass
class Screenshot:
    path: str
    data: bytes
    mime: str = "image/png"

    def save(self, target: Path) -> Path:
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(self.data)
        return target


def _number(text: str):
    """Parse a payload reply scalar: hex address, decimal, or verbatim text."""
    text = text.strip()
    if text.startswith("0x") or text.startswith("-0x"):
        try:
            return int(text, 16)
        except ValueError:
            return text
    if text.lstrip("-").isdigit():
        return int(text)
    return text


class _ReconnectingService:
    """Re-discover the console once when a connection cannot be established.

    ``Unreachable`` means the connect (or the send of a fresh request) failed,
    so replaying the request cannot duplicate an action the payload already
    performed. Injected test clients bypass this proxy.
    """

    def __init__(self, console: "Console") -> None:
        self._console = console

    def __getattr__(self, name: str):
        attribute = getattr(self._console._service, name)
        if not callable(attribute):
            return attribute

        def call(*args, **kwargs):
            try:
                return attribute(*args, **kwargs)
            except Unreachable:
                if not self._console.rediscover():
                    raise
                return getattr(self._console._service, name)(*args, **kwargs)
        return call


@dataclass
class Console:
    config: Config
    client: ServiceClient | None = None
    ftp_factory: Callable[..., ConsoleFTP] = ConsoleFTP
    # Cloud sessions already know which build they issued. Setting this avoids
    # a CAPS round trip just to decide which tools are visible.
    profile_override: str | None = None
    # A cloud session must never read or write paths on the control-plane host.
    cloud_session: bool = False
    _ftp: ConsoleFTP | None = field(default=None, init=False, repr=False)
    _service: ServiceClient | None = field(default=None, init=False, repr=False)
    _last_discovery: float = field(default=0.0, init=False, repr=False)

    def __post_init__(self) -> None:
        if self.client is None:
            self._service = ServiceClient(self.config.host, self.config.port,
                                          self.config.timeout)
            self.client = _ReconnectingService(self)
        # A cloud session never gets an FTP client: the link forwards only the
        # grant-gated service, and screenshots use SHOTINFO/SHOTGET instead.
        if not self.cloud_session and self._ftp is None:
            self._ftp = self.ftp_factory(self.config.host, self.config.ftp_port,
                                         self.config.ftp_user, self.config.ftp_password)
        self._last_discovery = time.monotonic()

    @classmethod
    def from_env(cls, env: dict[str, str] | None = None) -> "Console":
        return cls(Config.from_env(env))

    def rediscover(self) -> bool:
        """Locate the console again and rebuild clients when its address moved."""
        if self.config.strict_host:
            return False
        found = discover_console(use_cache=False)
        self._last_discovery = time.monotonic()
        if found is None or found.host == self.config.host:
            return False
        self.config.host = found.host
        self._service = ServiceClient(self.config.host, self.config.port,
                                      self.config.timeout)
        if not isinstance(self.client, _ReconnectingService):
            self.client = self._service
        if not self.cloud_session:
            self._ftp = self.ftp_factory(self.config.host, self.config.ftp_port,
                                         self.config.ftp_user, self.config.ftp_password)
        return True

    def refresh_host(self, interval: float = 60.0) -> bool:
        """Periodically re-scan when PS4_HOST=auto, in case the console moved."""
        if not self.config.auto_host:
            return False
        if time.monotonic() - self._last_discovery < interval:
            return False
        return self.rediscover()

    # -- basics -------------------------------------------------------------------------
    def _owner_only(self, operation: str) -> None:
        if self.cloud_session:
            raise SlopvisorError(f"{operation} is not available in a cloud session")

    def info(self) -> dict:
        if self.cloud_session:
            # A cloud caller never receives the owner's console address, ports,
            # build tag, pid, uptime or command inventory. Reachability is the
            # only operational fact the shared session needs.
            try:
                self.client.ping()
            except SlopvisorError:
                return {"reachable": False}
            return {"reachable": True,
                    "profile": self.profile_override or "cloud"}
        data = self.client.ping()
        try:
            caps = self.client.capabilities()
            profile = next((part.split("=", 1)[1] for part in caps
                            if part.startswith("profile=")), None)
            if profile:
                data["profile"] = profile
                if profile == "shared":
                    # A shared agent never reports the owner's address, ports,
                    # build tag, pid, or command inventory, even to a caller on
                    # the same LAN.
                    return {"reachable": True, "profile": "shared"}
            data["capabilities"] = sorted(part for part in caps if "=" not in part)
        except SlopvisorError as exc:
            data["capabilities_error"] = str(exc)
        data["host"] = self.config.host
        data["port"] = self.config.port
        if os.environ.get("SLOPVISOR_REMOTE_CONSOLE") != "1":
            local = local_payload_build()
            if local:
                data["local_payload_build"] = local
                data["build_matches_local"] = data.get("build") == local
                if not data["build_matches_local"]:
                    data["build_warning"] = (
                        f"live build {data.get('build')} differs from the local payload "
                        f"{local}; reboot or reload the console to activate it")
        return data

    def bgft(self) -> dict:
        """Load and initialize the installer without touching any title.

        The payload only starts BGFT; it registers no task here, so a failed
        init costs a reply instead of an installed app.
        """
        self._owner_only("BGFT")
        reply = self.client.exchange("BGFT", timeout=30).strip()
        fields: dict = {}
        for token in reply.replace(",", " ").split():
            if "=" not in token:
                continue
            key, _, value = token.partition("=")
            # arena=<base>/<size> is the one reply field with two numbers; keep
            # it a list so a future probe field cannot break the whole call.
            if "/" in value:
                fields[key] = [_number(part) for part in value.split("/", 1)]
            else:
                fields[key] = _number(value)
        return {"reply": reply, "ready": reply.startswith("OK"), **fields}

    def logs(self, lines: int = 200) -> list[str]:
        self._owner_only("service log")
        return self.client.logs(lines)

    def klog(self, max_bytes: int = 65536, timeout: float | None = None,
             duration: float | None = None) -> dict:
        self._owner_only("kernel log")
        reader = KlogClient(self.config.host, self.config.klog_port,
                            self.config.klog_timeout if timeout is None else timeout)
        text = reader.read(max_bytes, duration=duration)
        return {"port": self.config.klog_port, "bytes": len(text.encode("utf-8")),
                "text": text, "duration_seconds": duration or 0}

    def listdir(self, remote: str = "/data", limit: int = 500) -> dict:
        self._owner_only("file listing")
        remote = checked_remote(remote)
        entries = sorted(self._ftp.listdir(remote), key=lambda entry: entry.name.lower())
        shown = entries[:max(1, limit)]
        return {"remote": remote, "count": len(entries), "truncated": len(entries) > len(shown),
                "entries": [{"name": entry.name, "path": entry.path, "size": entry.size,
                             "mtime": entry.mtime} for entry in shown]}

    def download(self, remote: str, save_to: str | Path | None = None,
                 max_bytes: int | None = None) -> dict:
        self._owner_only("file download")
        remote = checked_remote(remote)
        # A file bound for disk is not truncated in the reply, so allow the
        # protocol maximum; inline text is still cut to 64 KiB below.
        if max_bytes is None:
            max_bytes = MAX_DOWNLOAD_BYTES if save_to else INLINE_DOWNLOAD_BYTES
        if max_bytes > MAX_DOWNLOAD_BYTES:
            raise SlopvisorError(
                f"max_bytes is capped at {MAX_DOWNLOAD_BYTES}; split the file instead")
        data = self._ftp.download(remote, max_bytes=max_bytes)
        result: dict = {"remote": remote, "bytes": len(data),
                        "sha256": hashlib.sha256(data).hexdigest()}
        target = None
        if save_to:
            target = Path(save_to).expanduser()
            if target.is_dir():
                target = target / PurePosixPath(remote).name
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(data)
            result["saved_to"] = str(target.resolve())

        text = None
        if b"\0" not in data:
            try:
                text = data.decode("utf-8")
            except UnicodeDecodeError:
                pass
        if text is None:
            if target is None:
                raise SlopvisorError(
                    f"{remote} is binary; pass save_to to download it to a local file")
            result["binary"] = True
        else:
            result["text"] = text[:65536]
            result["truncated"] = len(text) > 65536
        return result

    def mkdir(self, remote: str) -> dict:
        self._owner_only("directory creation")
        remote = checked_remote(remote)
        self._ftp.ensure_dir(remote)
        return {"remote": remote, "created": True}

    def delete(self, remote: str) -> dict:
        self._owner_only("file deletion")
        remote = checked_remote(remote)
        self._ftp.delete_file(remote)
        return {"remote": remote, "deleted": True}

    def rmdir(self, remote: str) -> dict:
        self._owner_only("directory removal")
        remote = checked_remote(remote)
        self._ftp.rmdir(remote)
        return {"remote": remote, "removed": True}

    def move(self, source: str, destination: str) -> dict:
        self._owner_only("file move")
        source = checked_remote(source)
        destination = checked_remote(destination)
        self._ftp.rename(source, destination)
        return {"source": source, "destination": destination, "moved": True}

    def upload(self, local: str | Path, remote: str | None = None) -> dict:
        self._owner_only("file upload")
        path = Path(local).expanduser()
        remote = checked_remote(remote or str(PurePosixPath("/data/pkg") / path.name))
        if not path.is_file():
            raise SlopvisorError(f"local file not found: {path}")
        started = time.monotonic()
        size = path.stat().st_size
        try:
            digest = self.client.put(remote, path, timeout=self.config.transfer_timeout)
            transport = "service"
        except Unreachable:
            # The service may be down while GoldHEN FTP is still alive. Stage the
            # file over FTP and verify the bytes that actually landed on disk.
            self._ftp.upload(path, remote)
            remote_bytes = self._ftp.download(remote, max_bytes=size + 1)
            if len(remote_bytes) != size:
                raise ProtocolError(
                    f"FTP STOR {remote}: wrote {len(remote_bytes)} bytes, expected {size}")
            digest = hashlib.sha256(remote_bytes).hexdigest()
            transport = "ftp"
        return {"remote": remote, "bytes": size, "sha256": digest,
                "seconds": round(time.monotonic() - started, 3),
                "transport": transport}

    def install(self, local: str | Path, remote: str | None = None,
                launch: str | bool | None = None, wait_seconds: float = 0,
                skip_upload: bool = False) -> dict:
        self._owner_only("package install")
        path = Path(local).expanduser()
        remote = checked_remote(remote or str(PurePosixPath("/data/pkg") / path.name))
        result: dict = {"package": str(path), "remote": remote}
        if not skip_upload:
            result["upload"] = self.upload(path, remote)
        title = checked_title(
            self.client.command(f"INSTALL {remote}",
                                timeout=self.config.transfer_timeout).strip())
        result["title_id"] = title
        result["installed"] = True
        launch_title = title if launch is True else (launch if isinstance(launch, str) else None)
        if launch_title:
            result["app_id"] = self.launch(launch_title)
            result["running"] = True
            if wait_seconds > 0:
                result["wait"] = self.wait(launch_title, wait_seconds)
        return result

    def uninstall(self, title: str) -> dict:
        self._owner_only("package uninstall")
        title = checked_title(title)
        self.client.command(f"UNINSTALL {title}")
        return {"title_id": title, "uninstalled": True}

    def launch(self, title: str) -> int:
        title = checked_title(title)
        # Always direct: the payload links a single-threaded libc and the 0.3.0
        # LAUNCHT thread path crashed the GoldHEN host at rip=0.
        return int(self.client.command(f"LAUNCH {title}", timeout=60))

    def kill(self, title: str | None = None, app_id: int | None = None) -> dict:
        if app_id is not None:
            self._owner_only("kill by app_id")
            app_id = int(app_id)
            if app_id < 1 or app_id > 0x7FFFFFFF:
                raise SlopvisorError("app_id must be between 1 and 0x7fffffff")
            reply = self.client.command(f"KILLID {app_id}", timeout=60)
            return {"app_id": int(reply)}
        if not title:
            raise SlopvisorError("kill needs title_id or app_id")
        title = checked_title(title)
        reply = self.client.command(f"KILL {title}", timeout=60)
        return {"title_id": title, "app_id": int(reply)}

    def status(self, title: str) -> dict:
        title = checked_title(title)
        reply = self.client.command(f"STATUS {title}", timeout=30).split()
        if not reply or reply[0] == "STOPPED":
            return {"title_id": title, "running": False}
        result = {"title_id": title, "running": True}
        if len(reply) > 1 and reply[1].lstrip("-").isdigit():
            result["app_id"] = int(reply[1])
        if len(reply) > 2 and reply[2].isdigit():
            result["uptime_ms"] = int(reply[2])
        return result

    def wait(self, title: str, timeout_seconds: float = 60) -> dict:
        """Wait in short chunks so one long wait cannot pin the whole service.

        The payload handles one connection at a time. A 5-minute WAIT would
        make screenshots and pad input impossible for 5 minutes, so each
        protocol call is capped at 10 seconds and the loop continues on the host.
        """
        title = checked_title(title)
        timeout_seconds = max(1.0, min(300.0, float(timeout_seconds)))
        deadline = time.monotonic() + timeout_seconds
        seen_running = False
        while True:
            remaining = deadline - time.monotonic()
            if remaining <= 0:
                return {"title_id": title, "outcome": "timeout", "timed_out": True}
            try:
                current = self.status(title)
            except SlopvisorError:
                current = None
            if current is not None:
                seen_running = seen_running or bool(current.get("running"))
                if not current.get("running"):
                    return {"title_id": title,
                            "outcome": "exited" if seen_running else "not_running",
                            "seen_running": seen_running}
            chunk_ms = max(1000, int(min(10.0, remaining) * 1000))
            reply = self.client.exchange(f"WAIT {title} {chunk_ms}",
                                         timeout=chunk_ms / 1000 + 20)
            parts = reply.split()
            if reply.startswith("ERR "):
                raise ServerError(parts[1] if len(parts) > 1 else "ERROR",
                                  parts[2] if len(parts) > 2 else "", reply)
            outcome = parts[0] if parts else reply
            if outcome in ("CRASHED", "HANG", "EXITED"):
                result = {"title_id": title, "outcome": outcome.lower()}
                if outcome == "CRASHED" and len(parts) > 1:
                    result["signal"] = int(parts[1])
                elif outcome == "HANG" and len(parts) > 1:
                    result["stalled_ms"] = int(parts[1])
                elif outcome == "EXITED" and len(parts) > 1:
                    result["exit_code"] = int(parts[1])
                return result
            if outcome != "TIMEOUT":
                raise ProtocolError(f"WAIT: unexpected reply {reply!r}")
            if time.monotonic() >= deadline:
                return {"title_id": title, "outcome": "timeout", "timed_out": True}

    # -- payload reload -----------------------------------------------------------------
    def _read_reload_state(self, token: str, timeout: float = 4.0) -> str | None:
        """Wait for token-tagged state evidence over FTP.

        Only ``failed`` and ``aborted`` stop the wait early. ``exiting`` is
        returned after a second read, which lets a surviving old generation
        overwrite it if ``SYS_thr_exit`` unexpectedly returns. ``committed`` and
        ``promoted`` belong to the replacement and do not mean the old thread is
        still running.
        """
        deadline = time.monotonic() + max(0.5, timeout)
        saw_exiting = False
        while time.monotonic() < deadline:
            for path in RELOAD_STATE_PATHS:
                try:
                    text = self._ftp.read_text(path)
                except SlopvisorError:
                    continue
                if not _token_matches(text, token):
                    continue
                state = _kv(text).get("state")
                if state in ("failed", "aborted"):
                    return text
                if state == "exiting":
                    if saw_exiting:
                        return text
                    saw_exiting = True
                    # Give a returning thr_exit time to overwrite the file.
                    time.sleep(0.5)
                    break
            time.sleep(0.1)
        return None

    def _read_token_file(self, paths: tuple[str, ...], token: str) -> dict | None:
        """Return the first token-matching key=value file, or None."""
        for path in paths:
            try:
                text = self._ftp.read_text(path)
            except SlopvisorError:
                continue
            if not _token_matches(text, token):
                continue
            fields = _kv(text)
            fields["path"] = path
            return fields
        return None

    def _read_marker(self, token: str) -> dict | None:
        marker = self._read_token_file(HANDOFF_PATHS, token)
        if marker is None:
            return None
        try:
            fd = int(marker.get("fd", "-1"))
            port = int(marker.get("port", "-1"))
        except ValueError:
            return None
        if not 0 <= fd <= 1023 or port != int(self.config.port):
            return None
        return marker

    def _read_claim(self, token: str) -> dict | None:
        return self._read_token_file(CLAIM_PATHS, token)

    def _last_good(self, live_build: str | None) -> tuple[dict | None, bytes | None, str | None]:
        """Find a verified payload that can replace a failed candidate.

        Prefer the payload that a reboot would actually execute (AutoRun), then
        the live copy, then the staged copy. A file is only accepted when its
        embedded build string matches the generation that is currently serving,
        so an unrelated or truncated ELF can never be injected as a fallback.
        """
        seen: set[str] = set()
        errors: list[str] = []
        for remote in (AUTORUN_PAYLOAD, *PAYLOAD_COPIES):
            if remote in seen:
                continue
            seen.add(remote)
            try:
                data = self._ftp.download(remote, max_bytes=MAX_PAYLOAD_BYTES + 1)
            except SlopvisorError as exc:
                errors.append(f"{remote}: {exc}")
                continue
            if len(data) > MAX_PAYLOAD_BYTES:
                errors.append(f"{remote}: larger than {MAX_PAYLOAD_BYTES} bytes")
                continue
            build = payload_build_bytes(data)
            if not build:
                errors.append(f"{remote}: no build string")
                continue
            if live_build and build != live_build:
                errors.append(f"{remote}: build {build} does not match live {live_build}")
                continue
            return ({"remote": remote, "build": build, "bytes": len(data),
                     "sha256": hashlib.sha256(data).hexdigest()}, data, None)
        return (None, None, "; ".join(errors) or "no readable payload copy")

    def _wait_for_build(self, build: str, timeout: float) -> tuple[dict | None, str]:
        deadline = time.monotonic() + max(1.0, timeout)
        last = "no reply from 9103"
        while time.monotonic() < deadline:
            try:
                info = self.info()
            except SlopvisorError as exc:
                last = str(exc)
            else:
                if info.get("build") == build:
                    return info, ""
                last = f"9103 still reports {info.get('build')}"
            time.sleep(0.25)
        return None, last

    def _publish_payload_copy(self, local: Path, data: bytes, local_sha: str,
                              remote: str) -> dict:
        """Stage, rename and verify one final payload copy."""
        staging = remote + ".next"
        self._ftp.ensure_dir(str(PurePosixPath(remote).parent))
        self._ftp.upload(local, staging)
        staged_data = self._ftp.download(staging, max_bytes=len(data) + 1024)
        staged_sha = hashlib.sha256(staged_data).hexdigest()
        if len(staged_data) != len(data) or staged_sha != local_sha:
            raise SlopvisorError(
                f"staged payload verification failed at {staging} "
                f"(console {staged_sha}/{len(staged_data)} bytes, local "
                f"{local_sha}/{len(data)} bytes); this final path was not changed")
        self._ftp.rename(staging, remote)
        remote_data = self._ftp.download(remote, max_bytes=len(data) + 1024)
        remote_sha = hashlib.sha256(remote_data).hexdigest()
        if len(remote_data) != len(data) or remote_sha != local_sha:
            raise SlopvisorError(
                f"installed payload verification failed at {remote} "
                f"(console {remote_sha}/{len(remote_data)} bytes, local "
                f"{local_sha}/{len(data)} bytes); inspect both copies before rebooting")
        return {"remote": remote, "bytes": len(remote_data), "sha256": remote_sha}

    def _install_candidate(self, local: Path, data: bytes, local_sha: str) -> list[dict]:
        """Publish /data first, then AutoRun only if it is a distinct old file.

        The two paths are aliases on the console, so staging both `.next` names
        makes the second rename lose its source. Publishing the first copy and
        then checking AutoRun handles both aliases and a genuinely separate
        copy. AutoRun is still the last path changed, so a reboot can never
        start an unverified payload.
        """
        installed = [self._publish_payload_copy(
            local, data, local_sha, PAYLOAD_COPIES[0])]
        for remote in PAYLOAD_COPIES[1:]:
            remote_data = self._ftp.download(remote, max_bytes=len(data) + 1024)
            if (len(remote_data) == len(data) and
                    hashlib.sha256(remote_data).hexdigest() == local_sha):
                installed.append({"remote": remote, "bytes": len(remote_data),
                                  "sha256": local_sha})
                continue
            installed.append(self._publish_payload_copy(
                local, data, local_sha, remote))
        return installed

    def _activate_fallback(self, loader: PayloadLoader, last_good_data: bytes,
                           fallback: dict, timeout: float) -> tuple[int, dict]:
        sent = loader.send(last_good_data)
        info, last = self._wait_for_build(str(fallback["build"]), timeout)
        if info is None:
            raise SlopvisorError(
                f"the last-good {fallback['build']} was sent to 9090 but did not "
                f"answer within {timeout:.0f}s ({last}); manual recovery is required")
        return sent, info

    def _abort_candidate(self, token: str, loader: PayloadLoader,
                         fallback_data: bytes, fallback: dict,
                         timeout: float) -> tuple[str, int, dict]:
        """Abort an activated-but-uncommitted candidate and restore last-good.

        This is the safe failure path for a failed COMMIT: the candidate has
        already claimed the listener, so a second ELF can only be injected
        after the candidate acknowledges ABORT and publishes its own recovery
        handoff.
        """
        reply = self.client.command(f"ABORT {token}", timeout=10)
        parts = reply.split()
        if len(parts) != 2 or parts[0] != "ABORT" or not parts[1].isdigit():
            raise ProtocolError(f"ABORT: unexpected reply {reply!r}")
        abort_token = parts[1]
        state = self._read_reload_state(abort_token, timeout=6.0)
        if state is None or _kv(state).get("state") != "exiting":
            raise SlopvisorError(
                f"candidate acknowledged ABORT but did not publish exiting state "
                f"for token {abort_token} ({state!r})")
        time.sleep(0.5)
        sent = loader.send(fallback_data)
        info, last = self._wait_for_build(str(fallback["build"]), timeout)
        if info is None:
            raise SlopvisorError(
                f"the last-good {fallback['build']} was sent after ABORT but did "
                f"not answer within {timeout:.0f}s ({last})")
        return abort_token, sent, info

    def reload(self, local: str | Path | None = None, allow_9090: bool = False,
               loader_port: int = 9090, timeout_seconds: float = 20.0,
               loader: PayloadLoader | None = None) -> dict:
        """Prepare or perform a transactional no-reboot payload update.

        Preflight (allow_9090=False) is read-only: it checks the local ELF, the
        live RELOAD capability, the build mismatch, and the last-good fallback,
        but uploads nothing and never connects to 9090. With explicit approval,
        activate the candidate in memory, verify its claim, commit and promote
        it, then stage and rename both disk copies. No permanent copy is changed
        before the candidate answers. If it never claims the listener, the
        previous generation is re-injected as a fallback. If it claims but does
        not answer, nothing is auto-injected over it; the result says manual
        recovery is required.
        """
        path = (Path(local).expanduser() if local else
                Path(__file__).resolve().parent.parent / "payload" / "slopvisor.elf")
        if not path.is_file():
            raise SlopvisorError(f"local payload not found: {path}")
        data = path.read_bytes()
        build = payload_build_bytes(data)
        if not build:
            raise SlopvisorError(f"no build string in payload: {path}")
        if len(data) > MAX_PAYLOAD_BYTES:
            raise SlopvisorError(f"payload is unexpectedly large: {len(data)} bytes")

        info = self.info()
        live_build = info.get("build")
        caps = set(info.get("capabilities") or [])
        fallback, fallback_data, fallback_error = self._last_good(live_build)
        common = {
            "local_payload": str(path),
            "local_build": build,
            "live_build": live_build,
            "payload_bytes": len(data),
            "upload_targets": list(PAYLOAD_COPIES),
            "allow_9090": bool(allow_9090),
            "last_good": fallback,
            "last_good_error": fallback_error,
        }
        if live_build == build:
            return {**common, "ready": True, "already_live": True,
                    "activated": False, "promoted": False,
                    "rolled_back": False, "sent_9090": False, "uploaded": [],
                    "note": "this build is already answering on 9103; nothing was sent"}
        if "reload" not in caps:
            raise SlopvisorError(
                f"live {live_build} has no RELOAD command; start the new payload once "
                "from GoldHEN's payload menu (no reboot needed), then later updates "
                "can use this command")
        if fallback is None:
            common["ready"] = False
        else:
            common["ready"] = True
        if not allow_9090:
            return {**common, "already_live": False, "activated": False,
                    "promoted": False, "rolled_back": False,
                    "sent_9090": False, "uploaded": [],
                    "note": ("preflight only: nothing was uploaded or sent to 9090. "
                             "Re-run with explicit 9090 approval to activate the new build.")}
        if fallback is None or fallback_data is None:
            raise SlopvisorError(
                "refusing to unload the live payload without a verified last-good "
                f"fallback ({fallback_error}); reboot or install a known-good copy first")

        timeout_seconds = max(5.0, min(60.0, float(timeout_seconds)))
        loader = loader or PayloadLoader(self.config.host, loader_port,
                                         timeout=min(10.0, timeout_seconds))
        # Do not open a probe connection: GoldHEN's BinLoader treats an empty
        # connection as a failed payload and can stop listening. Every 9090
        # contact below is an actual ELF send.
        local_sha = hashlib.sha256(data).hexdigest()
        base_result = {**common, "sent_9090": False, "uploaded": [],
                       "activated": False, "committed": False,
                       "promoted": False, "rolled_back": False,
                       "manual_recovery_required": False}

        reply = self.client.command("RELOAD", timeout=10)
        parts = reply.split()
        if len(parts) != 2 or parts[0] != "RELOAD" or not parts[1].isdigit():
            raise ProtocolError(f"RELOAD: unexpected reply {reply!r}")
        token = parts[1]
        # The old payload hands its listening socket to the replacement, so 9103
        # stays bound throughout the handoff; port closure is not evidence of
        # anything. The token-tagged state file is.
        state = self._read_reload_state(token, timeout=6.0)
        if state is None:
            raise SlopvisorError(
                "could not confirm that the old payload thread exited; 9090 was not "
                "touched. Use GoldHEN's payload menu or reboot before retrying.")
        state_fields = _kv(state)
        if state_fields.get("state") == "aborted":
            raise SlopvisorError(
                f"the old payload aborted the handoff ({state.strip()}); it is still "
                "serving on 9103 and 9090 was not touched. Fix storage and retry.")
        if state_fields.get("state") == "failed":
            raise SlopvisorError(
                f"the payload thread-exit syscall failed ({state.strip()}); 9090 was "
                "not touched. Use GoldHEN's payload menu or reboot before retrying.")

        # thr_exit is asynchronous. Give it time to finish before the loader
        # starts a second payload thread in the same host process.
        time.sleep(0.5)
        try:
            sent = loader.send(data)
        except SlopvisorError as exc:
            raise SlopvisorError(
                f"the old payload exited, but the new ELF could not be sent to "
                f"9090 ({exc}); 9103 is offline and the handoff marker is still on "
                "disk. Reboot the console before retrying; do not upload the new "
                "ELF over the live copies.") from exc
        base_result.update({"sent_9090": True, "loader_bytes": sent, "token": token})

        new_info, last = self._wait_for_build(build, timeout_seconds)
        if new_info is None:
            claim = self._read_claim(token)
            marker = self._read_marker(token)
            if claim is not None:
                base_result.update({
                    "manual_recovery_required": True,
                    "claim": claim,
                    "note": ("the candidate claimed the listening socket but did "
                             "not answer; it was not overwritten. Reboot or use "
                             "GoldHEN's payload menu.")})
                raise ReloadError(
                    f"{build} claimed the listener but did not answer within "
                    f"{timeout_seconds:.0f}s ({last}); manual recovery is required",
                    base_result)
            if marker is not None:
                # No candidate claim means no process owns the socket. Re-inject
                # the exact build that was serving before this transaction.
                try:
                    fallback_sent, fallback_info = self._activate_fallback(
                        loader, fallback_data, fallback, timeout_seconds)
                except SlopvisorError as exc:
                    base_result.update({"manual_recovery_required": True,
                                        "marker": marker, "note": str(exc)})
                    raise ReloadError(
                        f"the candidate did not start and the last-good fallback "
                        f"failed ({exc}); manual recovery is required",
                        base_result) from exc
                return {**base_result, "ready": True,
                        "activated": False, "promoted": False,
                        "rolled_back": True, "rollback_build": fallback["build"],
                        "rollback_sha256": fallback["sha256"],
                        "rollback_pid": fallback_info.get("pid"),
                        "fallback_bytes": fallback_sent, "marker": marker,
                        "manual_recovery_required": False,
                        "note": ("the candidate never claimed the listener; the "
                                 "verified last-good build was restored automatically. "
                                 "No final payload copy was changed.")}
            base_result["manual_recovery_required"] = True
            raise ReloadError(
                f"the new ELF was sent to 9090 but {build} did not answer within "
                f"{timeout_seconds:.0f}s and no handoff marker was found ({last}); "
                "manual recovery is required", base_result)

        if "commit" not in set(new_info.get("capabilities") or []):
            base_result.update({
                "activated": True, "pid": new_info.get("pid"),
                "manual_recovery_required": True,
                "note": "the candidate is live but lacks transactional control commands"})
            raise ReloadError(
                f"{build} is answering but does not advertise COMMIT; it is live, "
                "not promoted, and no disk copy was changed", base_result)

        base_result.update({"activated": True, "pid": new_info.get("pid")})
        commit_error: str | None = None
        try:
            commit_reply = self.client.command(
                f"COMMIT {token} {local_sha}", timeout=10)
        except SlopvisorError as exc:
            commit_error = str(exc)
        else:
            expected_commit = f"COMMIT {build} {local_sha}"
            if commit_reply != expected_commit:
                commit_error = (f"COMMIT returned {commit_reply!r}, expected "
                                f"{expected_commit!r}")
        if commit_error is not None:
            # The candidate is alive but has not authorized a disk update. Ask it
            # to hand off again to the verified last-good build rather than
            # leaving an uncommitted generation running indefinitely.
            try:
                abort_token, fallback_sent, fallback_info = self._abort_candidate(
                    token, loader, fallback_data, fallback, timeout_seconds)
            except SlopvisorError as exc:
                base_result.update({"manual_recovery_required": True,
                                    "abort_error": str(exc)})
                raise ReloadError(
                    f"{build} is live but COMMIT failed ({commit_error}); the "
                    f"automatic rollback also failed ({exc}). No disk copy was "
                    "changed; manual recovery is required.", base_result) from exc
            return {**base_result, "ready": True, "activated": True,
                    "committed": False, "promoted": False, "rolled_back": True,
                    "abort_token": abort_token,
                    "rollback_build": fallback["build"],
                    "rollback_sha256": fallback["sha256"],
                    "rollback_pid": fallback_info.get("pid"),
                    "fallback_bytes": fallback_sent,
                    "manual_recovery_required": False,
                    "note": (f"COMMIT failed ({commit_error}); the uncommitted "
                             "candidate was aborted and the verified last-good "
                             "build was restored. No disk copy was changed.")}
        base_result["committed"] = True

        try:
            uploads = self._install_candidate(path, data, local_sha)
        except SlopvisorError as exc:
            base_result.update({"install_error": str(exc)})
            raise ReloadError(
                f"{build} is live and committed, but installing the payload copies "
                f"failed ({exc}); the candidate is still serving. Do not reboot "
                "until both copies verify.", base_result) from exc
        base_result["uploaded"] = uploads

        try:
            promote_reply = self.client.command(
                f"PROMOTE {token} {local_sha}", timeout=10)
        except SlopvisorError as exc:
            raise ReloadError(
                f"{build} is live, committed, and on disk, but PROMOTE failed "
                f"({exc}); the last-good file was not updated", base_result) from exc
        expected_promote = f"PROMOTE {build} {local_sha}"
        if promote_reply != expected_promote:
            raise ReloadError(
                f"PROMOTE returned {promote_reply!r}, expected "
                f"{expected_promote!r}; the candidate is live and on disk but not "
                "promoted", base_result)
        base_result["promoted"] = True
        base_result["ready"] = True
        base_result["note"] = ("candidate activated, committed, both copies "
                               "verified, and last-good updated")
        try:
            base_result["device_state"] = self.client.command("STATE", timeout=5)
        except SlopvisorError:
            pass
        return base_result

    def boot(self, local: str | Path | None = None, allow_9090: bool = False,
             loader_port: int = 9090, timeout_seconds: float = 30.0,
             loader: PayloadLoader | None = None) -> dict:
        """Cold-start a payload through 9090 when 9103 is not serving.

        This is the recovery path after a failed generation: it never unloads a
        live payload, so it refuses to touch 9090 while another build is still
        answering and can hand off through RELOAD. With explicit approval it
        sends the verified ELF, waits for that exact build to answer, then stages
        and verifies both final disk copies so the next boot starts it too.
        """
        path = (Path(local).expanduser() if local else
                Path(__file__).resolve().parent.parent / "payload" / "slopvisor.elf")
        if not path.is_file():
            raise SlopvisorError(f"local payload not found: {path}")
        data = path.read_bytes()
        build = payload_build_bytes(data)
        if not build:
            raise SlopvisorError(f"no build string in payload: {path}")
        if len(data) > MAX_PAYLOAD_BYTES:
            raise SlopvisorError(f"payload is unexpectedly large: {len(data)} bytes")
        if data[:4] != b"\x7fELF":
            raise SlopvisorError(f"payload is not an ELF: {path}")

        common = {
            "local_payload": str(path),
            "local_build": build,
            "payload_bytes": len(data),
            "payload_sha256": hashlib.sha256(data).hexdigest(),
            "allow_9090": bool(allow_9090),
            "upload_targets": list(PAYLOAD_COPIES),
        }
        info = None
        try:
            info = self.info()
        except SlopvisorError as exc:
            common["service_error"] = str(exc)
        if info is not None:
            live_build = info.get("build")
            common["live_build"] = live_build
            if live_build == build:
                return {**common, "ready": True, "already_live": True,
                        "activated": False, "sent_9090": False, "uploaded": [],
                        "note": ("this build already answers on 9103; nothing was "
                                 "sent and no disk copy was changed")}
            if "reload" in set(info.get("capabilities") or []):
                return {**common, "ready": False, "already_live": False,
                        "activated": False, "sent_9090": False, "uploaded": [],
                        "note": (f"9103 is serving {live_build}; use "
                                 "slopvisor_payload_reload for a transactional "
                                 "handoff instead of a cold 9090 boot")}
        if not allow_9090:
            return {**common, "ready": True, "already_live": False,
                    "activated": False, "sent_9090": False, "uploaded": [],
                    "note": ("cold-boot preflight only: nothing was sent to 9090. "
                             "Re-run with explicit 9090 approval to start this "
                             "build and stage both disk copies.")}

        timeout_seconds = max(5.0, min(60.0, float(timeout_seconds)))
        loader = loader or PayloadLoader(self.config.host, loader_port,
                                         timeout=min(10.0, timeout_seconds))
        try:
            sent = loader.send(data)
        except SlopvisorError as exc:
            raise SlopvisorError(f"could not send {build} to 9090: {exc}") from exc
        new_info, last = self._wait_for_build(build, timeout_seconds)
        if new_info is None:
            raise SlopvisorError(
                f"{build} was sent to 9090 but did not answer on 9103 within "
                f"{timeout_seconds:.0f}s ({last}); do not reboot until this is "
                "understood")

        result = {**common, "ready": True, "already_live": False,
                  "activated": True, "sent_9090": True, "loader_bytes": sent,
                  "pid": new_info.get("pid"), "uploaded": []}
        try:
            result["uploaded"] = self._install_candidate(
                path, data, common["payload_sha256"])
        except SlopvisorError as exc:
            result.update({"install_error": str(exc),
                           "manual_recovery_required": True})
            raise ReloadError(
                f"{build} is live, but staging the disk copies failed ({exc}); "
                "do not reboot until both copies verify", result) from exc
        result["note"] = ("cold-booted through 9090; both disk copies staged, "
                          "verified and ready for the next boot")
        return result

    # -- controller ---------------------------------------------------------------------
    def pad_connect(self, user_id: int = 1, assign: bool = True) -> dict:
        try:
            current = self.pad_status()
            if current.get("connected"):
                result = {"user_id": current.get("user", user_id), "connected": True,
                          "already_connected": True, "reply": current["reply"]}
                if assign:
                    result["next_step"] = (
                        "The controller already exists. If the console is still showing "
                        "'Who's using this controller?', choose the profile on the console "
                        "or call slopvisor_controller_tap with cross."
                    )
                return result
        except (ServerError, ProtocolError):
            pass
        reply = self.client.command(f"PAD CONNECT {user_id}", timeout=20)
        result = {"user_id": user_id, "connected": True, "reply": reply}
        if assign:
            # The prompt can take a few seconds to render after AddDevice.
            # Pressing earlier can hit whatever is underneath it, so wait for
            # the sheet before sending the one Cross tap.
            time.sleep(2.5)
            self.pad_tap("cross", 250)
            result["assignment"] = "cross_tap_sent"
            result["next_step"] = (
                "If the console still shows 'Who's using this controller?', "
                "choose the profile on the console, then run "
                "slopvisor_controller_status."
            )
        return result

    def pad_disconnect(self) -> dict:
        self.client.command("PAD DISCONNECT", timeout=15)
        return {"connected": False}

    def pad_status(self) -> dict:
        reply = self.client.command("PAD STATUS", timeout=10)
        result = {"reply": reply}
        for token in reply.split():
            if "=" not in token:
                continue
            key, value = token.split("=", 1)
            if key == "user" and value.lstrip("-").isdigit():
                result[key] = int(value)
            elif key == "connected":
                result[key] = value == "1"
            else:
                result[key] = value
        return result

    def pad_set(self, buttons: str | int = 0, left_stick_x: int = 128,
                left_stick_y: int = 128, right_stick_x: int = 128,
                right_stick_y: int = 128, l2: int = 0, r2: int = 0) -> dict:
        mask = button_mask(buttons)
        values = [max(0, min(255, int(v))) for v in
                  (left_stick_x, left_stick_y, right_stick_x, right_stick_y, l2, r2)]
        self.client.command(
            f"PAD SET 0x{mask:08x} {values[0]} {values[1]} {values[2]} "
            f"{values[3]} {values[4]} {values[5]}", timeout=10)
        return {"buttons": buttons_text(mask), "mask": f"0x{mask:08x}",
                "left_stick": [values[0], values[1]],
                "right_stick": [values[2], values[3]], "l2": values[4], "r2": values[5]}

    def pad_tap(self, buttons: str | int, duration_ms: int = 150) -> dict:
        mask = button_mask(buttons)
        duration_ms = max(20, min(10000, int(duration_ms)))
        self.client.command(f"PAD TAP 0x{mask:08x} {duration_ms}", timeout=duration_ms / 1000 + 10)
        return {"buttons": buttons_text(mask), "mask": f"0x{mask:08x}",
                "duration_ms": duration_ms}

    def pad_run(self, duration_ms: int = 1000) -> dict:
        duration_ms = max(20, min(60000, int(duration_ms)))
        self.client.command(f"PAD RUN {duration_ms}", timeout=duration_ms / 1000 + 10)
        return {"duration_ms": duration_ms}

    def pad_neutral(self) -> dict:
        self.client.command("PAD NEUTRAL", timeout=10)
        return {"buttons": "none", "mask": "0x00000000"}

    def pad_sequence(self, steps: list[dict], connect: bool = False) -> list[dict]:
        if connect:
            self.pad_connect()
        results = []
        for step in steps:
            tap = self.pad_tap(step.get("buttons", "cross"),
                               int(step.get("hold_ms", 150)))
            pause = int(step.get("wait_ms", 0))
            if pause:
                time.sleep(pause / 1000)
            results.append({**tap, "wait_ms": pause})
        return results

    # -- screenshots --------------------------------------------------------------------
    def _images(self, title_id: str | None = None) -> list[RemoteFile]:
        """List captures the system wrote under the photo tree.

        Captures live four levels down: photo/NPXS20001/<TITLEID>/<bucket>/<name>.jpg
        so a scan has to reach depth 4 and may not stop at the title folder. When
        the foreground title is known, scan only its folder: it is a handful of
        listdir calls and can keep up with a frame that lasts a second.
        """
        root = self.config.screenshot_root
        if title_id:
            title_id = checked_title(title_id)
            # A capture can be filed under the app's title or under the shell's
            # own folder when the app has no capturable surface, so watch both.
            # List the parent once first: listing a title folder that does not
            # exist yet can stall an FTP round trip and eat the whole timeout.
            base = f"{root}/NPXS20001"
            try:
                present = {entry.name for entry in self._ftp.listdir(base)}
            except (ProtocolError, Unreachable, MissingFile):
                present = set()
            wanted = [name for name in (title_id, "NPXS20001") if name in present]
            if not wanted:
                wanted = ["NPXS20001"]
            found: list[RemoteFile] = []
            for name in dict.fromkeys(wanted):
                found.extend(self._ftp.list_images(f"{base}/{name}", depth=3))
            return found
        return self._ftp.list_images(root, depth=6)

    def _screenshot_service(self, save_to: str | Path | None,
                            title_id: str | None, hold: int) -> Screenshot:
        """Cloud/shared screenshot path: service metadata plus service bytes.

        A cloud session has no FTP forward by design. The shared payload exposes
        only the newest image under its fixed photo root and refuses symlinks or
        paths outside that root, so the control plane never sees the console's
        FTP credentials or its whole filesystem.
        """
        try:
            before = self.client.shot_info(title_id)
        except ServerError as exc:
            if exc.name == "SHOT_EMPTY":
                before = None
            else:
                raise
        before_key = (before["path"], before["size"], before["mtime"]) if before else None
        try:
            self.pad_tap("share", hold)
        except ServerError as exc:
            if exc.name == "PAD_UNAVAILABLE":
                raise ScreenshotError(
                    "the virtual pad is not attached or not assigned; run "
                    "slopvisor_controller_connect and accept the console's 'Who's "
                    "using this controller?' prompt, then check "
                    "slopvisor_service_log for the klog handle") from exc
            raise
        deadline = time.monotonic() + self.config.screenshot_timeout
        newest: dict | None = None
        while time.monotonic() < deadline:
            try:
                current = self.client.shot_info(title_id)
            except ServerError as exc:
                if exc.name == "SHOT_EMPTY":
                    current = None
                else:
                    raise
            if current:
                key = (current["path"], current["size"], current["mtime"])
                if before_key is None or key != before_key:
                    newest = current
                    break
            time.sleep(0.3)
        if newest is None:
            where = (f"{self.config.screenshot_root}/NPXS20001/{title_id}"
                     if title_id else self.config.screenshot_root)
            raise ScreenshotError(
                f"SHARE was tapped for {hold} ms but no capture appeared under "
                f"{where}; check that screenshots are enabled on the console and "
                "that the virtual pad is assigned")
        data, mime = self.client.shot_get(newest["path"])
        if data.startswith(b"\x89PNG"):
            mime = "image/png"
        elif data.startswith(b"\xff\xd8"):
            mime = "image/jpeg"
        else:
            mime = "application/octet-stream"
        shot = Screenshot(newest["path"], data, mime)
        if save_to:
            shot.save(Path(save_to).expanduser())
        return shot

    def screenshot(self, save_to: str | Path | None = None,
                   title_id: str | None = None, hold_ms: int | None = None) -> Screenshot:
        """Tap SHARE on the virtual pad and return the capture the system wrote.

        The system's screenshot shortcut is a short SHARE press; a long hold
        records a video clip instead. The pad's share bit is 0x1 on the virtual
        DS4 (0x80000 is R1), so the tap goes through PAD TAP rather than the
        payload's legacy SHOT command, which held the wrong bit for 1.3 s.
        """
        if save_to:
            self._owner_only("screenshot file output")
        if title_id:
            title_id = checked_title(title_id)
        hold = max(20, min(2000, int(hold_ms or self.config.screenshot_hold_ms)))
        if self.cloud_session:
            return self._screenshot_service(save_to, title_id, hold)
        before = {(entry.path, entry.size, entry.mtime)
                  for entry in self._images(title_id)}
        try:
            self.pad_tap("share", hold)
        except ServerError as exc:
            if exc.name == "PAD_UNAVAILABLE":
                raise ScreenshotError(
                    "the virtual pad is not attached or not assigned; run "
                    "slopvisor_controller_connect and accept the console's 'Who's "
                    "using this controller?' prompt, then check "
                    "slopvisor_service_log for the klog handle") from exc
            raise
        deadline = time.monotonic() + self.config.screenshot_timeout
        newest: RemoteFile | None = None
        while time.monotonic() < deadline:
            fresh = [entry for entry in self._images(title_id)
                     if (entry.path, entry.size, entry.mtime) not in before]
            if fresh:
                newest = max(fresh, key=lambda entry: (entry.mtime, entry.path))
                break
            time.sleep(0.3)
        if newest is None:
            where = (f"{self.config.screenshot_root}/NPXS20001/{title_id}"
                     if title_id else self.config.screenshot_root)
            raise ScreenshotError(
                f"SHARE was tapped for {hold} ms but no capture appeared under "
                f"{where}; check that screenshots are enabled on the console and "
                "that the virtual pad is assigned")
        data = self._ftp.download(newest.path)
        if data.startswith(b"\x89PNG"):
            mime = "image/png"
        elif data.startswith(b"\xff\xd8"):
            mime = "image/jpeg"
        else:
            mime = "application/octet-stream"
        shot = Screenshot(newest.path, data, mime)
        if save_to:
            shot.save(Path(save_to).expanduser())
        return shot

    # -- batch --------------------------------------------------------------------------
    def sequence(self, steps: list[dict]) -> list[dict]:
        """Execute a list of {tool, arguments} steps in one MCP round trip."""
        from .mcp import execute_tool  # local import avoids a cycle

        results = []
        for index, step in enumerate(steps):
            tool = str(step.get("tool", ""))
            if tool == "slopvisor_sequence":
                raise SlopvisorError("nested slopvisor_sequence is not allowed")
            result = execute_tool(self, tool, step.get("arguments") or {})
            results.append({"index": index, "tool": tool, "result": result})
            if result.get("isError") and step.get("stop_on_error", True):
                break
        return results
