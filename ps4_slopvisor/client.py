"""Transport for the console service and the console's FTP server.

The service protocol is one newline-terminated command per TCP connection. Every
reply starts with ``OK`` or ``ERR <NAME> <hex>``; LOGS additionally sends one
line per entry and ends with a single dot.
"""

from __future__ import annotations

import ftplib
import hashlib
import io
import socket
import time
from dataclasses import dataclass
from pathlib import Path, PurePosixPath
from typing import Iterable, NamedTuple


class SlopvisorError(Exception):
    pass


class Unreachable(SlopvisorError):
    pass


class ReloadError(SlopvisorError):
    """A reload failed after it may already have changed the live payload.

    ``result`` carries the structured state observed before the error so a
    caller can decide whether the console is still serving, needs a fallback,
    or needs a reboot. It is never a claim that the transaction completed.
    """

    def __init__(self, message: str, result: dict | None = None):
        super().__init__(message)
        self.result = result or {}


class NoReply(SlopvisorError):
    pass


class ProtocolError(SlopvisorError):
    pass


class ServerError(SlopvisorError):
    def __init__(self, name: str, code: str = "", raw: str = ""):
        self.name = name
        self.code = code
        self.raw = raw
        super().__init__(f"{name} {code}".strip())


class ScreenshotError(SlopvisorError):
    pass


class MissingFile(SlopvisorError):
    """The FTP server answered 550 for this path."""


def parse_error(reply: str) -> ServerError:
    parts = reply.split()
    return ServerError(parts[1] if len(parts) > 1 else "ERROR",
                       parts[2] if len(parts) > 2 else "", reply)


def _read_line(sock: socket.socket) -> str:
    data = bytearray()
    while not data.endswith(b"\n"):
        try:
            part = sock.recv(4096)
        except TimeoutError as exc:
            raise NoReply("no reply before the socket timeout") from exc
        except OSError as exc:
            raise Unreachable(str(exc)) from exc
        if not part:
            break
        data.extend(part)
        if len(data) > (1 << 16):
            break
    return bytes(data).split(b"\n", 1)[0].decode("utf-8", "replace").strip()


