"""Short-lived Ed25519 grants for the shared payload gate.

The private key lives only on the control plane. The shared ELF carries the
public key and refuses console commands when the installed grant is missing,
expired, or not signed by this key.
"""

from __future__ import annotations

import os
import re
import stat
import time
from pathlib import Path

from cryptography.hazmat.primitives import serialization
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey

def _configured_ttl() -> int:
    try:
        value = int(os.environ.get("SLOPVISOR_GRANT_TTL", "60"))
    except ValueError:
        return 60
    return max(30, min(3600, value))


GRANT_TTL = _configured_ttl()
_KEY_CACHE: Ed25519PrivateKey | None = None
_KEY_PATH: Path | None = None
_SESSION_RE = re.compile(r"^[A-Za-z0-9_-]{1,64}$")


def key_path(path: str | Path | None = None) -> Path:
    return Path(path or os.environ.get("SLOPVISOR_GRANT_KEY", "cloud/grant.key"))


def _read_private(path: Path) -> Ed25519PrivateKey:
    if path.is_symlink():
        raise PermissionError(f"{path} must not be a symlink")
    mode = stat.S_IMODE(path.stat().st_mode)
    if mode & 0o077:
        raise PermissionError(f"{path} must not be readable by group or others")
    raw = path.read_text(encoding="ascii").strip()
    try:
        seed = bytes.fromhex(raw)
    except ValueError as exc:
        raise ValueError(f"{path} is not a hex key") from exc
    if len(seed) != 32:
        raise ValueError(f"{path} must contain a 32-byte Ed25519 seed")
    return Ed25519PrivateKey.from_private_bytes(seed)


def _write_private(path: Path, key: Ed25519PrivateKey) -> None:
    path.parent.mkdir(parents=True, exist_ok=True, mode=0o700)
    seed = key.private_bytes(
        serialization.Encoding.Raw,
        serialization.PrivateFormat.Raw,
        serialization.NoEncryption(),
    )
    fd = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600)
    try:
        os.write(fd, seed.hex().encode("ascii") + b"\n")
        os.fsync(fd)
    finally:
        os.close(fd)
    path.chmod(0o600)


def public_key_hex(key: Ed25519PrivateKey | None = None) -> str:
    key = key or load_key()
    return key.public_key().public_bytes(
        serialization.Encoding.Raw,
        serialization.PublicFormat.Raw,
    ).hex()


def ensure_key(path: str | Path | None = None) -> tuple[Path, str]:
    """Create the signing key if absent. Returns its path and public key hex."""
    global _KEY_CACHE, _KEY_PATH
    target = key_path(path)
    if target.exists():
        key = _read_private(target)
    else:
        key = Ed25519PrivateKey.generate()
        _write_private(target, key)
    _KEY_CACHE = key
    _KEY_PATH = target
    return target, public_key_hex(key)


def load_key(path: str | Path | None = None) -> Ed25519PrivateKey:
    global _KEY_CACHE, _KEY_PATH
    target = key_path(path)
    if _KEY_CACHE is None or _KEY_PATH != target:
        if not target.exists():
            raise FileNotFoundError(
                f"grant key missing at {target}; run python3 -m cloud.admin init")
        _KEY_CACHE = _read_private(target)
        _KEY_PATH = target
    return _KEY_CACHE


def sign_grant(session_id: str, ttl: int | None = None,
               now: int | None = None) -> dict:
    if not _SESSION_RE.fullmatch(session_id):
        raise ValueError("invalid session id for grant")
    ttl = GRANT_TTL if ttl is None else int(ttl)
    if ttl < 30 or ttl > 3600:
        raise ValueError("grant ttl must be 30-3600 seconds")
    expires = int(now if now is not None else time.time()) + ttl
    message = f"slopvisor-grant-v1\n{expires}\n{session_id}\n".encode("ascii")
    signature = load_key().sign(message).hex()
    text = (
        "SLOPVISOR-GRANT-V1\n"
        f"expires={expires}\n"
        f"session={session_id}\n"
        f"sig={signature}\n"
    )
    return {"grant": text, "expires_at": expires}
