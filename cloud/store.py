"""SQLite-backed developers, sessions, and revocation for the cloud plane.

Tokens are stored as SHA-256 hashes. The raw developer key is shown once at
creation; the raw MCP token is shown once when a link opens a session.
"""

from __future__ import annotations

import hashlib
import os
import re
import secrets
import sqlite3
import time
from pathlib import Path

PORT_BASE = 20000
PORTS_PER_SESSION = 3
MAX_SESSIONS_PER_DEV = 3
MAX_PORT_BASE = 65535 - PORTS_PER_SESSION
NAME_RE = re.compile(r"[A-Za-z0-9_.-]{1,64}")


class SessionLimitError(RuntimeError):
    """The developer or the server has too many live sessions."""


def _hash(token: str) -> str:
    return hashlib.sha256(token.encode("utf-8")).hexdigest()


def _connect(path: Path) -> sqlite3.Connection:
    conn = sqlite3.connect(path, timeout=10)
    conn.row_factory = sqlite3.Row
    conn.execute("PRAGMA foreign_keys = ON")
    return conn


def _row(row: sqlite3.Row | None) -> dict | None:
    return dict(row) if row is not None else None


class Store:
    def __init__(self, path: str | Path):
        self.path = Path(path)

    def init(self) -> None:
        if self.path.is_symlink():
            raise ValueError(f"refusing a symlinked cloud database: {self.path}")
        self.path.parent.mkdir(parents=True, exist_ok=True, mode=0o700)
        with _connect(self.path) as conn:
            conn.executescript(
                """
                CREATE TABLE IF NOT EXISTS devs (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    name TEXT NOT NULL UNIQUE,
                    key_hash TEXT NOT NULL UNIQUE,
                    profile TEXT NOT NULL DEFAULT 'shared',
                    created_at INTEGER NOT NULL,
                    revoked_at INTEGER
                );
                CREATE TABLE IF NOT EXISTS sessions (
                    id TEXT PRIMARY KEY,
                    dev_id INTEGER NOT NULL REFERENCES devs(id),
                    console_host TEXT NOT NULL,
                    console_id TEXT,
                    token_hash TEXT NOT NULL UNIQUE,
                    port_base INTEGER NOT NULL,
                    created_at INTEGER NOT NULL,
                    expires_at INTEGER NOT NULL,
                    revoked_at INTEGER,
                    last_seen INTEGER,
                    action_seq INTEGER NOT NULL DEFAULT 0
                );
                CREATE INDEX IF NOT EXISTS sessions_token ON sessions(token_hash);
                CREATE INDEX IF NOT EXISTS sessions_dev ON sessions(dev_id);
                """
            )
            # Existing databases predate the action counter. Add it without
            # rebuilding the table or dropping live sessions.
            columns = {row["name"] for row in
                       conn.execute("PRAGMA table_info(sessions)").fetchall()}
            if "action_seq" not in columns:
                conn.execute("ALTER TABLE sessions ADD COLUMN action_seq INTEGER NOT NULL DEFAULT 0")
        os.chmod(self.path, 0o600)

    # -- developers ---------------------------------------------------------
    def create_dev(self, name: str, profile: str = "shared") -> tuple[int, str]:
        if profile not in ("full", "shared", "cloud"):
            raise ValueError("profile must be full, shared, or cloud")
        if not NAME_RE.fullmatch(name):
            raise ValueError("name must be 1-64 characters: A-Z, a-z, 0-9, _, ., -")
        key = "sk_dev_" + secrets.token_urlsafe(32)
        now = int(time.time())
        with _connect(self.path) as conn:
            cur = conn.execute(
                "INSERT INTO devs (name, key_hash, profile, created_at) VALUES (?, ?, ?, ?)",
                (name, _hash(key), profile, now),
            )
            return int(cur.lastrowid), key

    def authenticate_dev(self, key: str) -> dict | None:
        if not key:
            return None
        with _connect(self.path) as conn:
            row = conn.execute(
                "SELECT * FROM devs WHERE key_hash = ? AND revoked_at IS NULL",
                (_hash(key),),
            ).fetchone()
        return _row(row)

    def list_devs(self) -> list[dict]:
        with _connect(self.path) as conn:
            rows = conn.execute(
                "SELECT id, name, profile, created_at, revoked_at FROM devs ORDER BY id"
            ).fetchall()
        return [dict(row) for row in rows]

    def revoke_dev(self, name: str) -> bool:
        now = int(time.time())
        with _connect(self.path) as conn:
            row = conn.execute("SELECT id FROM devs WHERE name = ?", (name,)).fetchone()
            if row is None:
                return False
            conn.execute("UPDATE devs SET revoked_at = ? WHERE id = ?", (now, row["id"]))
            conn.execute(
                "UPDATE sessions SET revoked_at = ? WHERE dev_id = ? AND revoked_at IS NULL",
                (now, row["id"]),
            )
        return True

    # -- sessions -----------------------------------------------------------
    def _allocate_ports(self, conn: sqlite3.Connection, now: int) -> int:
        used = {
            int(row["port_base"])
            for row in conn.execute(
                "SELECT port_base FROM sessions WHERE revoked_at IS NULL AND expires_at > ?",
                (now,),
            )
        }
        base = PORT_BASE
        while base in used:
            base += PORTS_PER_SESSION
        if base > MAX_PORT_BASE:
            raise SessionLimitError("no tunnel ports available")
        return base

    def create_session(self, dev_key: str, console_host: str,
                       console_id: str = "", ttl: int = 3600) -> dict | None:
        dev = self.authenticate_dev(dev_key)
        if dev is None:
            return None
        console_host = str(console_host or "").strip()
        if not console_host or len(console_host) > 255:
            raise ValueError("console_host must be 1-255 characters")
        console_id = str(console_id or "")[:255]
        if any(ord(char) < 0x20 or ord(char) == 0x7F
               for char in console_host + console_id):
            raise ValueError("console_host and console_id cannot contain control characters")
        ttl = max(60, min(86400, int(ttl)))
        now = int(time.time())
        session_id = "s_" + secrets.token_hex(16)
        token = "sk_mcp_" + secrets.token_urlsafe(32)
        with _connect(self.path) as conn:
            # Serialize port allocation. Two concurrent requests for the same
            # developer would otherwise read the same used-port set and both
            # insert the same base, producing a second SSH tunnel that fails
            # only after the session was handed out.
            conn.execute("BEGIN IMMEDIATE")
            active = conn.execute(
                """SELECT COUNT(*) FROM sessions
                   WHERE dev_id = ? AND revoked_at IS NULL AND expires_at > ?""",
                (dev["id"], now),
            ).fetchone()[0]
            if int(active) >= MAX_SESSIONS_PER_DEV:
                raise SessionLimitError("too many live sessions for this developer")
            base = self._allocate_ports(conn, now)
            conn.execute(
                """INSERT INTO sessions
                   (id, dev_id, console_host, console_id, token_hash, port_base,
                    created_at, expires_at, last_seen)
                   VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)""",
                (session_id, dev["id"], console_host, console_id, _hash(token),
                 base, now, now + ttl, now),
            )
        return {
            "session_id": session_id,
            "mcp_token": token,
            "profile": dev["profile"],
            "console_host": console_host,
            "console_id": console_id,
            "port_base": base,
            "expires_at": now + ttl,
        }

    def session_by_token(self, token: str) -> dict | None:
        if not token:
            return None
        now = int(time.time())
        with _connect(self.path) as conn:
            row = conn.execute(
                """SELECT s.*, d.name AS dev_name, d.profile AS profile
                   FROM sessions s JOIN devs d ON d.id = s.dev_id
                   WHERE s.token_hash = ? AND s.revoked_at IS NULL
                     AND s.expires_at > ? AND d.revoked_at IS NULL""",
                (_hash(token), now),
            ).fetchone()
        return _row(row)

    def next_action_seq(self, session_id: str) -> int | None:
        """Reserve the next signed-action sequence for a live session.

        The counter is persisted in SQLite so a control-plane restart does not
        rewind a session into an action the console has already consumed.
        """
        now = int(time.time())
        with _connect(self.path) as conn:
            conn.execute("BEGIN IMMEDIATE")
            row = conn.execute(
                """SELECT action_seq FROM sessions
                   WHERE id = ? AND revoked_at IS NULL AND expires_at > ?""",
                (session_id, now),
            ).fetchone()
            if row is None:
                return None
            sequence = int(row["action_seq"]) + 1
            conn.execute("UPDATE sessions SET action_seq = ? WHERE id = ?",
                         (sequence, session_id))
        return sequence

    def heartbeat(self, dev_key: str, session_id: str) -> dict | None:
        dev = self.authenticate_dev(dev_key)
        if dev is None:
            return None
        now = int(time.time())
        with _connect(self.path) as conn:
            cur = conn.execute(
                """UPDATE sessions SET last_seen = ?
                   WHERE id = ? AND dev_id = ? AND revoked_at IS NULL AND expires_at > ?""",
                (now, session_id, dev["id"], now),
            )
            if cur.rowcount != 1:
                return None
            row = conn.execute(
                """SELECT s.*, d.name AS dev_name, d.profile AS profile
                   FROM sessions s JOIN devs d ON d.id = s.dev_id
                   WHERE s.id = ?""",
                (session_id,),
            ).fetchone()
        return _row(row)

    def revoke_session(self, session_id: str) -> bool:
        with _connect(self.path) as conn:
            cur = conn.execute(
                "UPDATE sessions SET revoked_at = ? WHERE id = ? AND revoked_at IS NULL",
                (int(time.time()), session_id),
            )
            return cur.rowcount == 1

    def live_session_ids(self) -> list[str]:
        now = int(time.time())
        with _connect(self.path) as conn:
            rows = conn.execute(
                """SELECT s.id FROM sessions s JOIN devs d ON d.id = s.dev_id
                   WHERE s.revoked_at IS NULL AND s.expires_at > ?
                     AND d.revoked_at IS NULL""",
                (now,),
            ).fetchall()
        return [str(row["id"]) for row in rows]

    def list_sessions(self) -> list[dict]:
        with _connect(self.path) as conn:
            rows = conn.execute(
                """SELECT s.id, s.dev_id, d.name AS dev_name, s.console_host,
                          s.console_id, s.port_base, s.created_at, s.expires_at,
                          s.revoked_at, s.last_seen
                   FROM sessions s JOIN devs d ON d.id = s.dev_id
                   ORDER BY s.created_at DESC"""
            ).fetchall()
        return [dict(row) for row in rows]