class ServiceClient:
    """One connection per command, as the payload expects."""

    def __init__(self, host: str, port: int = 9103, timeout: float = 20.0):
        self.host = host
        self.port = port
        self.timeout = timeout

    def exchange(self, line: str, payload: Path | None = None,
                 timeout: float | None = None) -> str:
        timeout = self.timeout if timeout is None else timeout
        # Every command is one newline-terminated line. Reject embedded line
        # breaks here as a last line of defence, even if a caller forgot to
        # validate an argument before interpolating it.
        if not isinstance(line, str) or not line or len(line) > 8192:
            raise SlopvisorError("console command must be 1-8192 characters")
        if any(char in line for char in "\r\n\x00"):
            raise SlopvisorError("console command contains a line break or NUL")
        try:
            sock = socket.create_connection((self.host, self.port), timeout)
        except OSError as exc:
            raise Unreachable(f"{self.host}:{self.port}: {exc}") from exc
        try:
            sock.settimeout(timeout)
            sock.sendall(line.encode("utf-8") + b"\n")
            if payload is not None:
                with open(payload, "rb") as fh:
                    while True:
                        chunk = fh.read(1 << 20)
                        if not chunk:
                            break
                        sock.sendall(chunk)
            reply = _read_line(sock)
            if not reply:
                raise NoReply(f"{line.split()[0]}: no reply (connection closed)")
            return reply
        except (NoReply, Unreachable):
            raise
        except OSError as exc:
            raise Unreachable(str(exc)) from exc
        finally:
            sock.close()

    def command(self, line: str, timeout: float | None = None) -> str:
        reply = self.exchange(line, timeout=timeout)
        if reply.startswith("ERR "):
            raise parse_error(reply)
        if not reply.startswith("OK"):
            raise ProtocolError(f"{line.split()[0]}: unexpected reply {reply!r}")
        return reply[2:].strip()

    def ping(self) -> dict:
        parts = self.command("PING").split()
        info = {"build": parts[0] if parts else "", "uptime_ms": None, "pid": None}
        if len(parts) > 1 and parts[1].isdigit():
            info["uptime_ms"] = int(parts[1])
        if len(parts) > 2 and parts[2].lstrip("-").isdigit():
            info["pid"] = int(parts[2])
        return info

    def capabilities(self) -> set[str]:
        try:
            reply = self.command("CAPS")
        except ServerError as exc:
            if exc.name == "UNKNOWN_COMMAND":
                return {"core"}
            raise
        return {part for part in reply.replace(",", " ").split() if part}

    def shot_info(self, title: str | None = None,
                  timeout: float | None = None) -> dict:
        """Return the newest screenshot under the payload's photo root.

        The shared/cloud build exposes metadata and image bytes through the
        grant-gated service, so a cloud link never needs GoldHEN's FTP port.
        """
        line = "SHOTINFO"
        if title:
            if not isinstance(title, str) or len(title) != 9 or "\n" in title or "\r" in title:
                raise SlopvisorError("screenshot title must be a 9-character title id")
            line += f" {title.strip().upper()}"
        reply = self.command(line, timeout=timeout)
        parts = reply.split(" ", 3)
        if len(parts) != 4 or parts[0] != "SHOT":
            raise ProtocolError(f"SHOTINFO: unexpected reply {reply!r}")
        try:
            size = int(parts[1])
            mtime = int(parts[2])
        except ValueError as exc:
            raise ProtocolError(f"SHOTINFO: bad metadata {reply!r}") from exc
        if size <= 0 or size > 8 * 1024 * 1024:
            raise ProtocolError("SHOTINFO: screenshot size is outside the allowed range")
        return {"size": size, "mtime": mtime, "path": parts[3]}

    def shot_get(self, remote: str, timeout: float | None = None) -> tuple[bytes, str]:
        """Fetch one screenshot after SHOTINFO. Never returns more than 8 MiB."""
        if not isinstance(remote, str) or not remote or len(remote) > 511:
            raise SlopvisorError("screenshot path must be 1-511 characters")
        if any(char in remote for char in "\r\n\x00"):
            raise SlopvisorError("screenshot path contains a line break or NUL")
        timeout = self.timeout if timeout is None else timeout
        try:
            sock = socket.create_connection((self.host, self.port), timeout)
        except OSError as exc:
            raise Unreachable(f"{self.host}:{self.port}: {exc}") from exc
        try:
            sock.settimeout(timeout)
            sock.sendall(f"SHOTGET {remote}\n".encode())
            fh = sock.makefile("rb")
            try:
                header = fh.readline(256).decode("utf-8", "replace").strip()
                if header.startswith("ERR "):
                    raise parse_error(header)
                if not header.startswith("OK "):
                    raise ProtocolError(f"SHOTGET: unexpected reply {header!r}")
                fields = header.split(" ", 3)
                if len(fields) != 4 or fields[1] != "SHOT":
                    raise ProtocolError(f"SHOTGET: unexpected reply {header!r}")
                try:
                    size = int(fields[2])
                except ValueError as exc:
                    raise ProtocolError(f"SHOTGET: bad size {header!r}") from exc
                if size <= 0 or size > 8 * 1024 * 1024:
                    raise ProtocolError("SHOTGET: screenshot size is outside the allowed range")
                data = bytearray()
                while len(data) < size:
                    chunk = fh.read(size - len(data))
                    if not chunk:
                        break
                    data.extend(chunk)
                if len(data) != size:
                    raise ProtocolError("SHOTGET: truncated screenshot")
                return bytes(data), fields[3]
            finally:
                fh.close()
        except TimeoutError as exc:
            raise NoReply("SHOTGET: no reply before the socket timeout") from exc
        except (NoReply, Unreachable):
            raise
        except OSError as exc:
            raise Unreachable(str(exc)) from exc
        finally:
            sock.close()

    def put(self, remote: str, path: Path, timeout: float | None = None) -> str:
        size = path.stat().st_size
        reply = self.exchange(f"PUT {remote} {size}", payload=path, timeout=timeout)
        if reply.startswith("ERR "):
            raise parse_error(reply)
        if not reply.startswith("OK"):
            raise ProtocolError(f"PUT: unexpected reply {reply!r}")
        digest = reply[2:].strip()
        local = hashlib.sha256()
        with open(path, "rb") as fh:
            for chunk in iter(lambda: fh.read(1 << 20), b""):
                local.update(chunk)
        if digest != local.hexdigest():
            raise ProtocolError(f"PUT: hash mismatch (console {digest}, local {local.hexdigest()})")
        return digest

    def logs(self, count: int = 200, timeout: float | None = None) -> list[str]:
        timeout = self.timeout if timeout is None else timeout
        count = max(1, min(256, int(count)))
        try:
            sock = socket.create_connection((self.host, self.port), timeout)
        except OSError as exc:
            raise Unreachable(f"{self.host}:{self.port}: {exc}") from exc
        lines: list[str] = []
        try:
            sock.settimeout(timeout)
            sock.sendall(f"LOGS {count}\n".encode())
            fh = sock.makefile("rb")
            try:
                header = fh.readline().decode("utf-8", "replace").strip()
                if header.startswith("ERR "):
                    raise parse_error(header)
                if not header.startswith("OK"):
                    raise ProtocolError(f"LOGS: unexpected reply {header!r}")
                for raw in fh:
                    text = raw.decode("utf-8", "replace").rstrip("\r\n")
                    if text == ".":
                        break
                    lines.append(text)
            finally:
                fh.close()
        except TimeoutError as exc:
            raise NoReply("LOGS: no reply before the socket timeout") from exc
        except OSError as exc:
            raise Unreachable(str(exc)) from exc
        finally:
            sock.close()
        return lines


