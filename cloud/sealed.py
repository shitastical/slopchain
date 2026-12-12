"""Server-side codec for signed cloud actions.

The console never receives this file. It receives an opaque base64 frame,
verifies the Ed25519 signature, checks the session and sequence, and executes
one numeric opcode. Keeping the mapping here means the developer-facing link
and the console do not need the readable command surface.
"""

from __future__ import annotations

import base64
import socket
import struct
import time
from typing import Callable

from ps4_slopvisor.client import (
    ProtocolError,
    ServerError,
    SlopvisorError,
    Unreachable,
    parse_error,
)

ACTION_PREFIX = b"slopvisor-action-v1\n"
ACTION_VERSION = 1
ACTION_TTL = 10
MAX_LINE = 8192
MAX_SHOT = 8 * 1024 * 1024

OP_PING = 0x11
OP_CAPS = 0x12
OP_PAD = 0x21
OP_SHOTINFO = 0x31
OP_SHOTGET = 0x32
OP_LAUNCH = 0x41
OP_KILL = 0x42
OP_STATUS = 0x43
OP_WAIT = 0x44

_FIXED = {
    "PING": (OP_PING, ""),
    "CAPS": (OP_CAPS, ""),
}

_PREFIXED = {
    "PAD": OP_PAD,
    "SHOTINFO": OP_SHOTINFO,
    "SHOTGET": OP_SHOTGET,
    "LAUNCH": OP_LAUNCH,
    "KILL": OP_KILL,
    "STATUS": OP_STATUS,
    "WAIT": OP_WAIT,
}


def encode_action(opcode: int, args: str, session_id: str, sequence: int,
                  expires: int, signer: Callable[[bytes], bytes]) -> str:
    """Build one URL-safe action frame."""
    args_bytes = args.encode("ascii")
    session_bytes = session_id.encode("ascii")
    if not 1 <= len(session_bytes) <= 64:
        raise ValueError("session id must be 1-64 bytes")
    if len(args_bytes) > 4096:
        raise ValueError("action arguments exceed 4096 bytes")
    body = struct.pack(">BBHQQB", ACTION_VERSION, opcode, len(args_bytes),
                       int(sequence), int(expires), len(session_bytes))
    body += session_bytes + args_bytes
    signature = signer(ACTION_PREFIX + body)
    if len(signature) != 64:
        raise ValueError("signer must return a 64-byte Ed25519 signature")
    return "A " + base64.urlsafe_b64encode(body + signature).rstrip(b"=").decode("ascii")


