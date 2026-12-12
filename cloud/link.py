#!/usr/bin/env python3
"""Thin developer-side link for a cloud ps4-slopvisor session.

This file is the only host code a shared developer needs. It contains no tool
descriptions, no console protocol, and no offsets. It asks the control plane
for a session, forwards one loopback service port to the console over SSH, and exits
when the session is revoked.

    python3 cloud/link.py --server https://vps.example \
        --key sk_dev_... --console 192.168.0.2
"""

from __future__ import annotations

import argparse
import json
import os
import re
import signal
import socket
import stat
import subprocess
import sys
import tempfile
import threading
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

SESSION_PATH = Path.home() / ".config" / "slopvisor" / "session.json"
MAX_RESPONSE = 1 << 20


def _require_https(url: str) -> None:
    parsed = urllib.parse.urlsplit(url)
    host = (parsed.hostname or "").lower()
    if parsed.scheme != "https" and host not in ("127.0.0.1", "::1", "localhost"):
        raise RuntimeError("the control plane URL must use HTTPS")


class _NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        # Never forward a bearer token to a URL chosen by a redirect response.
        return None


_OPENER = urllib.request.build_opener(_NoRedirect)


def post_json(url: str, token: str, payload: dict, timeout: float = 20) -> dict:
    _require_https(url)
    request = urllib.request.Request(
        url,
        data=json.dumps(payload).encode("utf-8"),
        headers={"Authorization": f"Bearer {token}", "Content-Type": "application/json"},
        method="POST",
    )
    try:
        with _OPENER.open(request, timeout=timeout) as response:
            raw = response.read(MAX_RESPONSE + 1)
            if len(raw) > MAX_RESPONSE:
                raise RuntimeError("control plane response is too large")
            data = json.loads(raw.decode("utf-8"))
            if not isinstance(data, dict):
                raise RuntimeError("control plane returned a non-object response")
            return data
    except urllib.error.HTTPError as exc:
        detail = exc.read().decode("utf-8", "replace")[:500]
        raise RuntimeError(f"{exc.code}: {detail}") from exc
    except urllib.error.URLError as exc:
        raise RuntimeError(f"cannot reach control plane: {exc.reason}") from exc


def save_session(data: dict) -> None:
    """Write the session token atomically without following a planted symlink."""
    SESSION_PATH.parent.mkdir(parents=True, exist_ok=True, mode=0o700)
    temporary = None
    try:
        with tempfile.NamedTemporaryFile(
                mode="w", encoding="utf-8", dir=SESSION_PATH.parent,
                prefix=".session.", delete=False) as handle:
            temporary = Path(handle.name)
            os.chmod(handle.fileno(), stat.S_IRUSR | stat.S_IWUSR)
            handle.write(json.dumps(data, indent=2, sort_keys=True) + "\n")
            handle.flush()
            os.fsync(handle.fileno())
        os.replace(temporary, SESSION_PATH)
        temporary = None
    finally:
        if temporary is not None:
            temporary.unlink(missing_ok=True)


def grant_command(text: str) -> bytes:
    """Turn the control plane's multiline grant into one service command."""
    fields: dict[str, str] = {}
    for line in str(text).strip().splitlines():
        if "=" in line:
            key, value = line.split("=", 1)
            fields[key.strip()] = value.strip()
    expires = fields.get("expires", "")
    session = fields.get("session", "")
    signature = fields.get("sig", "")
    if (not re.fullmatch(r"[0-9]{1,15}", expires) or
            not re.fullmatch(r"[A-Za-z0-9_-]{1,64}", session) or
            not re.fullmatch(r"[0-9a-fA-F]{128}", signature)):
        raise ValueError("control plane returned a malformed grant")
    return f"GRANT {expires} {session} {signature}\n".encode("ascii")