class PayloadLoader:
    """GoldHEN's raw-ELF BinLoader, normally on port 9090.

    GoldHEN accepts one payload per connection: send the ELF bytes, close the
    write side, and let the connection close. It does not send a protocol reply.
    """

    def __init__(self, host: str, port: int = 9090, timeout: float = 10.0):
        self.host = host
        self.port = port
        self.timeout = max(0.5, float(timeout))

    def send(self, data: bytes) -> int:
        if not data:
            raise SlopvisorError("refusing to send an empty payload")
        try:
            sock = socket.create_connection((self.host, self.port), self.timeout)
        except OSError as exc:
            raise Unreachable(f"payload loader {self.host}:{self.port}: {exc}") from exc
        try:
            sock.settimeout(self.timeout)
            sock.sendall(data)
            try:
                sock.shutdown(socket.SHUT_WR)
            except OSError:
                pass
            # GoldHEN normally closes without replying. Drain a short diagnostic
            # if one arrives, but never wait for it.
            try:
                sock.settimeout(0.5)
                sock.recv(1024)
            except (TimeoutError, OSError):
                pass
        except OSError as exc:
            raise Unreachable(f"payload loader {self.host}:{self.port}: {exc}") from exc
        finally:
            sock.close()
        return len(data)


class KlogClient:
    """One-shot reader for GoldHEN's kernel log TCP stream (default port 3232).

    GoldHEN serves one klog client at a time. Connect, drain for a short idle
    window, and close; never keep this socket open across commands.
    """

    def __init__(self, host: str, port: int = 3232, timeout: float = 2.0,
                 connect=None):
        self.host = host
        self.port = port
        self.timeout = max(0.1, float(timeout))
        self._connect = connect or socket.create_connection

    def read(self, max_bytes: int = 65536, idle_timeout: float = 0.5,
             duration: float | None = None) -> str:
        """Read klog until max_bytes, or for `duration` seconds when given.

        A crash can happen seconds after launch, so a caller that starts the
        read before launching needs the socket to stay open through quiet
        periods instead of returning at the first idle timeout.
        """
        if max_bytes < 1:
            raise SlopvisorError("klog max_bytes must be positive")
        try:
            sock = self._connect((self.host, self.port), self.timeout)
        except OSError as exc:
            raise Unreachable(f"klog {self.host}:{self.port}: {exc}") from exc
        chunks: list[bytes] = []
        total = 0
        deadline = time.monotonic() + (duration if duration else self.timeout)
        try:
            while total < max_bytes:
                remaining = deadline - time.monotonic()
                if remaining <= 0:
                    break
                sock.settimeout(min(max(0.05, idle_timeout), remaining))
                try:
                    part = sock.recv(min(8192, max_bytes - total))
                except TimeoutError:
                    if duration:
                        continue
                    break
                except OSError as exc:
                    if chunks:
                        break
                    raise Unreachable(f"klog {self.host}:{self.port}: {exc}") from exc
                if not part:
                    break
                chunks.append(part)
                total += len(part)
        finally:
            sock.close()
        return b"".join(chunks).decode("utf-8", "replace")