class SealedServiceClient:
    """Minimal client for the sealed console build.

    It implements the methods ``ps4_slopvisor.console.Console`` uses for a
    cloud session. Anything outside the public cloud surface raises instead of
    falling back to a readable command.
    """

    def __init__(self, host: str, port: int, session_id: str,
                 signer: Callable[[bytes], bytes],
                 next_sequence: Callable[[], int | None],
                 timeout: float = 20.0) -> None:
        self.host = host
        self.port = port
        self.session_id = session_id
        self._signer = signer
        self._next_sequence = next_sequence
        self.timeout = timeout

    def _wire(self, opcode: int, args: str, timeout: float | None = None,
              ) -> str:
        sequence = self._next_sequence()
        if sequence is None or sequence < 1:
            raise SlopvisorError("cloud session is expired or revoked")
        expires = int(time.time()) + ACTION_TTL
        try:
            return encode_action(opcode, args, self.session_id, sequence,
                                 expires, self._signer)
        except (UnicodeEncodeError, ValueError) as exc:
            raise SlopvisorError(f"cannot encode cloud action: {exc}") from exc

    def _open(self, timeout: float | None = None) -> socket.socket:
        timeout = self.timeout if timeout is None else timeout
        try:
            sock = socket.create_connection((self.host, self.port), timeout)
        except OSError as exc:
            raise Unreachable(f"{self.host}:{self.port}: {exc}") from exc
        sock.settimeout(timeout)
        return sock

    @staticmethod
    def _read_line(sock: socket.socket) -> str:
        data = bytearray()
        while not data.endswith(b"\n"):
            try:
                chunk = sock.recv(4096)
            except TimeoutError as exc:
                raise ProtocolError("cloud service did not reply before timeout") from exc
            except OSError as exc:
                raise Unreachable(str(exc)) from exc
            if not chunk:
                break
            data.extend(chunk)
            if len(data) > MAX_LINE:
                raise ProtocolError("cloud service reply is too long")
        return bytes(data).split(b"\n", 1)[0].decode("utf-8", "replace").strip()

    def _exchange_action(self, opcode: int, args: str,
                         timeout: float | None = None) -> str:
        wire = self._wire(opcode, args, timeout)
        sock = self._open(timeout)
        try:
            sock.sendall(wire.encode("ascii") + b"\n")
            reply = self._read_line(sock)
        except OSError as exc:
            raise Unreachable(str(exc)) from exc
        finally:
            sock.close()
        if not reply:
            raise ProtocolError("cloud service closed without a reply")
        return reply

    def _action_for(self, line: str) -> tuple[int, str]:
        if line in _FIXED:
            return _FIXED[line]
        command, _, rest = line.partition(" ")
        opcode = _PREFIXED.get(command)
        if opcode is None:
            raise SlopvisorError(f"operation is not available in a cloud session: {command}")
        return opcode, rest

    def exchange(self, line: str, payload=None, timeout: float | None = None) -> str:
        if payload is not None:
            raise SlopvisorError("uploads are not available in a cloud session")
        opcode, args = self._action_for(line)
        if opcode == OP_SHOTGET:
            raise SlopvisorError("use shot_get for screenshot bytes")
        return self._exchange_action(opcode, args, timeout)

    def command(self, line: str, timeout: float | None = None) -> str:
        reply = self.exchange(line, timeout=timeout)
        if reply.startswith("ERR "):
            raise parse_error(reply)
        if not reply.startswith("OK"):
            raise ProtocolError(f"{line.split()[0]}: unexpected reply {reply!r}")
        return reply[2:].strip()

    def ping(self) -> dict:
        self.command("PING")
        return {"build": "", "uptime_ms": None, "pid": None}

    def capabilities(self) -> set[str]:
        reply = self.command("CAPS")
        return {part for part in reply.replace(",", " ").split() if part}

    def shot_info(self, title: str | None = None,
                  timeout: float | None = None) -> dict:
        args = ""
        if title:
            if not isinstance(title, str) or len(title) != 9:
                raise SlopvisorError("screenshot title must be a 9-character title id")
            args = title.strip().upper()
        reply = self.command(f"SHOTINFO {args}".strip(), timeout=timeout)
        parts = reply.split(" ", 3)
        if len(parts) != 4 or parts[0] != "SHOT":
            raise ProtocolError(f"SHOTINFO: unexpected reply {reply!r}")
        try:
            size = int(parts[1])
            mtime = int(parts[2])
        except ValueError as exc:
            raise ProtocolError(f"SHOTINFO: bad metadata {reply!r}") from exc
        if size <= 0 or size > MAX_SHOT:
            raise ProtocolError("SHOTINFO: screenshot size is outside the allowed range")
        return {"size": size, "mtime": mtime, "path": parts[3]}

    def shot_get(self, remote: str, timeout: float | None = None,
                 ) -> tuple[bytes, str]:
        if not isinstance(remote, str) or not 1 <= len(remote) <= 511:
            raise SlopvisorError("screenshot path must be 1-511 characters")
        if any(char in remote for char in "\r\n\x00"):
            raise SlopvisorError("screenshot path contains a line break or NUL")
        wire = self._wire(OP_SHOTGET, remote, timeout)
        sock = self._open(timeout)
        try:
            sock.sendall(wire.encode("ascii") + b"\n")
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
                if size <= 0 or size > MAX_SHOT:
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
            raise ProtocolError("SHOTGET: no reply before timeout") from exc
        except OSError as exc:
            raise Unreachable(str(exc)) from exc
        finally:
            sock.close()

    def put(self, remote: str, path, timeout: float | None = None) -> str:
        raise SlopvisorError("uploads are not available in a cloud session")

    def logs(self, count: int = 200, timeout: float | None = None) -> list[str]:
        raise SlopvisorError("logs are not available in a cloud session")
