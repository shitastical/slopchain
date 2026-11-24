"""High-level PS4 operations used by both the CLI and the MCP server."""

from __future__ import annotations

import hashlib
import os
import re
import time
from dataclasses import dataclass, field
from pathlib import Path, PurePosixPath
from typing import Callable

from .client import (ConsoleFTP, KlogClient, NoReply, PayloadLoader, ProtocolError,
                     RemoteFile, ScreenshotError, ServerError, ServiceClient,
                     SlopvisorError, Unreachable)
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
    "share": 0x00080000,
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
PAYLOAD_COPIES = ("/data/payloads/slopvisor.elf",
                  "/user/data/payloads/slopvisor.elf")
RELOAD_STATE_PATHS = ("/user/data/slopvisor/reload-state",
                      "/data/slopvisor/reload-state")

_BUILD_RE = re.compile(rb"slopvisor-\d+\.\d+\.\d+(?:-[A-Za-z0-9.]+)?")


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
    """Normalize an absolute console path and reject the protected ACNH tree."""
    text = str(PurePosixPath(str(path)))
    if not text.startswith("/"):
        raise SlopvisorError(f"console path must be absolute: {path}")
    text = "/" + text.lstrip("/")
    lowered = text.lower()
    for prefix in PROTECTED_PATHS:
        if lowered == prefix or lowered.startswith(prefix + "/"):
            raise SlopvisorError(f"refusing protected console path: {path}")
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
    payload_dir: str = "/data/payloads"
    klog_port: int = 3232
    klog_timeout: float = 2.0
    auto_host: bool = False

    @classmethod
    def from_env(cls, env: dict[str, str] | None = None) -> "Config":
        env = os.environ if env is None else env
        host = env.get("PS4_HOST", "").strip()
        if not host:
            raise SlopvisorError(
                "PS4_HOST is not set. Set it to 'auto' to discover the console on the "
                'local subnet, or to a fixed address such as "192.168.0.4".')
        auto = host.lower() in ("auto", "discover")
        if auto:
            found = discover_console()
            if found is None:
                raise SlopvisorError(
                    "PS4_HOST=auto found no console on the local /24. Check that the "
                    "console is on the same network, or set PS4_HOST to its address.")
            host = found.host
        return cls(
            host=host,
            auto_host=auto,
            port=int(env.get("SLOPVISOR_PORT") or env.get("PS4_PORT") or 9103),
            ftp_port=int(env.get("PS4_FTP_PORT") or 2121),
            ftp_user=env.get("PS4_FTP_USER") or "anonymous",
            ftp_password=env.get("PS4_FTP_PASSWORD") or "",
            timeout=float(env.get("PS4_TIMEOUT") or 20),
            transfer_timeout=float(env.get("PS4_TRANSFER_TIMEOUT") or 900),
            screenshot_root=env.get("PS4_SCREENSHOT_ROOT") or "/user/av_contents/photo",
            screenshot_timeout=float(env.get("PS4_SCREENSHOT_TIMEOUT") or 20),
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


@dataclass
class Console:
    config: Config
    client: ServiceClient | None = None
    ftp_factory: Callable[..., ConsoleFTP] = ConsoleFTP
    _ftp: ConsoleFTP | None = field(default=None, init=False, repr=False)
    _last_discovery: float = field(default=0.0, init=False, repr=False)

    def __post_init__(self) -> None:
        if self.client is None:
            self.client = ServiceClient(self.config.host, self.config.port,
                                        self.config.timeout)
        if self._ftp is None:
            self._ftp = self.ftp_factory(self.config.host, self.config.ftp_port,
                                         self.config.ftp_user, self.config.ftp_password)
        self._last_discovery = time.monotonic()

    @classmethod
    def from_env(cls, env: dict[str, str] | None = None) -> "Console":
        return cls(Config.from_env(env))

    def refresh_host(self, interval: float = 60.0) -> bool:
        """Re-scan when PS4_HOST=auto, and rebuild clients if the address moved."""
        if not self.config.auto_host:
            return False
        now = time.monotonic()
        if now - self._last_discovery < interval:
            return False
        self._last_discovery = now
        found = discover_console(use_cache=False)
        if found is None or found.host == self.config.host:
            return False
        self.config.host = found.host
        self.client = ServiceClient(self.config.host, self.config.port,
                                    self.config.timeout)
        self._ftp = self.ftp_factory(self.config.host, self.config.ftp_port,
                                     self.config.ftp_user, self.config.ftp_password)
        return True

    # -- basics -------------------------------------------------------------------------
    def info(self) -> dict:
        data = self.client.ping()
        data["host"] = self.config.host
        data["port"] = self.config.port
        try:
            data["capabilities"] = sorted(self.client.capabilities())
        except SlopvisorError as exc:
            data["capabilities_error"] = str(exc)
        local = local_payload_build()
        if local:
            data["local_payload_build"] = local
            data["build_matches_local"] = data.get("build") == local
            if not data["build_matches_local"]:
                data["build_warning"] = (
                    f"live build {data.get('build')} differs from the local payload "
                    f"{local}; reboot or reload the console to activate it")
        return data

    def logs(self, lines: int = 200) -> list[str]:
        return self.client.logs(lines)

    def klog(self, max_bytes: int = 65536, timeout: float | None = None) -> dict:
        reader = KlogClient(self.config.host, self.config.klog_port,
                            self.config.klog_timeout if timeout is None else timeout)
        text = reader.read(max_bytes)
        return {"port": self.config.klog_port, "bytes": len(text.encode("utf-8")),
                "text": text}

    def listdir(self, remote: str = "/data", limit: int = 500) -> dict:
        remote = checked_remote(remote)
        entries = sorted(self._ftp.listdir(remote), key=lambda entry: entry.name.lower())
        shown = entries[:max(1, limit)]
        return {"remote": remote, "count": len(entries), "truncated": len(entries) > len(shown),
                "entries": [{"name": entry.name, "path": entry.path, "size": entry.size,
                             "mtime": entry.mtime} for entry in shown]}

    def download(self, remote: str, save_to: str | Path | None = None,
                 max_bytes: int = 1024 * 1024) -> dict:
        remote = checked_remote(remote)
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
        remote = checked_remote(remote)
        self._ftp.ensure_dir(remote)
        return {"remote": remote, "created": True}

    def delete(self, remote: str) -> dict:
        remote = checked_remote(remote)
        self._ftp.delete_file(remote)
        return {"remote": remote, "deleted": True}

    def rmdir(self, remote: str) -> dict:
        remote = checked_remote(remote)
        self._ftp.rmdir(remote)
        return {"remote": remote, "removed": True}

    def move(self, source: str, destination: str) -> dict:
        source = checked_remote(source)
        destination = checked_remote(destination)
        self._ftp.rename(source, destination)
        return {"source": source, "destination": destination, "moved": True}

    def upload(self, local: str | Path, remote: str | None = None) -> dict:
        path = Path(local).expanduser()
        remote = checked_remote(remote or str(PurePosixPath("/data/pkg") / path.name))
        if not path.is_file():
            raise SlopvisorError(f"local file not found: {path}")
        started = time.monotonic()
        digest = self.client.put(remote, path, timeout=self.config.transfer_timeout)
        return {"remote": remote, "bytes": path.stat().st_size, "sha256": digest,
                "seconds": round(time.monotonic() - started, 3)}

    def install(self, local: str | Path, remote: str | None = None,
                launch: str | bool | None = None, wait_seconds: float = 0,
                skip_upload: bool = False) -> dict:
        path = Path(local).expanduser()
        remote = checked_remote(remote or str(PurePosixPath("/data/pkg") / path.name))
        result: dict = {"package": str(path), "remote": remote}
        if not skip_upload:
            result["upload"] = self.upload(path, remote)
        title = self.client.command(f"INSTALL {remote}",
                                    timeout=self.config.transfer_timeout).strip()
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
        self.client.command(f"UNINSTALL {title}")
        return {"title_id": title, "uninstalled": True}

    def launch(self, title: str, threaded: bool = False) -> int:
        if threaded:
            reply = self.client.command(f"LAUNCHT {title} 1 thread", timeout=60)
            tail = reply.split()[-1]
            if tail.startswith("0x"):
                return int(tail, 16)
            return int(tail)
        return int(self.client.command(f"LAUNCH {title}", timeout=60))

    def kill(self, title: str | None = None, app_id: int | None = None) -> dict:
        if app_id is not None:
            reply = self.client.command(f"KILLID {app_id}", timeout=60)
            return {"app_id": int(reply)}
        if not title:
            raise SlopvisorError("kill needs title_id or app_id")
        reply = self.client.command(f"KILL {title}", timeout=60)
        return {"title_id": title, "app_id": int(reply)}

    def status(self, title: str) -> dict:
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
        """Wait for the payload's token-tagged thread-exit evidence over FTP."""
        deadline = time.monotonic() + max(0.5, timeout)
        saw_exiting = False
        while time.monotonic() < deadline:
            for path in RELOAD_STATE_PATHS:
                try:
                    text = self._ftp.read_text(path)
                except SlopvisorError:
                    continue
                if not text or f"token={token}" not in text:
                    continue
                if "state=failed" in text:
                    return text
                if "state=exiting" in text:
                    if not saw_exiting:
                        # Give a returning thr_exit time to overwrite the file.
                        saw_exiting = True
                        time.sleep(0.5)
                        break
                    return text
            else:
                time.sleep(0.1)
        return None

    def reload(self, local: str | Path | None = None, allow_9090: bool = False,
               loader_port: int = 9090, timeout_seconds: float = 20.0,
               loader: PayloadLoader | None = None) -> dict:
        """Prepare or perform a no-reboot payload update.

        Preflight (allow_9090=False) is read-only: it checks the local ELF, the
        live RELOAD capability and the build mismatch, but uploads nothing and
        never connects to 9090. With explicit approval, upload both payload
        copies, ask the old payload to end its thread, verify its exit evidence,
        send the ELF to GoldHEN's 9090 loader, and wait for the new build.
        """
        path = (Path(local).expanduser() if local else
                Path(__file__).resolve().parent.parent / "payload" / "slopvisor.elf")
        if not path.is_file():
            raise SlopvisorError(f"local payload not found: {path}")
        data = path.read_bytes()
        build = payload_build_bytes(data)
        if not build:
            raise SlopvisorError(f"no build string in payload: {path}")
        if len(data) > 4 * 1024 * 1024:
            raise SlopvisorError(f"payload is unexpectedly large: {len(data)} bytes")

        info = self.info()
        live_build = info.get("build")
        caps = set(info.get("capabilities") or [])
        common = {
            "local_payload": str(path),
            "local_build": build,
            "live_build": live_build,
            "payload_bytes": len(data),
            "upload_targets": list(PAYLOAD_COPIES),
            "allow_9090": bool(allow_9090),
        }
        if live_build == build:
            return {**common, "ready": True, "already_live": True,
                    "activated": False,
                    "note": "this build is already answering on 9103; nothing was sent"}
        if "reload" not in caps:
            raise SlopvisorError(
                f"live {live_build} has no RELOAD command; start the new payload once "
                "from GoldHEN's payload menu (no reboot needed), then later updates "
                "can use this command")
        if not allow_9090:
            return {**common, "ready": True, "already_live": False,
                    "activated": False, "sent_9090": False, "uploaded": [],
                    "note": ("preflight only: nothing was uploaded or sent to 9090. "
                             "Re-run with explicit 9090 approval to activate the new build.")}

        timeout_seconds = max(5.0, min(60.0, float(timeout_seconds)))
        loader = loader or PayloadLoader(self.config.host, loader_port,
                                         timeout=min(10.0, timeout_seconds))
        # Do not open a probe connection: GoldHEN's BinLoader treats an empty
        # connection as a failed payload and can stop listening. The first 9090
        # contact must be the actual ELF send, after the old thread has exited.

        uploads = []
        local_sha = hashlib.sha256(data).hexdigest()
        for remote in PAYLOAD_COPIES:
            self._ftp.ensure_dir(str(PurePosixPath(remote).parent))
            self._ftp.upload(path, remote)
            remote_data = self._ftp.download(remote, max_bytes=max(1, len(data) + 1024))
            remote_sha = hashlib.sha256(remote_data).hexdigest()
            if remote_sha != local_sha:
                raise SlopvisorError(
                    f"payload verification failed at {remote} "
                    f"(console {remote_sha}, local {local_sha}); nothing was sent to 9090")
            uploads.append({"remote": remote, "bytes": len(remote_data),
                            "sha256": remote_sha})

        reply = self.client.command("RELOAD", timeout=10)
        parts = reply.split()
        if len(parts) != 2 or parts[0] != "RELOAD" or not parts[1].isdigit():
            raise ProtocolError(f"RELOAD: unexpected reply {reply!r}")
        token = parts[1]
        # The old payload hands its listening socket to the replacement, so 9103
        # stays bound throughout the handoff; port closure is not evidence of
        # anything. The token-tagged exit-state file is.
        state = self._read_reload_state(token, timeout=6.0)
        if state is None:
            raise SlopvisorError(
                "could not confirm that the old payload thread exited; 9090 was not "
                "touched. Use GoldHEN's payload menu or reboot before retrying.")
        if "state=failed" in state:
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
                f"9090 ({exc}); 9103 is offline. Reboot the console or start the "
                "payload from GoldHEN's payload menu.") from exc
        deadline = time.monotonic() + timeout_seconds
        last = "no reply from 9103"
        while time.monotonic() < deadline:
            try:
                new_info = self.info()
            except SlopvisorError as exc:
                last = str(exc)
            else:
                if new_info.get("build") == build:
                    return {**common, "ready": True, "activated": True,
                            "sent_9090": True, "loader_bytes": sent, "token": token,
                            "uploaded": uploads, "pid": new_info.get("pid"),
                            "capabilities": new_info.get("capabilities")}
                last = f"9103 still reports {new_info.get('build')}"
            time.sleep(0.25)
        raise SlopvisorError(
            f"the new ELF was sent to 9090 but {build} did not answer within "
            f"{timeout_seconds:.0f}s ({last}); check klog and use GoldHEN's payload "
            "menu or reboot")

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
                        "or call ps4_pad_tap with cross."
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
                "choose the profile on the console, then run ps4_pad_status."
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
    def _images(self) -> list[RemoteFile]:
        return self._ftp.list_images(self.config.screenshot_root, depth=2)

    def screenshot(self, save_to: str | Path | None = None) -> Screenshot:
        """Trigger the system screenshot shortcut and return the newest PNG.

        The shortcut is the long-press SHARE gesture, injected by the virtual pad.
        That is deliberate: sceScreenShotCapture is an undocumented VSH call and
        calling it with a guessed prototype risks taking down the service.
        """
        before = {(entry.path, entry.size, entry.mtime) for entry in self._images()}
        try:
            self.client.command("SHOT", timeout=15)
        except ServerError as exc:
            if exc.name == "UNKNOWN_COMMAND":
                raise ScreenshotError(
                    "this payload has no SHOT support; deploy slopvisor 0.2 or newer") from exc
            if exc.name == "PAD_UNAVAILABLE":
                raise ScreenshotError(
                    "the virtual pad is not attached or not assigned; run "
                    "ps4_pad_connect and accept the console's 'Who's using this "
                    "controller?' prompt, then check ps4_logs for the klog handle") from exc
            raise
        deadline = time.monotonic() + self.config.screenshot_timeout
        newest: RemoteFile | None = None
        while time.monotonic() < deadline:
            images = self._images()
            fresh = [entry for entry in images
                     if (entry.path, entry.size, entry.mtime) not in before]
            if fresh:
                newest = max(fresh, key=lambda entry: (entry.mtime, entry.path))
                break
            time.sleep(0.4)
        if newest is None:
            raise ScreenshotError(
                "no screenshot appeared under "
                f"{self.config.screenshot_root}; check the console's screenshot "
                "shortcut and that the virtual pad is assigned")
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
            if tool == "ps4_sequence":
                raise SlopvisorError("nested ps4_sequence is not allowed")
            result = execute_tool(self, tool, step.get("arguments") or {})
            results.append({"index": index, "tool": tool, "result": result})
            if result.get("isError") and step.get("stop_on_error", True):
                break
        return results