def sha256_file(path: Path) -> str:
    digest = hashlib.sha256()
    with open(path, "rb") as fh:
        for chunk in iter(lambda: fh.read(1 << 20), b""):
            digest.update(chunk)
    return digest.hexdigest()


class RemoteFile(NamedTuple):
    path: str
    name: str
    size: int
    mtime: float


def _parse_mdtm(value: str) -> float:
    value = value.strip()
    if len(value) < 14 or not value[:14].isdigit():
        return 0.0
    try:
        return time.mktime(time.strptime(value[:14], "%Y%m%d%H%M%S"))
    except (OverflowError, ValueError):
        return 0.0


def _parse_list_line(line: str, directory: str) -> RemoteFile | None:
    parts = line.split(None, 8)
    if len(parts) < 9 or not parts[0] or parts[0][0] not in "-dl":
        return None
    name = parts[8]
    if name in (".", ".."):
        return None
    try:
        size = int(parts[4])
    except ValueError:
        size = 0
    mtime = 0.0
    try:
        stamp = f"{parts[5]} {parts[6]} {parts[7]}"
        fmt = "%b %d %Y" if ":" not in parts[7] else "%b %d %H:%M"
        parsed = time.strptime(stamp, fmt)
        if ":" in parts[7]:
            parsed = time.struct_time((time.localtime().tm_year, parsed.tm_mon, parsed.tm_mday,
                                       parsed.tm_hour, parsed.tm_min, 0, 0, 0, -1))
        mtime = time.mktime(parsed)
    except (ValueError, OverflowError):
        pass
    return RemoteFile(str(PurePosixPath(directory) / name), name, size, mtime)


