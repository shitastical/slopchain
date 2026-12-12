"""Cloud control plane for shared ps4-slopvisor sessions.

The developer's machine runs only ``cloud/link.py`` and the shared payload. The
tool descriptions, sequence engine, install logic, and console orchestration
stay here. A session gets a short-lived MCP token and one loopback service port
that the link forwards to the developer's console.

Run locally behind a TLS reverse proxy:

    SLOPVISOR_CLOUD_ADMIN=... python3 -m cloud.server --db cloud/slopvisor.db
"""

from __future__ import annotations

import json
import os
import secrets
import socket
import sys
import threading
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import urlsplit

from ps4_slopvisor.console import Config, Console
from ps4_slopvisor.mcp import handle_message

from . import grant as grant_mod
from .sealed import SealedServiceClient
from .store import SessionLimitError, Store

MAX_BODY = 1 << 20
MAX_RESPONSE = 8 << 20
MAX_BATCH = 32
MAX_CONNECTIONS = 128
READ_CHUNK = 64 << 10
CONSOLES: dict[str, Console] = {}
CONSOLES_LOCK = threading.Lock()
SESSION_LOCKS: dict[str, threading.Lock] = {}
SESSION_LOCKS_GUARD = threading.Lock()
_CACHE_CLEAN_AT = 0.0
_CACHE_CLEAN_LOCK = threading.Lock()


def _session_lock(session_id: str) -> threading.Lock:
    with SESSION_LOCKS_GUARD:
        lock = SESSION_LOCKS.get(session_id)
        if lock is None:
            lock = threading.Lock()
            SESSION_LOCKS[session_id] = lock
        return lock


def _cleanup_caches(store: Store) -> None:
    """Drop console objects and locks for sessions that are no longer live."""
    live = set(store.live_session_ids())
    with CONSOLES_LOCK:
        stale = [session_id for session_id in CONSOLES if session_id not in live]
        for session_id in stale:
            CONSOLES.pop(session_id, None)
    with SESSION_LOCKS_GUARD:
        stale = [session_id for session_id in SESSION_LOCKS if session_id not in live]
        for session_id in stale:
            SESSION_LOCKS.pop(session_id, None)


def _maybe_cleanup(store: Store) -> None:
    """Periodically evict expired sessions without adding a query per call."""
    global _CACHE_CLEAN_AT
    now = time.monotonic()
    if now - _CACHE_CLEAN_AT < 60:
        return
    with _CACHE_CLEAN_LOCK:
        if now - _CACHE_CLEAN_AT < 60:
            return
        _cleanup_caches(store)
        _CACHE_CLEAN_AT = now


def _json_bytes(value: object) -> bytes:
    return json.dumps(value, separators=(",", ":"), sort_keys=True).encode("utf-8")


def _json_constant(value: str) -> object:
    raise ValueError(f"non-finite JSON number: {value}")


def _bearer(header: str | None) -> str:
    if not header:
        return ""
    prefix = "Bearer "
    return header[len(prefix):].strip() if header.startswith(prefix) else ""


def _session_grant(session: dict) -> dict:
    now = int(time.time())
    remaining = int(session["expires_at"]) - now
    if remaining < 30:
        raise ValueError("session is too close to expiry for a grant")
    ttl = min(grant_mod.GRANT_TTL, remaining)
    session_id = str(session.get("session_id") or session.get("id") or "")
    return grant_mod.sign_grant(session_id, ttl=ttl, now=now)


def _console_for(store: Store, token: str) -> tuple[Console | None, dict | None]:
    session = store.session_by_token(token)
    if session is None:
        return None, None
    with CONSOLES_LOCK:
        console = CONSOLES.get(session["id"])
        if console is None:
            base = int(session["port_base"])
            config = Config(
                host="127.0.0.1",
                port=base,
                ftp_port=0,
                klog_port=0,
                strict_host=True,
            )
            if session["profile"] == "cloud":
                signing_key = grant_mod.load_key()
                sealed = SealedServiceClient(
                    "127.0.0.1", base, str(session["session_id"]),
                    signing_key.sign,
                    lambda sid=str(session["session_id"]): store.next_action_seq(sid),
                )
                console = Console(config, client=sealed, profile_override="cloud",
                                  cloud_session=True)
            else:
                console = Console(config, profile_override=session["profile"],
                                  cloud_session=True)
            CONSOLES[session["id"]] = console
    return console, session


class CloudHTTPServer(ThreadingHTTPServer):
    """Threaded server with a hard cap so one client cannot exhaust threads."""

    daemon_threads = True
    allow_reuse_address = True
    request_queue_size = 64

    def __init__(self, *args: object, **kwargs: object) -> None:
        self._slots = threading.BoundedSemaphore(MAX_CONNECTIONS)
        super().__init__(*args, **kwargs)

    def process_request(self, request: socket.socket,
                        client_address: tuple[str, int]) -> None:
        if not self._slots.acquire(blocking=False):
            try:
                request.close()
            except OSError:
                pass
            return
        try:
            super().process_request(request, client_address)
        except BaseException:
            self._slots.release()
            raise

    def process_request_thread(self, request: socket.socket,
                               client_address: tuple[str, int]) -> None:
        try:
            super().process_request_thread(request, client_address)
        finally:
            self._slots.release()


