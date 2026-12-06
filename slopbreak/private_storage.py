"""Local private JSON persistence; no network or console dependencies."""

import json
import os
import tempfile
from pathlib import Path


def write_private_json(path, payload):
    """Replace a local JSON file atomically, with mode 0600 from creation.

    The destination directory must be trusted. Existing symlinks are replaced,
    not followed. A failed write or replace leaves the previous file intact.
    """
    path = Path(path)
    fd, name = tempfile.mkstemp(prefix=f".{path.name}.", dir=path.parent)
    try:
        with os.fdopen(fd, "w", encoding="utf-8") as stream:
            os.fchmod(stream.fileno(), 0o600)
            json.dump(payload, stream, indent=2)
            stream.write("\n")
            stream.flush()
            os.fsync(stream.fileno())
        os.replace(name, path)
    finally:
        try:
            os.unlink(name)
        except FileNotFoundError:
            pass