def send_grant(host: str, port: int, text: str, timeout: float = 15.0) -> None:
    """Send a signed grant over the SSH-tunnelled service port."""
    if host != "127.0.0.1":
        raise ValueError("grant target must be loopback")
    if port < 1 or port > 65535:
        raise ValueError("invalid grant port")
    command = grant_command(text)
    deadline = time.time() + timeout
    while True:
        try:
            with socket.create_connection((host, port), timeout=5) as sock:
                sock.sendall(command)
                reply = sock.recv(256)
            if reply.startswith(b"OK"):
                return
            if reply.startswith(b"ERR CLOUD_GRANT_REPLAY"):
                # A retry after a lost reply is harmless: the payload already
                # holds this exact signed grant. No new authority is created.
                return
            raise RuntimeError("console rejected the grant")
        except OSError as exc:
            if time.time() >= deadline:
                raise RuntimeError(f"grant tunnel did not open: {exc}") from exc
            time.sleep(0.25)


def _valid_port(value: object, minimum: int = 1) -> int:
    try:
        port = int(value)
    except (TypeError, ValueError) as exc:
        raise ValueError("port must be an integer") from exc
    if port < minimum or port > 65535:
        raise ValueError(f"port must be between {minimum} and 65535")
    return port


def _stop_process(process: subprocess.Popen) -> None:
    if process.poll() is not None:
        return
    process.terminate()
    try:
        process.wait(timeout=5)
    except subprocess.TimeoutExpired:
        process.kill()
        process.wait(timeout=5)


def _free_local_port() -> int:
    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as sock:
        sock.bind(("127.0.0.1", 0))
        return int(sock.getsockname()[1])