class CloudHandler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"
    server_version = "slopvisor-cloud"
    timeout = 15

    @property
    def store(self) -> Store:
        return self.server.store  # type: ignore[attr-defined]

    def log_message(self, fmt: str, *args: object) -> None:
        # Request paths are attacker-controlled. Keep control characters out of
        # the operator's terminal and bound the line length in the log.
        message = (fmt % args)[:1000]
        message = "".join(ch if ch.isprintable() else "?" for ch in message)
        sys.stderr.write("%s - %s\n" % (self.address_string(), message))

    def _send(self, status: int, body: dict | list | None = None,
              headers: dict[str, str] | None = None) -> None:
        payload = b"" if body is None else _json_bytes(body)
        if len(payload) > MAX_RESPONSE:
            status = 413
            payload = _json_bytes({"error": "response exceeds the cloud size limit"})
        if status >= 400:
            self.close_connection = True
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(payload)))
        self.send_header("Cache-Control", "no-store")
        self.send_header("X-Content-Type-Options", "nosniff")
        self.send_header("X-Frame-Options", "DENY")
        self.send_header("Referrer-Policy", "no-referrer")
        self.send_header("Content-Security-Policy", "default-src 'none'")
        if status >= 400:
            self.send_header("Connection", "close")
        for key, value in (headers or {}).items():
            self.send_header(key, value)
        self.end_headers()
        if payload:
            self.wfile.write(payload)

    def _read_json(self) -> dict | list | None:
        # Reject ambiguous framing instead of letting a proxy and this server
        # disagree about where the body starts.
        if self.headers.get("Transfer-Encoding"):
            return None
        raw_lengths = self.headers.get_all("Content-Length") or []
        if len(raw_lengths) != 1:
            return None
        raw_length = raw_lengths[0].strip()
        if not raw_length.isdigit():
            return None
        length = int(raw_length)
        if length <= 0 or length > MAX_BODY:
            return None

        # Read with an absolute deadline, not a per-recv timeout. A client
        # that trickles one byte at a time cannot hold the session lock open.
        raw = bytearray()
        remaining = length
        deadline = time.monotonic() + self.timeout
        try:
            while remaining:
                left = deadline - time.monotonic()
                if left <= 0:
                    return None
                self.connection.settimeout(left)
                chunk = self.rfile.read(min(remaining, READ_CHUNK))
                if not chunk:
                    return None
                raw.extend(chunk)
                remaining -= len(chunk)
        except (OSError, TimeoutError):
            return None
        try:
            return json.loads(raw, parse_constant=_json_constant)
        except (UnicodeDecodeError, json.JSONDecodeError, ValueError):
            return None

    def _admin_ok(self) -> bool:
        expected = os.environ.get("SLOPVISOR_CLOUD_ADMIN", "")
        return bool(expected) and secrets.compare_digest(
            self.headers.get("X-Admin-Secret", ""), expected)

    def do_GET(self) -> None:  # noqa: N802
        path = urlsplit(self.path).path
        if path == "/health":
            self._send(200, {"ok": True, "time": int(time.time())})
        elif path == "/mcp":
            self._send(405, {"error": "use POST"}, {"Allow": "POST"})
        else:
            self._send(404, {"error": "not found"})

    def do_POST(self) -> None:  # noqa: N802
        path = urlsplit(self.path).path
        if path == "/v1/session":
            self._create_session()
        elif path == "/v1/heartbeat":
            self._heartbeat()
        elif path == "/v1/revoke":
            self._revoke()
        elif path == "/mcp":
            self._mcp()
        else:
            self._send(404, {"error": "not found"})

    def _create_session(self) -> None:
        _maybe_cleanup(self.store)
        key = _bearer(self.headers.get("Authorization"))
        dev = self.store.authenticate_dev(key)
        if dev is None:
            self._send(401, {"error": "invalid or revoked developer key"})
            return
        body = self._read_json()
        if not isinstance(body, dict):
            self._send(400, {"error": "JSON object required"})
            return
        console_host = str(body.get("console_host") or "").strip()
        if not console_host or len(console_host) > 255:
            self._send(400, {"error": "console_host is required"})
            return
        ttl = body.get("ttl", 3600)
        try:
            ttl = max(60, min(86400, int(ttl)))
        except (TypeError, ValueError):
            self._send(400, {"error": "ttl must be an integer"})
            return
        try:
            session = self.store.create_session(
                key, console_host, str(body.get("console_id") or ""), ttl)
        except SessionLimitError as exc:
            self._send(429, {"error": str(exc)}, {"Retry-After": "30"})
            return
        except ValueError as exc:
            self._send(400, {"error": str(exc)})
            return
        if session is None:
            self._send(401, {"error": "invalid or revoked developer key"})
            return
        try:
            signed = _session_grant(session)
        except (OSError, ValueError):
            self.store.revoke_session(session["session_id"])
            self._send(503, {"error": "grant signing is unavailable"})
            return
        base = int(session["port_base"])
        self._send(200, {
            "session_id": session["session_id"],
            "mcp_token": session["mcp_token"],
            "profile": session["profile"],
            "expires_at": session["expires_at"],
            "grant": signed["grant"],
            "grant_expires_at": signed["expires_at"],
            # Only the service is forwarded. FTP and klog stay on the
            # console's LAN and are never reachable from the VPS.
            "ports": {
                "service": base,
            },
        })

    def _heartbeat(self) -> None:
        key = _bearer(self.headers.get("Authorization"))
        # Authenticate before reading the body. A caller with a bad key must not
        # get a parser, allocation, or timing path through the request handler.
        if self.store.authenticate_dev(key) is None:
            self._send(401, {"error": "invalid or revoked developer key"})
            return
        body = self._read_json()
        if not isinstance(body, dict):
            self._send(400, {"error": "JSON object required"})
            return
        session_id = str(body.get("session_id") or "")
        session = self.store.heartbeat(key, session_id)
        if session is None:
            self._send(401, {"error": "session expired or revoked"})
            return
        try:
            signed = _session_grant(session)
        except (OSError, ValueError):
            self._send(503, {"error": "grant signing is unavailable"})
            return
        self._send(200, {"ok": True, "grant": signed["grant"],
                        "grant_expires_at": signed["expires_at"]})

    def _revoke(self) -> None:
        if not self._admin_ok():
            self._send(403, {"error": "admin secret required"})
            return
        body = self._read_json()
        if not isinstance(body, dict):
            self._send(400, {"error": "JSON object required"})
            return
        if body.get("session_id"):
            ok = self.store.revoke_session(str(body["session_id"]))
        elif body.get("dev"):
            ok = self.store.revoke_dev(str(body["dev"]))
        else:
            self._send(400, {"error": "session_id or dev is required"})
            return
        if ok:
            _cleanup_caches(self.store)
        self._send(200 if ok else 404, {"ok": ok})

    def _mcp(self) -> None:
        _maybe_cleanup(self.store)
        token = _bearer(self.headers.get("Authorization"))
        console, session = _console_for(self.store, token)
        if console is None or session is None:
            self._send(401, {"error": "invalid, expired, or revoked MCP token"})
            return
        lock = _session_lock(str(session["id"]))
        if not lock.acquire(blocking=False):
            self._send(429, {"error": "session busy; wait for the current call"},
                       {"Retry-After": "2"})
            return
        try:
            try:
                # A revoke can land while this request waits for the lock.
                # Revalidate immediately before reading the body or running a
                # command so the next call after revocation really is refused.
                fresh = self.store.session_by_token(token)
                if fresh is None:
                    self._send(401, {"error": "invalid, expired, or revoked MCP token"})
                    return
                message = self._read_json()
                if message is None:
                    self._send(400, {"error": "invalid JSON"})
                    return
                if isinstance(message, list):
                    if len(message) > MAX_BATCH:
                        self._send(413, {"error": f"batch limit is {MAX_BATCH}"})
                        return
                    response = [item for item in
                                (handle_message(entry, console=console) for entry in message)
                                if item is not None]
                else:
                    response = handle_message(message, console=console)
                if response is None:
                    self._send(202)
                    return
                self._send(200, response, {
                    "Mcp-Session-Id": str(session["id"]),
                    "X-Slopvisor-Profile": str(session["profile"]),
                })
            except Exception:
                # Do not return a traceback or owner-side exception text to a
                # developer. The request is logged by the HTTP server only.
                self._send(500, {"error": "internal error"})
        finally:
            lock.release()


