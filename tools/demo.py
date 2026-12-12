#!/usr/bin/env python3
"""Build a ps4-slopvisor demo video.

Two passes:

    python3 tools/demo.py shoot  demo/storyboard.json --out runs/demo-video
    python3 tools/demo.py render --dir runs/demo-video

`shoot` runs every scene against the real console, saves each tool result and a
SHARE screenshot where the storyboard asks for one. `render` turns that capture
file into a narrated 1920x1080 mp4 -- no console contact, so the edit can be
re-rendered without touching the PS4 again.

The older `record`/`compose`/`run` commands are still here for a straight
screen-recording take; `shoot`/`render` is the documentary cut.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import shutil
import signal
import subprocess
import sys
import threading
import time
from pathlib import Path

try:  # only the render pass needs Pillow
    from PIL import Image, ImageDraw, ImageFont
    HAVE_PIL = True
except ImportError:  # pragma: no cover - reported by the render command
    Image = ImageDraw = ImageFont = None  # type: ignore[assignment]
    HAVE_PIL = False

# Running this file directly puts tools/ on sys.path, not the repo root.
ROOT = Path(__file__).resolve().parents[1]
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))

W, H, FPS = 1920, 1080, 30

# -- palette -----------------------------------------------------------------

BG_TOP = (13, 15, 20)
BG_BOT = (6, 7, 10)
PANEL = (18, 20, 27)
PANEL_HEAD = (24, 27, 36)
BORDER = (38, 42, 54)
TEXT = (214, 219, 228)
DIM = (139, 147, 162)
FAINT = (92, 99, 114)
GREEN = (104, 211, 145)
CYAN = (97, 196, 210)
AMBER = (229, 192, 123)
RED = (231, 118, 126)
BLUE = (116, 175, 240)
MAGENTA = (198, 137, 224)

FONT_DIR = Path("/usr/share/fonts/truetype")
MONO_PATH = FONT_DIR / "jetbrains-mono-zorin-os" / "JetBrainsMono-Regular.ttf"
MONO_BOLD_PATH = FONT_DIR / "jetbrains-mono-zorin-os" / "JetBrainsMono-Bold.ttf"
SANS_PATH = FONT_DIR / "inter-zorin-os" / "Inter-Regular.ttf"
SANS_MED_PATH = FONT_DIR / "inter-zorin-os" / "Inter-Medium.ttf"
SANS_SEMI_PATH = FONT_DIR / "inter-zorin-os" / "Inter-SemiBold.ttf"
SANS_BOLD_PATH = FONT_DIR / "inter-zorin-os" / "Inter-Bold.ttf"
SANS_XBOLD_PATH = FONT_DIR / "inter-zorin-os" / "Inter-ExtraBold.ttf"

_fonts: dict[tuple[str, int], object] = {}


def font(kind: str, size: int):
    key = (kind, size)
    if key not in _fonts:
        from PIL import ImageFont
        paths = {
            "mono": MONO_PATH,
            "mono_b": MONO_BOLD_PATH,
            "sans": SANS_PATH,
            "sans_m": SANS_MED_PATH,
            "sans_sb": SANS_SEMI_PATH,
            "sans_b": SANS_BOLD_PATH,
            "sans_xb": SANS_XBOLD_PATH,
        }
        path = paths[kind]
        if not path.exists():  # DejaVu is the universal fallback
            path = Path("/usr/share/fonts/truetype/dejavu/DejaVuSansMono.ttf")
        _fonts[key] = ImageFont.truetype(str(path), size)
    return _fonts[key]


# -- shared helpers ----------------------------------------------------------


def _run(cmd: list[str], **kw) -> subprocess.CompletedProcess:
    return subprocess.run(cmd, capture_output=True, text=True, **kw)


def screen_geometry(display: str) -> tuple[int, int]:
    """Current mode for :N, falling back to 1920x1080."""
    try:
        out = _run(["xrandr", "--current"]).stdout
        for line in out.splitlines():
            if "*" in line:
                m = re.search(r"(\d{3,5})x(\d{3,5})", line)
                if m:
                    return int(m.group(1)), int(m.group(2))
    except FileNotFoundError:
        pass
    return 1920, 1080


def slopvisor_cmd() -> list[str]:
    """Prefer the installed entry point, fall back to the module."""
    exe = shutil.which("slopvisor")
    if exe:
        return [exe]
    return [sys.executable, "-m", "ps4_slopvisor"]


def start_ffmpeg(out: Path, display: str, size: tuple[int, int], fps: int) -> tuple[subprocess.Popen, object]:
    """Start the grabber. stderr goes to a file: a full pipe buffer would
    stall ffmpeg mid-recording and leave a truncated mp4."""
    w, h = size
    cmd = [
        "ffmpeg", "-y", "-loglevel", "warning",
        "-nostdin", "-f", "x11grab", "-framerate", str(fps),
        "-video_size", f"{w}x{h}",
        "-i", f"{display}.0+0,0",
        "-c:v", "libx264", "-preset", "veryfast", "-crf", "20",
        "-pix_fmt", "yuv420p",
        str(out),
    ]
    log = (out.parent / "ffmpeg.log").open("w")
    # Own session: a terminal Ctrl-C hits this script's group, and ffmpeg must
    # not receive that signal directly. Two SIGINTs make ffmpeg exit immediately
    # without writing the mp4 trailer, which leaves an unplayable file.
    return subprocess.Popen(
        cmd, stdout=subprocess.DEVNULL, stderr=log, start_new_session=True
    ), log


def capture_loop(out: Path, interval: float, stop: threading.Event, log) -> None:
    n = 0
    t0 = time.monotonic()
    base = slopvisor_cmd()
    while not stop.is_set():
        path = out / f"shot-{n:04d}.jpg"
        began = time.monotonic()
        try:
            proc = _run(base + ["shot", "-o", str(path)], timeout=120)
        except subprocess.TimeoutExpired:
            log.write(f"{time.monotonic() - t0:.2f}\tTIMEOUT\t-\n")
        else:
            if path.exists():
                log.write(f"{began - t0:.2f}\tOK\t{path.name}\n")
            else:
                detail = (proc.stderr or proc.stdout or "").strip().splitlines()
                log.write(f"{began - t0:.2f}\tFAIL\t{detail[-1] if detail else 'no file'}\n")
        log.flush()
        n += 1
        wait = interval - (time.monotonic() - began)
        if wait > 0:
            stop.wait(wait)


def read_stills(fp: Path) -> list[tuple[float, Path]]:
    stills: list[tuple[float, Path]] = []
    if not fp.exists():
        return stills
    for line in fp.read_text().splitlines():
        parts = line.split("\t")
        if len(parts) < 3 or parts[1] != "OK":
            continue
        img = fp.parent / parts[2]
        if img.exists():
            stills.append((float(parts[0]), img))
    return stills


def compose(directory: Path, output: Path | None = None, width_pct: float = 0.38) -> Path:
    screen = directory / "screen.mp4"
    if not screen.exists():
        raise SystemExit(f"no recording at {screen}")
    stills = read_stills(directory / "stills.tsv")
    if not stills:
        raise SystemExit("no captured screenshots; nothing to composite")

    duration = float(_run([
        "ffprobe", "-v", "error", "-show_entries", "format=duration",
        "-of", "default=nw=1:nk=1", str(screen),
    ]).stdout.strip() or 0)
    if duration <= 0:
        raise SystemExit("could not read recording duration")

    lines = []
    for i, (t, img) in enumerate(stills):
        nxt = stills[i + 1][0] if i + 1 < len(stills) else duration
        hold = max(0.5, nxt - t)
        lines.append(f"file '{img.as_posix()}'")
        lines.append(f"duration {hold:.3f}")
    lines.append(f"file '{stills[-1][1].as_posix()}'")
    (directory / "stills.txt").write_text("\n".join(lines) + "\n")

    sheet = directory / "stills.mp4"
    _run([
        "ffmpeg", "-y", "-loglevel", "error",
        "-f", "concat", "-safe", "0", "-i", str(directory / "stills.txt"),
        "-vf", "fps=30,format=yuv420p", "-t", f"{duration:.3f}",
        "-c:v", "libx264", "-preset", "veryfast", "-crf", "20", str(sheet),
    ], check=False)

    target = output or (directory / "demo.mp4")
    _run([
        "ffmpeg", "-y", "-loglevel", "error",
        "-i", str(screen), "-i", str(sheet),
        "-filter_complex",
        f"[1:v]scale=iw*{width_pct}:-2[pip];"
        f"[0:v][pip]overlay=W-w-32:H-h-32:format=auto[v]",
        "-map", "[v]", "-c:v", "libx264", "-preset", "veryfast", "-crf", "20",
        "-pix_fmt", "yuv420p", "-movflags", "+faststart", str(target),
    ], check=False)
    return target


# -- storyboard: capture pass ------------------------------------------------


def _subst(value, ctx: dict[str, str]):
    if isinstance(value, str):
        for key, replacement in ctx.items():
            value = value.replace("{" + key + "}", replacement)
        return value
    if isinstance(value, list):
        return [_subst(item, ctx) for item in value]
    if isinstance(value, dict):
        return {key: _subst(item, ctx) for key, item in value.items()}
    return value


def _tool_text(result: dict) -> str:
    return "\n".join(
        item.get("text", "") for item in result.get("content", [])
        if item.get("type") == "text"
    ).strip()


def _call_display(scene: dict) -> str:
    if scene.get("call"):
        return str(scene["call"])[2:] if str(scene["call"]).startswith("$ ") else str(scene["call"])
    tool = scene.get("tool", "")
    args = scene.get("arguments") or {}
    if not args:
        return f"{tool}()"
    parts = ", ".join(f'{k}="{v}"' if isinstance(v, str) else f"{k}={json.dumps(v)}"
                      for k, v in args.items())
    return f"{tool}({parts})"


def _shell_text(scene: dict, ctx: dict[str, str], timeout: float) -> str:
    command = _subst(scene["shell"], ctx)
    proc = subprocess.run(command, shell=True, cwd=ROOT, capture_output=True,
                          text=True, timeout=timeout)
    out = (proc.stdout or "") + (proc.stderr or "")
    out = out.strip()
    if proc.returncode != 0 and "error" not in out.lower():
        out = f"{out}\n(exit {proc.returncode})".strip()
    return out


def cmd_shoot(args) -> int:
    data = json.loads(Path(args.scenario).read_text())
    scenes = data.get("scenes") or []
    if not scenes:
        raise SystemExit("storyboard has no scenes")
    out = Path(args.out).expanduser().resolve()
    (out / "shots").mkdir(parents=True, exist_ok=True)
    title = args.title or data.get("title_id") or ""

    if args.dry_run:
        for i, scene in enumerate(scenes):
            kind = "card" if scene.get("card") else "stats" if scene.get("stats") else "call"
            print(f"{i:3d}  {kind:5s}  {_call_display(scene) if kind == 'call' else scene.get('title', '')}")
        print(f"\n{len(scenes)} scenes; no console contact (dry run)")
        return 0

    if args.host:
        os.environ["PS4_HOST"] = args.host
    if args.port:
        os.environ["SLOPVISOR_PORT"] = str(args.port)
    if args.ftp_port:
        os.environ["PS4_FTP_PORT"] = str(args.ftp_port)

    from ps4_slopvisor.console import Console
    from ps4_slopvisor.mcp import execute_tool

    ctx = {"title": title, "run": out.as_posix(), "out": out.as_posix()}
    console = Console.from_env(os.environ)

    probe = execute_tool(console, "slopvisor_console_info", {})
    if probe.get("isError"):
        print(f"console not reachable: {_tool_text(probe)}", file=sys.stderr)
        return 1
    print(f"console: {_tool_text(probe).splitlines()[1] if False else 'reachable'}")

    # Prologue: harmless setup, never shown. Errors are expected when a step
    # was already done (an uninstall with nothing installed, a live pad).
    for step in data.get("prologue", []):
        try:
            result = execute_tool(console, step["tool"], _subst(step.get("arguments") or {}, ctx))
            detail = _tool_text(result)
            print(f"  prologue {step['tool']}: {detail.splitlines()[0][:100] if detail else 'ok'}")
        except Exception as exc:
            print(f"  prologue {step['tool']}: skipped ({exc})")
    # Local artefacts the upload scene sends to the console.
    (out / "build.json").write_text(json.dumps({
        "project": "luna-ps4",
        "build": "demo-2026-12-01",
        "target": "LUNA00001",
        "notes": "uploaded by slopvisor_file_upload",
    }, indent=2) + "\n")

    captures: list[dict] = []
    if (out / "captures.json").exists() and not args.restart:
        try:
            captures = json.loads((out / "captures.json").read_text()).get("captures", [])
        except Exception:
            captures = []
    by_index = {entry["index"]: entry for entry in captures}

    started = time.monotonic()
    for index, scene in enumerate(scenes):
        if index < args.start or (args.end is not None and index > args.end):
            continue
        entry = {"index": index, "call": _call_display(scene)}
        label = scene.get("id") or f"scene {index:02d}"
        print(f"[{time.monotonic() - started:6.1f}s] {index:02d} {label}", flush=True)

        if scene.get("card") or scene.get("stats"):
            entry["output"] = ""
        elif scene.get("tool"):
            try:
                result = execute_tool(console, scene["tool"], _subst(scene.get("arguments") or {}, ctx))
                entry["output"] = _tool_text(result)
                entry["error"] = bool(result.get("isError"))
                if result.get("isError"):
                    print(f"           error: {entry['output'].splitlines()[:1]}", file=sys.stderr)
            except Exception as exc:
                entry["output"] = f"ERROR: {exc}"
                entry["error"] = True
                print(f"           exception: {exc}", file=sys.stderr)
        elif scene.get("shell"):
            try:
                entry["output"] = _shell_text(scene, ctx, float(scene.get("timeout", 90)))
            except Exception as exc:
                entry["output"] = f"ERROR: {exc}"
                entry["error"] = True
        else:
            entry["output"] = ""

        if scene.get("shot"):
            shot = out / "shots" / f"scene-{index:02d}.jpg"
            began = time.monotonic()
            try:
                console.screenshot(shot, title_id=title or None)
            except Exception as exc:
                print(f"           shot failed: {exc}", file=sys.stderr)
                entry["shot_error"] = str(exc)
            else:
                entry["shot"] = shot.name
                print(f"           shot {shot.name} in {time.monotonic() - began:.1f}s")
        by_index[index] = entry
        (out / "captures.json").write_text(json.dumps({
            "storyboard": str(Path(args.scenario).resolve()),
            "title_id": title,
            "captures": [by_index[k] for k in sorted(by_index)],
        }, indent=2) + "\n")

    # Postlude: put Luna's device registration back if uninstall removed it.
    backup = out / "amazon_device.json"
    if backup.exists():
        try:
            listing = execute_tool(console, "slopvisor_file_list",
                                   {"remote_path": "/data/luna", "limit": 20})
            if "amazon_device.json" not in _tool_text(listing):
                execute_tool(console, "slopvisor_file_upload", {
                    "local_path": str(backup),
                    "remote_path": "/data/luna/amazon_device.json"})
                print("  postlude: restored /data/luna/amazon_device.json")
        except Exception as exc:
            print(f"  postlude: restore skipped ({exc})")

    print(f"wrote {out / 'captures.json'}")
    return 0


# -- storyboard: render pass -------------------------------------------------

TOKEN_RE = re.compile(
    r'"(?:[^"\\]|\\.)*"|[A-Za-z_][A-Za-z0-9_.\-]*=|\b(?:true|false|null)\b|-?\d+(?:\.\d+)?'
)


def _segments(line: str) -> list[tuple[str, tuple[int, int, int]]]:
    """Split a terminal line into coloured spans. Presentation only: the text
    itself is exactly what the console returned."""
    out: list[tuple[str, tuple[int, int, int]]] = []
    pos = 0
    for m in TOKEN_RE.finditer(line):
        if m.start() > pos:
            out.append((line[pos:m.start()], TEXT))
        tok = m.group(0)
        rest = line[m.end():]
        if tok.startswith('"'):
            color = CYAN if rest.lstrip().startswith(":") else AMBER
        elif tok.endswith("="):
            color = BLUE
        elif tok in ("true", "false", "null"):
            color = MAGENTA
        else:
            color = MAGENTA
        out.append((tok, color))
        pos = m.end()
    if pos < len(line):
        out.append((line[pos:], TEXT))
    return out


def _wrap(draw, text: str, fnt, max_w: int) -> list[str]:
    lines: list[str] = []
    for raw in text.splitlines() or [""]:
        if not raw:
            lines.append("")
            continue
        if draw.textlength(raw, font=fnt) <= max_w:
            lines.append(raw)
            continue
        # Word wrap, hard-splitting any token that cannot fit on one line.
        cur = ""
        for word in raw.split(" "):
            trial = (cur + " " + word).strip()
            if draw.textlength(trial, font=fnt) <= max_w:
                cur = trial
                continue
            if cur:
                lines.append(cur)
                cur = ""
            if draw.textlength(word, font=fnt) <= max_w:
                cur = word
            else:
                while word:
                    n = len(word)
                    while n and draw.textlength(word[:n], font=fnt) > max_w:
                        n -= 1
                    if n == 0:
                        break
                    lines.append(word[:n])
                    word = word[n:]
                cur = word
        if cur:
            lines.append(cur)
    return lines


def _prep_output(text: str, fmt: str, needle: str | None) -> str:
    """Turn a tool result into readable terminal text without inventing data."""
    if fmt == "paths":
        try:
            data = json.loads(text)
        except Exception:
            return text
        entries = data.get("entries") if isinstance(data, dict) else None
        if not entries:
            return text
        rows = []
        for entry in entries:
            size = entry.get("size")
            rows.append(f"{entry.get('path', entry.get('name'))}"
                        + (f"   {size:>10}" if isinstance(size, int) else ""))
        head = f"{data.get('remote', '')}  ·  {data.get('count', len(rows))} entries"
        return head + "\n" + "\n".join(rows)
    if fmt == "info":
        try:
            data = json.loads(text)
            caps = data.get("capabilities") or []
            hours = float(data.get("uptime_ms") or 0) / 3_600_000
            return "\n".join([
                f"build        {data.get('build')}",
                f"local        {data.get('local_payload_build')}  "
                f"{'match' if data.get('build_matches_local') else 'MISMATCH'}",
                f"address      {data.get('host')}:{data.get('port')}",
                f"pid          {data.get('pid')}",
                f"uptime       {hours:.1f} h",
                f"capabilities ({len(caps)})",
                "  " + "  ".join(caps),
            ])
        except Exception:
            pass
    if fmt == "match":
        try:
            data = json.loads(text)
            entries = data.get("entries") or []
            hits = [str(e.get("path") or e.get("name")) for e in entries
                    if needle and needle in str(e.get("path") or e.get("name"))]
            head = f"{data.get('remote', '')}  ·  {data.get('count', len(entries))} entries"
            body = (f"{len(hits)} match {needle}" if hits else f"0 match {needle}")
            return head + "\n" + body + (("\n" + "\n".join(hits)) if hits else "")
        except Exception:
            pass
    if fmt == "meta":
        try:
            data = json.loads(text)
            if isinstance(data, dict):
                data = {k: v for k, v in data.items() if k != "text"}
                return json.dumps(data, indent=2)
        except Exception:
            pass
    if fmt == "text":
        try:
            data = json.loads(text)
            if isinstance(data, dict) and "text" in data:
                head = (f"{data.get('remote')}  ·  {data.get('bytes')} bytes"
                        f"  ·  sha256 {str(data.get('sha256'))[:16]}…")
                return head + "\n" + str(data["text"])
        except Exception:
            pass
    if fmt == "lines":
        try:
            data = json.loads(text)
            if isinstance(data, list):
                return "\n".join(str(item) for item in data)
        except Exception:
            pass
    if fmt == "klog":
        try:
            data = json.loads(text)
            if isinstance(data, dict) and "text" in data:
                return str(data["text"]).strip()
        except Exception:
            pass
    if needle:
        lines = [ln for ln in text.splitlines() if needle in ln]
        return "\n".join(lines) if lines else "(no matches)"
    return text


def build_scene(raw: dict, capture: dict | None, draw) -> dict:
    kind = "card" if raw.get("card") else "stats" if raw.get("stats") else "term"
    scene: dict = {
        "raw": raw,
        "kind": kind,
        "section": raw.get("section", ""),
        "narration": raw.get("narration", ""),
        "facts": raw.get("facts") or [],
        "counter": f"{raw.get('_index', 0) + 1:02d} / {raw.get('_total', 0):02d}",
    }
    if kind == "card":
        scene["kicker"] = raw.get("kicker", "")
        scene["title"] = raw.get("title", "")
        scene["subtitle"] = raw.get("subtitle", "")
        scene["bullets"] = raw.get("bullets") or []
        scene["seconds"] = float(raw.get("seconds", 6.5 + 0.6 * len(scene["bullets"])))
        return scene
    if kind == "stats":
        scene["items"] = raw.get("stats") or []
        scene["seconds"] = float(raw.get("seconds", 8.5))
        return scene

    output = (capture or {}).get("output", "")
    if not output:
        output = "(not captured)"
    output = _prep_output(output, raw.get("format", "raw"), raw.get("filter"))
    cmd = _call_display(raw)
    scene["cmd"] = cmd
    scene["raw_output"] = output

    body_w = 1072
    body_lines: list[str] = []
    for line in output.splitlines():
        body_lines.extend(_wrap(draw, line, font("mono", 22), body_w))
    max_lines = min(19, int(raw.get("max_lines", 20)))
    if len(body_lines) > max_lines:
        if raw.get("tail"):
            body_lines = body_lines[-max_lines:]
            body_lines[0] = "… " + body_lines[0]
        else:
            hidden = len(body_lines) - max_lines + 1
            body_lines = body_lines[:max_lines - 1] + [f"… {hidden} more lines"]
    scene["lines"] = body_lines

    typed = 0.35 + len(cmd) / 46.0
    reveal = len(body_lines) * 0.055
    scene["type_end"] = typed
    scene["reveal_end"] = typed + 0.15 + reveal
    scene["seconds"] = float(raw.get("seconds") or
                             max(5.5, typed + 0.15 + reveal + float(raw.get("hold", 4.4))))
    scene["shot"] = (capture or {}).get("shot")
    scene["shot_caption"] = raw.get("shot_caption", "")
    return scene


def _bg():
    img = Image.new("RGB", (W, H), BG_BOT)
    d = ImageDraw.Draw(img)
    for y in range(H):
        t = y / (H - 1)
        d.line([(0, y), (W, y)], fill=tuple(
            int(BG_TOP[i] + (BG_BOT[i] - BG_TOP[i]) * t) for i in range(3)))
    return img


_BG_IMG = None


def _panel(d, box, head: str | None = None):
    x0, y0, x1, y1 = box
    d.rounded_rectangle(box, radius=14, fill=PANEL, outline=BORDER, width=1)
    if head:
        d.rounded_rectangle((x0, y0, x1, y0 + 46), radius=14, fill=PANEL_HEAD)
        d.rectangle((x0, y0 + 30, x1, y0 + 46), fill=PANEL_HEAD)
        d.line((x0, y0 + 46, x1, y0 + 46), fill=BORDER)
        for i, color in enumerate(((224, 108, 117), (229, 192, 123), (104, 211, 145))):
            cx = x0 + 22 + i * 20
            d.ellipse((cx, y0 + 18, cx + 10, y0 + 28), fill=color)
        d.text((x0 + 88, y0 + 12), head, font=font("sans_m", 20), fill=DIM)


def _header(d, scene: dict):
    d.text((64, 30), "ps4-slopvisor", font=font("sans_b", 28), fill=TEXT)
    brand_w = d.textlength("ps4-slopvisor", font=font("sans_b", 28))
    d.text((64 + brand_w + 18, 36), "PS4 control surface", font=font("sans", 21), fill=FAINT)
    if scene["section"]:
        label = scene["section"]
        tw = d.textlength(label, font=font("sans_m", 21))
        d.text((W - 64 - tw, 37), label, font=font("sans_m", 21), fill=GREEN)
    d.line((64, 88, W - 64, 88), fill=(28, 31, 40))


def _card(scene: dict, d, t: float, img=None):
    glow = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    gd = ImageDraw.Draw(glow)
    cx, cy = 1420, 300
    for r in range(520, 0, -8):
        alpha = int(16 * (1 - r / 520) ** 2)
        if alpha <= 0:
            continue
        gd.ellipse((cx - r, cy - r, cx + r, cy + r), fill=(60, 190, 130, alpha))
    target = img or getattr(d, "_image", None)
    if target is not None:
        target.paste(glow, (0, 0), glow)

    if scene["kicker"]:
        d.text((120, 136), scene["kicker"].upper(), font=font("sans_sb", 24), fill=GREEN)
    y = 210
    title_lines = _wrap(d, scene["title"], font("sans_xb", 82), W - 240)
    for line in title_lines:
        d.text((120, y), line, font=font("sans_xb", 82), fill=TEXT)
        y += 100
    if scene["subtitle"]:
        y += 24
        for line in _wrap(d, scene["subtitle"], font("sans", 34), W - 300):
            d.text((120, y), line, font=font("sans", 34), fill=DIM)
            y += 48
    if scene["bullets"]:
        y += 50
        for bullet in scene["bullets"]:
            wrapped = _wrap(d, bullet, font("sans", 30), W - 300)
            d.rectangle((120, y + 10, 126, y + 36), fill=GREEN)
            for line in wrapped:
                d.text((150, y), line, font=font("sans", 30), fill=TEXT)
                y += 44
            y += 14
    d.text((W - 64 - d.textlength(scene["counter"], font=font("mono", 18)), H - 52),
           scene["counter"], font=font("mono", 18), fill=FAINT)
    d.line((120, H - 96, 120 + 260, H - 96), fill=GREEN, width=3)


def _stats(scene: dict, d, t: float):
    d.text((120, 150), "BY THE NUMBERS", font=font("sans_sb", 24), fill=GREEN)
    items = scene["items"][:3]
    cols = len(items) or 1
    col_w = (W - 240) // cols
    for i, (value, label) in enumerate(items):
        x = 120 + i * col_w
        d.text((x, 320), value, font=font("sans_xb", 128), fill=TEXT)
        d.text((x, 490), label, font=font("sans", 30), fill=DIM)
        if i:
            d.line((x - 60, 320, x - 60, 500), fill=BORDER, width=1)
    if scene["narration"]:
        y = 700
        for line in _wrap(d, scene["narration"], font("sans", 32), W - 300):
            d.text((120, y), line, font=font("sans", 32), fill=TEXT)
            y += 46
    d.text((W - 64 - d.textlength(scene["counter"], font=font("mono", 18)), H - 52),
           scene["counter"], font=font("mono", 18), fill=FAINT)


def _terminal(scene: dict, d, t: float, text: bool = True):
    box = (64, 112, 1216, 880)
    _panel(d, box, "leo@workstation  —  slopvisor")
    x0, y0 = box[0] + 28, box[1] + 70
    line_h = 31

    cmd = scene["cmd"]
    typed = int(max(0.0, min(len(cmd), (t - 0.35) * 46.0)))
    cursor = ""
    if typed < len(cmd):
        cursor = "█"
    cmd_font = font("mono", 22)
    if d.textlength(cmd, font=cmd_font) > box[2] - x0 - 60:
        cmd_font = font("mono", 18)
    d.text((x0, y0), "$", font=font("mono_b", 22), fill=GREEN)
    if text:
        d.text((x0 + 24, y0), cmd[:typed] + cursor, font=cmd_font, fill=TEXT)

    reveal = int(max(0, (t - scene["type_end"] - 0.15) / 0.055))
    visible = scene["lines"][:reveal] if text else []
    y = y0 + 50
    for line in visible:
        if line.startswith("ERROR") or "SIGSYS" in line or "crash" in line.lower():
            d.text((x0, y), line, font=font("mono", 22), fill=RED)
        else:
            cx = x0
            for seg, color in _segments(line):
                d.text((cx, y), seg, font=font("mono", 22), fill=color)
                cx += d.textlength(seg, font=font("mono", 22))
        y += line_h

    if text and typed >= len(cmd) and reveal >= len(scene["lines"]):
        d.rectangle((x0, y + 8, x0 + 12, y + 34), fill=GREEN)

    d.line((x0, 838, box[2] - 28, 838), fill=(30, 33, 42))
    d.text((x0, 848), "TCP 9103  ·  GoldHEN FTP  ·  MCP", font=font("mono", 15), fill=FAINT)
    right = "ps4-slopvisor"
    d.text((box[2] - 28 - d.textlength(right, font=font("mono", 15)), 848), right,
           font=font("mono", 15), fill=FAINT)

    # console pane
    cx0, cy0, cx1, cy1 = 1248, 112, 1856, 560
    _panel(d, (cx0, cy0, cx1, cy1), "console  ·  LUNA00001")
    img_top = cy0 + 56
    img_h = cy1 - img_top - 40
    if scene["shot"]:
        try:
            src = Path(scene["shot"])
            with Image.open(src) as im:
                im = im.convert("RGB")
                im.thumbnail((cx1 - cx0 - 20, img_h))
                px = cx0 + (cx1 - cx0 - im.width) // 2
                py = img_top + (img_h - im.height) // 2
                d._image.paste(im, (px, py))
                d.rectangle((px, py, px + im.width - 1, py + im.height - 1),
                            outline=(52, 57, 72), width=1)
        except Exception:
            d.text((cx0 + 28, img_top + 40), "capture unreadable",
                   font=font("sans", 22), fill=RED)
    else:
        d.text((cx0 + 28, img_top + 30), "no frame yet",
               font=font("mono", 18), fill=FAINT)

    caption = scene.get("shot_caption") or ""
    if caption:
        live = scene.get("shot_live")
        dot = GREEN if live else FAINT
        d.ellipse((cx0 + 22, cy1 - 30, cx0 + 30, cy1 - 22), fill=dot)
        room = cx1 - cx0 - 70
        while caption and d.textlength(caption, font=font("sans", 17)) > room:
            caption = caption[:-2]
        label = caption + ("" if len(caption) >= len(scene.get("shot_caption") or "") else "…")
        d.text((cx0 + 38, cy1 - 34), label, font=font("sans", 17), fill=DIM)

    # facts
    fy = 584
    d.rounded_rectangle((cx0, fy, cx1, 880), radius=14, fill=PANEL, outline=BORDER)
    d.text((cx0 + 26, fy + 22), "AT A GLANCE", font=font("sans_sb", 19), fill=GREEN)
    y = fy + 62
    for fact in scene["facts"][:6]:
        d.rectangle((cx0 + 26, y + 9, cx0 + 30, y + 25), fill=CYAN)
        for line in _wrap(d, fact, font("sans", 21), cx1 - cx0 - 80):
            d.text((cx0 + 44, y), line, font=font("sans", 21), fill=TEXT)
            y += 29
        y += 10

    # narration
    ny = 906
    d.line((64, ny, 64 + 120, ny), fill=GREEN, width=3)
    ny += 20
    for line in _wrap(d, scene["narration"], font("sans", 31), W - 128):
        d.text((64, ny), line, font=font("sans", 31), fill=TEXT)
        ny += 42

    d.text((W - 64 - d.textlength(scene["counter"], font=font("mono", 18)), H - 46),
           scene["counter"], font=font("mono", 18), fill=FAINT)


def _scene_base(scene: dict):
    global _BG_IMG
    if _BG_IMG is None:
        _BG_IMG = _bg()
    img = _BG_IMG.copy()
    d = ImageDraw.Draw(img)
    _header(d, scene)
    if scene["kind"] == "card":
        _card(scene, d, 0, img)
    elif scene["kind"] == "stats":
        _stats(scene, d, 0)
    else:
        _terminal(scene, d, 0, text=False)
    return img


def cmd_render(args) -> int:
    directory = Path(args.dir).expanduser().resolve()
    cap_file = directory / "captures.json"
    if not cap_file.exists():
        captures = {}
        default = Path(args.storyboard) if args.storyboard else ROOT / "demo" / "storyboard.json"
        storyboard = default.expanduser().resolve() if default else None
    else:
        blob = json.loads(cap_file.read_text())
        captures = {entry["index"]: entry for entry in blob.get("captures", [])}
        storyboard = Path(args.storyboard or blob.get("storyboard") or "").expanduser()
    if storyboard is None or not storyboard.exists():
        raise SystemExit("no storyboard: pass --storyboard or shoot first")
    data = json.loads(storyboard.read_text())
    raw_scenes = data["scenes"]

    if not HAVE_PIL:
        raise SystemExit("render needs Pillow: pip install pillow")
    probe = ImageDraw.Draw(Image.new("RGB", (10, 10)))
    total = len(raw_scenes)
    scenes = []
    last_shot, last_caption = None, ""
    ctx = {"title": data.get("title_id", "")}
    for i, raw in enumerate(raw_scenes):
        raw = _subst(dict(raw), ctx)
        raw["_index"] = i
        raw["_total"] = total
        scene = build_scene(raw, captures.get(i), probe)
        if scene.get("shot"):
            scene["shot"] = str(directory / "shots" / scene["shot"])
            scene["shot_live"] = True
            last_shot, last_caption = scene["shot"], scene.get("shot_caption", "")
        elif last_shot:
            scene["shot"] = last_shot
            scene["shot_caption"] = last_caption
            scene["shot_live"] = False
        scenes.append(scene)

    chapters = []
    elapsed = 0.0
    for scene in scenes:
        if scene["section"]:
            if not chapters or chapters[-1][1] != scene["section"]:
                chapters.append((elapsed, scene["section"]))
        elif scene["kind"] == "card" and scene.get("title"):
            chapters.append((elapsed, scene["title"]))
        elapsed += scene["seconds"]

    if args.preview:
        directory.mkdir(parents=True, exist_ok=True)
        for stamp in args.preview:
            stamp = float(stamp)
            upto = 0.0
            for scene in scenes:
                if upto <= stamp < upto + scene["seconds"]:
                    local = stamp - upto
                    img = _scene_base(scene)
                    d = ImageDraw.Draw(img)
                    if scene["kind"] == "term":
                        _terminal(scene, d, local)
                    target = directory / f"preview-{stamp:06.1f}.png"
                    img.save(target)
                    print(f"wrote {target}")
                    break
                upto += scene["seconds"]
        return 0

    target = Path(args.out).expanduser().resolve() if args.out else directory / "demo.mp4"
    target.parent.mkdir(parents=True, exist_ok=True)
    cmd = [
        "ffmpeg", "-y", "-loglevel", "error",
        "-f", "rawvideo", "-pix_fmt", "rgb24", "-s", f"{W}x{H}", "-r", str(FPS),
        "-i", "-", "-c:v", "libx264", "-preset", "veryfast", "-crf", "20",
        "-pix_fmt", "yuv420p", "-movflags", "+faststart", str(target),
    ]
    ff_log = (directory / "render-ffmpeg.log").open("w")
    proc = subprocess.Popen(cmd, stdin=subprocess.PIPE, stdout=subprocess.DEVNULL,
                            stderr=ff_log)
    assert proc.stdin is not None
    last_key, last_buf = None, None
    started = time.monotonic()
    try:
        for index, scene in enumerate(scenes):
            base = _scene_base(scene)
            last_key, last_buf = None, None
            frames = max(1, int(round(scene["seconds"] * FPS)))
            print(f"[{time.monotonic() - started:6.1f}s] {index:02d}/{total} "
                  f"{scene['kind']:5s} {scene['seconds']:5.1f}s  "
                  f"{scene.get('cmd') or scene.get('title', '')[:60]}", flush=True)
            for f in range(frames):
                t = f / FPS
                if scene["kind"] == "term":
                    typed = int(max(0.0, min(len(scene["cmd"]), (t - 0.35) * 46.0)))
                    reveal = int(max(0, (t - scene["type_end"] - 0.15) / 0.055))
                    key = (typed, reveal, typed < len(scene["cmd"]))
                    if key != last_key or last_buf is None:
                        img = base.copy()
                        _terminal(scene, ImageDraw.Draw(img), t)
                        last_buf = img.tobytes()
                        last_key = key
                else:
                    if last_buf is None:
                        last_buf = base.tobytes()
                proc.stdin.write(last_buf)  # type: ignore[arg-type]
    finally:
        try:
            proc.stdin.close()
        except Exception:
            pass
        rc = proc.wait()
        ff_log.close()
        if rc != 0:
            err = (directory / "render-ffmpeg.log").read_text()[-2000:]
            print(err, file=sys.stderr)

    (directory / "chapters.txt").write_text(
        "".join(f"{int(t) // 60}:{int(t) % 60:02d}\t{title}\n" for t, title in chapters)
    )
    print(f"wrote {target} ({target.stat().st_size // 1024} KiB, "
          f"{sum(s['seconds'] for s in scenes) / 60:.1f} min)")
    return 0 if rc == 0 else 1


# -- live desktop take (older command) ---------------------------------------


def cmd_record(args) -> int:
    out = Path(args.out).expanduser().resolve()
    out.mkdir(parents=True, exist_ok=True)
    display = args.display or os.environ.get("DISPLAY", ":0").split(".")[0]
    size = tuple(args.size.split("x")) if args.size else screen_geometry(display)
    size = (int(size[0]), int(size[1]))

    screen = out / "screen.mp4"
    meta = {"display": display, "size": list(size), "fps": args.fps, "interval": args.interval}
    (out / "meta.json").write_text(json.dumps(meta, indent=2) + "\n")

    log = (out / "stills.tsv").open("w")
    stop = threading.Event()
    ffmpeg, ffmpeg_log = start_ffmpeg(screen, display, size, args.fps)
    worker = threading.Thread(
        target=capture_loop, args=(out, args.interval, stop, log), daemon=True
    )
    worker.start()
    print(f"recording {size[0]}x{size[1]} from {display} -> {screen}")
    print(f"screenshots every {args.interval:g}s; Ctrl-C to stop")

    def _stop(_sig, _frm):
        stop.set()

    signal.signal(signal.SIGINT, _stop)
    signal.signal(signal.SIGTERM, _stop)
    try:
        stop.wait()
    finally:
        worker.join(timeout=50)

    ffmpeg.send_signal(signal.SIGINT)
    try:
        ffmpeg.wait(timeout=20)
    except subprocess.TimeoutExpired:
        ffmpeg.kill()
        ffmpeg.wait()
    ffmpeg_log.close()
    log.close()
    if ffmpeg.returncode not in (0, 255):
        tail = (out / "ffmpeg.log").read_text().strip().splitlines()[-5:]
        print("\n".join(tail), file=sys.stderr)
    if not screen.exists() or screen.stat().st_size < 1024:
        print(f"ffmpeg produced no usable file; see {out / 'ffmpeg.log'}", file=sys.stderr)
        return 1
    print(f"wrote {screen} ({screen.stat().st_size // 1024} KiB)")

    if args.no_compose:
        return 0
    try:
        target = compose(out)
        print(f"wrote {target}")
    except SystemExit as exc:
        print(exc, file=sys.stderr)
        return 1
    return 0


def _shutdown(ffmpeg, ffmpeg_log, log, screen: Path, out: Path) -> int:
    ffmpeg.send_signal(signal.SIGINT)
    try:
        ffmpeg.wait(timeout=20)
    except subprocess.TimeoutExpired:
        ffmpeg.kill()
        ffmpeg.wait()
    ffmpeg_log.close()
    log.close()
    if ffmpeg.returncode not in (0, 255):
        tail = (out / "ffmpeg.log").read_text().strip().splitlines()[-5:]
        print("\n".join(tail), file=sys.stderr)
    if not screen.exists() or screen.stat().st_size < 1024:
        print(f"ffmpeg produced no usable file; see {out / 'ffmpeg.log'}", file=sys.stderr)
        return 1
    print(f"wrote {screen} ({screen.stat().st_size // 1024} KiB)")
    return 0


def cmd_run(args) -> int:
    """Record the screen while driving a scenario against the console."""
    from ps4_slopvisor.console import Console  # late: compose needs no console
    from ps4_slopvisor.mcp import TOOL_NAMES, execute_tool

    data = json.loads(Path(args.scenario).read_text())
    steps = data.get("steps") or []
    if not steps:
        raise SystemExit("scenario has no steps")
    out = Path(args.out).expanduser().resolve()
    out.mkdir(parents=True, exist_ok=True)
    ctx = {"title": args.title or data.get("title_id", ""), "run": out.as_posix()}
    steps = [_subst(step, ctx) for step in steps]

    for index, step in enumerate(steps):
        if step.get("card"):
            continue  # title/closing card: no console contact
        if step.get("tool") not in TOOL_NAMES:
            raise SystemExit(f"step {index}: unknown tool {step.get('tool')!r}")
    if any(s.get("tool") == "slopvisor_app_launch" for s in steps) and not ctx["title"]:
        raise SystemExit("scenario launches a title; pass --title CUSAxxxxx")

    if args.dry_run:
        for index, step in enumerate(steps):
            print(f"{index:2d}  {step.get('dwell', args.dwell):>4}s  "
                  f"{step.get('tool') or '(card)':<32} {step.get('caption', '')}")
        print(f"\n{len(steps)} steps, no console contact (dry run)")
        return 0

    if args.host:
        os.environ["PS4_HOST"] = args.host
    if args.port:
        os.environ["SLOPVISOR_PORT"] = str(args.port)
    if args.ftp_port:
        os.environ["PS4_FTP_PORT"] = str(args.ftp_port)
    console = Console.from_env(os.environ)
    probe = execute_tool(console, "slopvisor_console_info", {})
    if probe.get("isError"):
        detail = next((i["text"] for i in probe.get("content", [])
                       if i.get("type") == "text"), "")
        print(f"console not reachable: {detail}", file=sys.stderr)
        return 1

    (out / "hello.txt").write_text(
        "slopvisor demo upload\nwritten by tools/demo.py\n"
    )
    display = args.display or os.environ.get("DISPLAY", ":0").split(".")[0]
    size = tuple(args.size.split("x")) if args.size else screen_geometry(display)
    size = (int(size[0]), int(size[1]))
    screen = out / "screen.mp4"
    (out / "meta.json").write_text(json.dumps(
        {"display": display, "size": list(size), "fps": args.fps,
         "scenario": Path(args.scenario).name}, indent=2) + "\n")

    log = (out / "stills.tsv").open("w")
    ffmpeg, ffmpeg_log = start_ffmpeg(screen, display, size, args.fps)
    started = time.monotonic()
    chapters: list[tuple[float, str]] = []
    failures = 0

    def stop(_sig, _frm):
        raise KeyboardInterrupt

    signal.signal(signal.SIGINT, stop)
    signal.signal(signal.SIGTERM, stop)
    try:
        print(f"recording {size[0]}x{size[1]}; {len(steps)} steps")
        for index, step in enumerate(steps):
            at = time.monotonic() - started
            caption = step.get("caption") or step["tool"]
            chapters.append((at, caption))
            print(f"[{at:6.1f}s] {caption}")
            if step.get("card"):
                time.sleep(max(0.0, float(step.get("dwell", args.dwell))))
                continue
            result = execute_tool(console, step["tool"], step.get("arguments") or {})
            if result.get("isError"):
                failures += 1
                detail = next((i["text"] for i in result.get("content", [])
                               if i.get("type") == "text"), "")
                print(f"         step failed: {detail}", file=sys.stderr)
            if step.get("shot"):
                shot = out / f"shot-{index:04d}.jpg"
                try:
                    console.screenshot(shot, title_id=ctx["title"] or None)
                except Exception as exc:  # a missed still must not end the take
                    print(f"         shot failed: {exc}", file=sys.stderr)
                else:
                    if shot.exists():
                        log.write(f"{time.monotonic() - started:.2f}\tOK\t{shot.name}\n")
                        log.flush()
            time.sleep(max(0.0, float(step.get("dwell", args.dwell))))
    except KeyboardInterrupt:
        print("\ninterrupted; keeping what was recorded", file=sys.stderr)
    finally:
        rc = _shutdown(ffmpeg, ffmpeg_log, log, screen, out)

    (out / "chapters.tsv").write_text(
        "".join(f"{int(t) // 60}:{int(t) % 60:02d}\t{caption}\n" for t, caption in chapters)
    )
    print(f"wrote {out / 'chapters.tsv'} ({len(chapters)} chapters)")
    if failures:
        print(f"{failures} step(s) failed", file=sys.stderr)
    if rc != 0:
        return rc
    if args.no_compose:
        return 0
    try:
        print(f"wrote {compose(out)}")
    except SystemExit as exc:
        print(exc, file=sys.stderr)
        return 1
    return 0


def cmd_compose(args) -> int:
    target = compose(Path(args.dir).expanduser().resolve(),
                     Path(args.out).expanduser().resolve() if args.out else None)
    print(f"wrote {target}")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    sub = ap.add_subparsers(dest="cmd", required=True)

    shoot = sub.add_parser("shoot", help="run the storyboard and capture real output")
    shoot.add_argument("scenario", help="storyboard JSON, e.g. demo/storyboard.json")
    shoot.add_argument("--out", default="runs/demo-video")
    shoot.add_argument("--title", help="title id for {title} substitution")
    shoot.add_argument("--host", help="console address (or PS4_HOST)")
    shoot.add_argument("--port", type=int, help="service port (or SLOPVISOR_PORT)")
    shoot.add_argument("--ftp-port", type=int, help="GoldHEN FTP port (default 2121)")
    shoot.add_argument("--start", type=int, default=0, help="first scene to run")
    shoot.add_argument("--end", type=int, help="last scene to run")
    shoot.add_argument("--restart", action="store_true", help="ignore earlier captures")
    shoot.add_argument("--dry-run", action="store_true")
    shoot.set_defaults(func=cmd_shoot)

    render = sub.add_parser("render", help="render the captured storyboard to mp4")
    render.add_argument("--dir", default="runs/demo-video")
    render.add_argument("--storyboard", help="defaults to the path recorded by shoot")
    render.add_argument("--out", help="output mp4")
    render.add_argument("--preview", type=float, nargs="*",
                        help="write PNG stills at these timestamps instead of encoding")
    render.set_defaults(func=cmd_render)

    rec = sub.add_parser("record", help="record desktop + console stills until Ctrl-C")
    rec.add_argument("--out", default="runs/demo")
    rec.add_argument("--display", help="X display, default $DISPLAY")
    rec.add_argument("--size", help="WxH, default the current mode")
    rec.add_argument("--fps", type=int, default=30)
    rec.add_argument("--interval", type=float, default=8.0,
                     help="seconds between console screenshots (default 8)")
    rec.add_argument("--no-compose", action="store_true")
    rec.set_defaults(func=cmd_record)

    run = sub.add_parser("run", help="record while driving a scenario against the console")
    run.add_argument("scenario", help="scenario JSON, e.g. demo/scenarios/core.json")
    run.add_argument("--title", help="title id for {title} substitution")
    run.add_argument("--out", default="runs/demo")
    run.add_argument("--host", help="console address (or PS4_HOST)")
    run.add_argument("--port", type=int, help="service port (or SLOPVISOR_PORT)")
    run.add_argument("--ftp-port", type=int, help="GoldHEN FTP port (default 2121)")
    run.add_argument("--display")
    run.add_argument("--size", help="WxH, default the current mode")
    run.add_argument("--fps", type=int, default=30)
    run.add_argument("--dwell", type=float, default=4.0,
                     help="default seconds to hold on each step")
    run.add_argument("--dry-run", action="store_true",
                     help="print the plan and exit without touching the console")
    run.add_argument("--no-compose", action="store_true")
    run.set_defaults(func=cmd_run)

    comp = sub.add_parser("compose", help="render demo.mp4 from an existing recording")
    comp.add_argument("--dir", default="runs/demo")
    comp.add_argument("--out")
    comp.set_defaults(func=cmd_compose)

    args = ap.parse_args()
    return args.func(args)


if __name__ == "__main__":
    raise SystemExit(main())