def ssh_command(args: argparse.Namespace, ports: dict,
                local_service: int | None = None) -> list[str]:
    _require_https(args.server)
    base = args.server.rstrip("/")
    host = args.ssh_host or base.split("://", 1)[-1].split("/", 1)[0].split(":", 1)[0]
    if (not re.fullmatch(r"[A-Za-z0-9.-]{1,253}", host) or
            host.startswith(("-", ".")) or ".." in host):
        raise ValueError("invalid SSH host")
    if (not re.fullmatch(r"[A-Za-z0-9_.-]{1,64}", args.ssh_user) or
            args.ssh_user.startswith(("-", "."))):
        raise ValueError("invalid SSH user")
    if (not re.fullmatch(r"[A-Za-z0-9.-]{1,253}", args.console) or
            args.console.startswith(("-", "."))):
        raise ValueError("invalid console address")
    try:
        service = _valid_port(ports["service"], 1024)
    except (KeyError, TypeError, ValueError) as exc:
        raise ValueError("control plane returned an invalid service port") from exc
    ssh_port = _valid_port(args.ssh_port)
    if local_service is not None:
        local_service = _valid_port(local_service, 1024)
    raw_key = str(args.ssh_key)
    if (not raw_key or raw_key.startswith("-") or len(raw_key) > 4096 or
            any(ord(char) < 0x20 or ord(char) == 0x7F for char in raw_key)):
        raise ValueError("invalid SSH key path")
    key = str(Path(raw_key).expanduser())
    host_key = "accept-new" if args.ssh_accept_new else "yes"
    command = [
        "ssh", "-N", "-T",
        "-o", "ExitOnForwardFailure=yes",
        "-o", "ServerAliveInterval=15",
        "-o", "ServerAliveCountMax=3",
        "-o", f"StrictHostKeyChecking={host_key}",
        "-i", key,
        "-p", str(ssh_port),
        # Only the grant-gated service is forwarded. GoldHEN's FTP and klog
        # ports stay on the console's LAN: a cloud VPS must never be able to
        # read the filesystem or the kernel log through the developer's tunnel.
        "-R", f"127.0.0.1:{service}:{args.console}:9103",
    ]
    if local_service is not None:
        command += ["-L",
                    f"127.0.0.1:{local_service}:127.0.0.1:{service}"]
    command.append(f"{args.ssh_user}@{host}")
    return command


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--server", required=True,
                        help="control plane base URL, for example https://vps.example")
    parser.add_argument("--key", default=os.environ.get("SLOPVISOR_DEV_KEY", ""),
                        help="developer key (or SLOPVISOR_DEV_KEY)")
    parser.add_argument("--console", required=True,
                        help="console address on this machine's LAN")
    parser.add_argument("--console-id", default="")
    parser.add_argument("--ttl", type=int, default=3600)
    parser.add_argument("--ssh-host", default="")
    parser.add_argument("--ssh-user", default="slopvisor")
    parser.add_argument("--ssh-key", default="~/.ssh/id_ed25519")
    parser.add_argument("--ssh-port", type=int, default=22)
    parser.add_argument("--ssh-accept-new", action="store_true",
                        help="trust an unseen SSH host key on first use (less safe)")
    parser.add_argument("--heartbeat", type=float, default=30.0)
    parser.add_argument("--print-only", action="store_true",
                        help="create a session, print the command, do not run ssh")
    args = parser.parse_args(argv)

    if not args.key:
        parser.error("--key or SLOPVISOR_DEV_KEY is required")

    base = args.server.rstrip("/")
    try:
        _require_https(base)
        session = post_json(base + "/v1/session", args.key, {
            "console_host": args.console,
            "console_id": args.console_id,
            "ttl": args.ttl,
        })
    except RuntimeError as exc:
        print(f"session failed: {exc}", file=sys.stderr)
        return 1

    local_service = (_free_local_port()
                     if session.get("profile") in ("shared", "cloud") else None)
    try:
        command = ssh_command(args, session["ports"], local_service)
    except ValueError as exc:
        print(f"refusing tunnel: {exc}", file=sys.stderr)
        return 1
    saved = {
        "server": base,
        "session_id": session["session_id"],
        "mcp_url": base + "/mcp",
        "mcp_token": session["mcp_token"],
        "profile": session["profile"],
        "expires_at": session["expires_at"],
        "console": args.console,
        "ports": session["ports"],
    }
    save_session(saved)
    print(f"MCP endpoint: {saved['mcp_url']}")
    print(f"MCP token:    {saved['mcp_token']}")
    print(f"Profile:      {saved['profile']}")
    print(f"Session file: {SESSION_PATH}")
    print("SSH:          " + " ".join(command))

    if args.print_only:
        return 0

    stop = threading.Event()
    process = subprocess.Popen(command)
    if process.poll() is not None:
        print("ssh exited before the tunnel was established", file=sys.stderr)
        return 1

    # Send the grant through the SSH tunnel's local service forward, not
    # directly over the developer's LAN. The service command verifies the
    # Ed25519 signature before it stores anything.
    if session["profile"] in ("shared", "cloud") and local_service is not None:
        try:
            send_grant("127.0.0.1", local_service, session["grant"])
        except (KeyError, OSError, RuntimeError, ValueError) as exc:
            print(f"grant delivery failed: {exc}", file=sys.stderr)
            _stop_process(process)
            return 1

    def heartbeat() -> None:
        while not stop.wait(max(1.0, args.heartbeat)):
            try:
                data = post_json(base + "/v1/heartbeat", args.key, {
                    "session_id": session["session_id"],
                }, timeout=10)
                if session["profile"] in ("shared", "cloud") and local_service is not None:
                    send_grant("127.0.0.1", local_service, data["grant"])
            except (KeyError, OSError, RuntimeError, ValueError) as exc:
                print(f"heartbeat failed, closing tunnel: {exc}", file=sys.stderr)
                stop.set()
                _stop_process(process)
                return

    thread = threading.Thread(target=heartbeat, daemon=True)
    thread.start()

    def finish(_signum: int, _frame: object) -> None:
        stop.set()
        _stop_process(process)

    signal.signal(signal.SIGINT, finish)
    signal.signal(signal.SIGTERM, finish)
    return process.wait()


if __name__ == "__main__":
    raise SystemExit(main())