class ConsoleFTP:
    """Small FTP client for screenshot retrieval and payload installation."""

    def __init__(self, host: str, port: int = 2121, user: str = "anonymous",
                 password: str = "", timeout: float = 30.0):
        self.host = host
        self.port = port
        self.user = user
        self.password = password
        self.timeout = timeout

    def _connect(self) -> ftplib.FTP:
        ftp = ftplib.FTP()
        ftp.encoding = "utf-8"
        try:
            ftp.connect(self.host, self.port, timeout=self.timeout)
            ftp.login(self.user, self.password)
        except (OSError, ftplib.Error) as exc:
            try:
                ftp.close()
            except Exception:
                pass
            raise Unreachable(f"FTP {self.host}:{self.port}: {exc}") from exc
        return ftp

    def listdir(self, directory: str) -> list[RemoteFile]:
        ftp = self._connect()
        try:
            entries: list[RemoteFile] = []
            try:
                for name, facts in ftp.mlsd(directory):
                    kind = facts.get("type", "")
                    if kind not in ("file", "dir", ""):
                        continue
                    size = int(facts.get("size", "0") or 0)
                    mtime = _parse_mdtm(facts.get("modify", ""))
                    entries.append(RemoteFile(str(PurePosixPath(directory) / name), name,
                                              size, mtime))
                return entries
            except (ftplib.Error, OSError):
                pass
            lines: list[str] = []
            try:
                ftp.retrlines(f"LIST {directory}", lines.append)
            except ftplib.Error as exc:
                raise ProtocolError(f"FTP LIST {directory}: {exc}") from exc
            for line in lines:
                entry = _parse_list_line(line, directory)
                if entry is not None:
                    entries.append(entry)
            return entries
        finally:
            ftp.close()

    def download(self, path: str, max_bytes: int | None = None) -> bytes:
        ftp = self._connect()
        try:
            buf = io.BytesIO()

            def write(chunk: bytes) -> None:
                if max_bytes is not None and buf.tell() + len(chunk) > max_bytes:
                    raise ProtocolError(
                        f"FTP RETR {path}: file exceeds the {max_bytes}-byte limit")
                buf.write(chunk)

            try:
                ftp.retrbinary(f"RETR {path}", write)
            except ftplib.error_perm as exc:
                if str(exc).startswith("550"):
                    raise MissingFile(path) from exc
                raise ProtocolError(f"FTP RETR {path}: {exc}") from exc
            except ftplib.Error as exc:
                raise ProtocolError(f"FTP RETR {path}: {exc}") from exc
            return buf.getvalue()
        finally:
            ftp.close()

    def delete_file(self, path: str) -> None:
        ftp = self._connect()
        try:
            try:
                ftp.delete(path)
            except ftplib.error_perm as exc:
                if str(exc).startswith("550"):
                    raise MissingFile(path) from exc
                raise ProtocolError(f"FTP DELE {path}: {exc}") from exc
            except ftplib.Error as exc:
                raise ProtocolError(f"FTP DELE {path}: {exc}") from exc
        finally:
            ftp.close()

    def rmdir(self, path: str) -> None:
        ftp = self._connect()
        try:
            try:
                ftp.rmd(path)
            except ftplib.error_perm as exc:
                if str(exc).startswith("550"):
                    raise MissingFile(path) from exc
                raise ProtocolError(f"FTP RMD {path}: {exc}") from exc
            except ftplib.Error as exc:
                raise ProtocolError(f"FTP RMD {path}: {exc}") from exc
        finally:
            ftp.close()

    def rename(self, source: str, destination: str) -> None:
        ftp = self._connect()
        try:
            try:
                ftp.rename(source, destination)
            except ftplib.error_perm as exc:
                if str(exc).startswith("550"):
                    raise MissingFile(source) from exc
                raise ProtocolError(f"FTP RNFR {source}: {exc}") from exc
            except ftplib.Error as exc:
                raise ProtocolError(f"FTP RNFR {source}: {exc}") from exc
        finally:
            ftp.close()

    def ensure_dir(self, path: str) -> None:
        """Create path (and missing parents) and verify it is a directory."""
        ftp = self._connect()
        try:
            current = "/" if path.startswith("/") else ""
            for part in PurePosixPath(path).parts:
                if part == "/":
                    continue
                current = str(PurePosixPath(current) / part)
                try:
                    ftp.mkd(current)
                except ftplib.error_perm as exc:
                    if not str(exc).startswith("550"):
                        raise
            ftp.cwd(path)
        except ftplib.Error as exc:
            raise ProtocolError(f"FTP MKD {path}: {exc}") from exc
        finally:
            ftp.close()

    def upload(self, local: Path, remote: str) -> None:
        ftp = self._connect()
        try:
            parent = str(PurePosixPath(remote).parent)
            try:
                ftp.cwd(parent)
            except ftplib.Error:
                pass
            with open(local, "rb") as fh:
                ftp.storbinary(f"STOR {remote}", fh)
        except ftplib.Error as exc:
            raise ProtocolError(f"FTP STOR {remote}: {exc}") from exc
        finally:
            ftp.close()

    def read_text(self, path: str) -> str | None:
        try:
            return self.download(path).decode("utf-8", "replace")
        except MissingFile:
            return None

    def exists(self, path: str) -> bool:
        """Return whether path is listed in its parent; raise if listing fails."""
        parent = str(PurePosixPath(path).parent)
        name = PurePosixPath(path).name
        return any(entry.name == name for entry in self.listdir(parent))

    def write_text(self, path: str, text: str) -> None:
        ftp = self._connect()
        try:
            data = text.encode("utf-8")
            ftp.storbinary(f"STOR {path}", io.BytesIO(data))
        except ftplib.Error as exc:
            raise ProtocolError(f"FTP STOR {path}: {exc}") from exc
        finally:
            ftp.close()

    def list_images(self, root: str, depth: int = 2) -> list[RemoteFile]:
        """List PNG/JPEG files under root, which contains one directory per title."""
        found: list[RemoteFile] = []
        queue: list[tuple[str, int]] = [(root, 0)]
        seen: set[str] = set()
        while queue:
            directory, level = queue.pop(0)
            if directory in seen:
                continue
            seen.add(directory)
            try:
                entries = self.listdir(directory)
            except (ProtocolError, Unreachable, MissingFile):
                continue
            for entry in entries:
                suffix = Path(entry.name).suffix.lower()
                if suffix in (".png", ".jpg", ".jpeg"):
                    found.append(entry)
                elif level < depth and suffix == "":
                    queue.append((entry.path, level + 1))
        return found
