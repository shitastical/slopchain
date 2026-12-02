"""Remote control for an exploited PS4: service client, workflows, and MCP server."""

from pathlib import Path as _Path


def _build() -> str:
    try:
        value = (_Path(__file__).resolve().parent.parent / "payload" / "BUILD").read_text().strip()
    except OSError:
        return "b00000"
    return f"b{int(value):05d}" if value.isdigit() else "b00000"


__version__ = _build()