def serve(db: str | Path, host: str = "127.0.0.1", port: int = 8787) -> None:
    if host not in ("127.0.0.1", "::1", "localhost") and \
            os.environ.get("SLOPVISOR_CLOUD_INSECURE") != "1":
        raise SystemExit("refusing a non-loopback bind without TLS; run behind a "
                         "reverse proxy or set SLOPVISOR_CLOUD_INSECURE=1")
    os.environ["SLOPVISOR_REMOTE_CONSOLE"] = "1"
    key_file, public_key = grant_mod.ensure_key()
    store = Store(db)
    store.init()
    httpd = CloudHTTPServer((host, port), CloudHandler)
    httpd.store = store  # type: ignore[attr-defined]
    print(f"grant key: {key_file}", file=sys.stderr)
    print(f"grant public key: {public_key}", file=sys.stderr)
    print(f"slopvisor cloud listening on {host}:{port} db={db}", file=sys.stderr)
    httpd.serve_forever()


def main(argv: list[str] | None = None) -> int:
    import argparse

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--db", default=os.environ.get("SLOPVISOR_CLOUD_DB",
                                                       "cloud/slopvisor.db"))
    parser.add_argument("--host", default="127.0.0.1")
    parser.add_argument("--port", type=int, default=8787)
    args = parser.parse_args(argv)
    try:
        serve(args.db, args.host, args.port)
    except KeyboardInterrupt:
        return 130
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
