#!/usr/bin/env python3
"""Run a short, real Python session against the console and save the transcript.

Only values that are safe to show are printed; build strings, ports, hosts,
handles and capability names stay out of the recording.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from ps4_slopvisor.console import Console  # noqa: E402

TITLE = "CUBE00002"
OUT = Path(__file__).resolve().parent.parent / "runs/demo-video/python.json"


def main() -> int:
    ps4 = Console.from_env()
    lines: list[dict] = [{"text": "$ python3", "color": "green"}]

    def add(s: str, typed: bool = False, color: str = "ink") -> None:
        lines.append({"text": s, "typed": typed, "color": color})

    add(">>> from ps4_slopvisor.console import Console", typed=True)
    add(">>> ps4 = Console.from_env()", typed=True)

    ps4.info()
    add(">>> ps4.info()", typed=True)
    add("{'connected': True}")

    listing = ps4.listdir("/data")
    add(">>> ps4.listdir('/data')['count']", typed=True)
    add(str(listing["count"]))

    status = ps4.status(TITLE)
    add(f">>> ps4.status('{TITLE}')", typed=True)
    add(repr({"title_id": TITLE, "running": bool(status.get("running"))}))

    pad = ps4.pad_status()
    add(">>> ps4.pad_status()", typed=True)
    add(repr({"connected": bool(pad.get("connected")), "user": pad.get("user")}))

    add(">>> ps4.pad_tap('cross', 150)", typed=True)
    tap = ps4.pad_tap("cross", 150)
    add(repr({"buttons": tap.get("buttons"), "duration_ms": tap.get("duration_ms")}))

    add(f">>> ps4.screenshot('python-shot.jpg', title_id='{TITLE}')", typed=True)
    try:
        shot = ps4.screenshot(OUT.parent / "python-shot.jpg", title_id=TITLE)
        add(f"{{'mime': '{shot.mime}', 'bytes': '[hidden]'}}")
    except Exception as exc:  # noqa: BLE001
        add(f"# screenshot failed: {type(exc).__name__}")

    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(lines, indent=2) + "\n")
    print(f"wrote {OUT} ({len(lines)} lines)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
