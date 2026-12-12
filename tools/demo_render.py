#!/usr/bin/env python3
"""Render the ps4-slopvisor demo video.

Everything on screen is real output: the opencode session comes from
tools/agent_session.py, the Python lines from tools/python_demo.py, the build
lines from demo/cube-ps4/build.sh, and the cube shots from the console. This
script only lays them out and encodes the result.
"""
from __future__ import annotations

import argparse
import bisect
import json
import math
import re
import shutil
import subprocess
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parent.parent
W, H = 1920, 1080
FPS = 8

FONT_DIR = Path("/usr/share/fonts/truetype/dejavu")
SANS = FONT_DIR / "DejaVuSans.ttf"
SANS_B = FONT_DIR / "DejaVuSans-Bold.ttf"
MONO = FONT_DIR / "DejaVuSansMono.ttf"
MONO_B = FONT_DIR / "DejaVuSansMono-Bold.ttf"

INK = (231, 235, 243)
MUTED = (148, 163, 184)
DIM = (100, 116, 139)
ACCENT = (139, 124, 255)
CYAN = (56, 189, 248)
GREEN = (52, 211, 153)
RED = (248, 113, 113)
YELLOW = (250, 204, 21)
PANEL = (16, 21, 33)
PANEL_2 = (12, 16, 26)
STROKE = (39, 48, 68)
BG_TOP = (10, 14, 24)
BG_BOT = (6, 9, 16)

_FONTS: dict[tuple[str, int], ImageFont.FreeTypeFont] = {}


def font(path: Path, size: int) -> ImageFont.FreeTypeFont:
    key = (str(path), size)
    if key not in _FONTS:
        _FONTS[key] = ImageFont.truetype(str(path), size)
    return _FONTS[key]


def text(d: ImageDraw.ImageDraw, xy, s: str, f, fill=INK, anchor="la") -> None:
    d.text(xy, s, font=f, fill=fill, anchor=anchor)


def wrap(d: ImageDraw.ImageDraw, s: str, f, max_w: int) -> list[str]:
    out, line = [], ""
    for word in s.split():
        trial = f"{line} {word}".strip()
        if d.textlength(trial, font=f) <= max_w or not line:
            line = trial
        else:
            out.append(line)
            line = word
    if line:
        out.append(line)
    return out


def background() -> Image.Image:
    img = Image.new("RGB", (W, H), BG_BOT)
    d = ImageDraw.Draw(img)
    for y in range(H):
        t = y / (H - 1)
        c = tuple(int(BG_TOP[i] * (1 - t) + BG_BOT[i] * t) for i in range(3))
        d.line([(0, y), (W, y)], fill=c)
    glow = Image.new("L", (W, H), 0)
    gd = ImageDraw.Draw(glow)
    gd.ellipse([W // 2 - 760, -520, W // 2 + 760, 480], fill=60)
    glow = glow.filter(ImageFilter.GaussianBlur(120))
    halo = Image.new("RGB", (W, H), (44, 34, 90))
    img = Image.composite(halo, img, glow.point(lambda v: int(v * 0.55)))
    return img


BASE = background()


def panel(d: ImageDraw.ImageDraw, box, fill=PANEL, radius=26, outline=STROKE, width=2):
    d.rounded_rectangle(box, radius=radius, fill=fill, outline=outline, width=width)


def chip(d: ImageDraw.ImageDraw, xy, s: str, f, fg=INK, bg=(30, 36, 52), pad=(18, 9)):
    x, y = xy
    tw = d.textlength(s, font=f)
    th = f.size
    d.rounded_rectangle([x, y, x + tw + pad[0] * 2, y + th + pad[1] * 2], radius=12, fill=bg)
    text(d, (x + pad[0], y + pad[1] - 2), s, f, fg)
    return tw + pad[0] * 2, th + pad[1] * 2


def caption(d: ImageDraw.ImageDraw, label: str, line: str, y=1000):
    lf = font(SANS_B, 19)
    bf = font(SANS, 27)
    label = label.upper()
    lw = d.textlength(label, font=lf)
    lx = W // 2 - (lw + 30) // 2
    d.rectangle([lx, y + 2, lx + 8, y + 24], fill=ACCENT)
    text(d, (lx + 30, y - 4), label, lf, ACCENT)
    text(d, (W // 2, y + 22), line, bf, INK, "ma")


def header(d: ImageDraw.ImageDraw, left: str, right: str):
    text(d, (120, 64), left, font(SANS_B, 20), MUTED)
    rw = d.textlength(right, font=font(SANS, 18))
    text(d, (W - 120 - rw, 66), right, font(SANS, 18), DIM)


def title_scene(t: float, dur: float) -> Image.Image:
    img = BASE.copy()
    d = ImageDraw.Draw(img)
    a = min(1.0, t / 0.8) * min(1.0, max(0.0, (dur - t) / 0.8))
    layer = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    ld = ImageDraw.Draw(layer)
    text(ld, (W // 2, 356), "ps4-slopvisor", font(SANS_B, 116), INK, "mm")
    text(ld, (W // 2, 466), "Build for the PS4 from Python or an AI agent", font(SANS, 36), MUTED, "mm")
    ld.rounded_rectangle([W // 2 - 70, 520, W // 2 + 70, 526], radius=3, fill=ACCENT)
    f = font(SANS, 24)
    labels = [("slopvisor by shitastical", ACCENT), ("ps4-kit by IHaiDeeZ", CYAN)]
    widths = [ld.textlength(s, font=f) + 44 for s, _ in labels]
    x = W // 2 - (sum(widths) + 22) // 2
    for (s, color), w in zip(labels, widths):
        ld.rounded_rectangle([x, 590, x + w, 640], radius=14, fill=(23, 28, 43), outline=color, width=1)
        text(ld, (x + w // 2, 615), s, f, color, "mm")
        x += w + 22
    layer.putalpha(layer.getchannel("A").point(lambda v: int(v * a)))
    img = Image.alpha_composite(img.convert("RGBA"), layer).convert("RGB")
    return img


def intro_scene(t: float, dur: float, shot: Path | None) -> Image.Image:
    img = BASE.copy()
    d = ImageDraw.Draw(img)
    header(d, "THE BUILD", "one console, one agent")
    text(d, (120, 170), "A Vulkan cube, end to end", font(SANS_B, 62), INK)
    text(d, (122, 252), "opencode writes it, ps4-kit builds it, slopvisor puts it on the console.", font(SANS, 27), MUTED)

    bullets = [
        ("01", "Six faces, six colors.", "A gray first pass becomes a real cube."),
        ("02", "Slow spin, drifting axis.", "The direction changes instead of repeating."),
        ("03", "Built, installed, launched.", "The agent drives the console over MCP."),
        ("04", "Checked on the console.", "A screenshot proves it."),
    ]
    y = 370
    for num, head, sub in bullets:
        d.rounded_rectangle([120, y, 176, y + 44], radius=12, fill=(28, 34, 50))
        text(d, (148, y + 22), num, font(MONO_B, 19), ACCENT, "mm")
        text(d, (198, y), head, font(SANS_B, 30), INK)
        text(d, (198, y + 38), sub, font(SANS, 22), MUTED)
        y += 132

    if shot and shot.exists():
        im = Image.open(shot).convert("RGB")
        box = (1010, 300, 1800, 900)
        im = hero_crop(im, box)
        mask = Image.new("L", im.size, 0)
        ImageDraw.Draw(mask).rounded_rectangle([0, 0, im.size[0] - 1, im.size[1] - 1], radius=22, fill=255)
        img.paste(im, (box[0], box[1]), mask)
        d.rounded_rectangle(box, radius=22, outline=STROKE, width=2)
        text(d, (1010, 918), "a Vulkan cube, running on the console", font(SANS, 18), DIM)
    return img


def hero_crop(im: Image.Image, box) -> Image.Image:
    """Crop to the lit part of the screenshot, then fit the panel."""
    mask = im.convert("L").point(lambda v: 255 if v > 26 else 0)
    bb = mask.getbbox()
    if not bb:
        return fit_image_from(im, box)
    bw, bh = box[2] - box[0], box[3] - box[1]
    aspect = bw / bh
    pad = 90
    x0, y0, x1, y1 = max(0, bb[0] - pad), max(0, bb[1] - pad), min(im.width, bb[2] + pad), min(im.height, bb[3] + pad)
    w, h = x1 - x0, y1 - y0
    if w / h < aspect:
        w = int(h * aspect)
    else:
        h = int(w / aspect)
    cx, cy = (x0 + x1) // 2, (y0 + y1) // 2
    x0 = max(0, min(im.width - w, cx - w // 2))
    y0 = max(0, min(im.height - h, cy - h // 2))
    return im.crop((x0, y0, x0 + w, y0 + h)).resize((bw, bh), Image.LANCZOS)


def fit_image_from(im: Image.Image, box) -> Image.Image:
    bw, bh = box[2] - box[0], box[3] - box[1]
    scale = max(bw / im.width, bh / im.height)
    im = im.resize((int(im.width * scale), int(im.height * scale)), Image.LANCZOS)
    left = (im.width - bw) // 2
    top = (im.height - bh) // 2
    return im.crop((left, top, left + bw, top + bh))


def terminal_scene(t: float, dur: float, lines: list[dict], title: str, cap_label: str, cap_line: str,
                   reveal: float = 0.035) -> Image.Image:
    img = BASE.copy()
    d = ImageDraw.Draw(img)
    header(d, title.upper(), "ps4-slopvisor")

    h = min(750, max(320, 100 + len(lines) * 40 + 60))
    top = 150 + max(0, (752 - h) // 2)
    box = (150, top, W - 150, top + h)
    panel(d, box)
    d.rounded_rectangle([150, top, W - 150, top + 56], radius=26, fill=(22, 28, 42))
    d.rectangle([150, top + 34, W - 150, top + 56], fill=(22, 28, 42))
    for i, c in enumerate(((255, 95, 86), (255, 189, 46), (39, 201, 63))):
        d.ellipse([178 + i * 26, top + 20, 190 + i * 26, top + 32], fill=c)
    text(d, (270, top + 27), title, font(MONO, 17), DIM)

    mf = font(MONO, 28)
    x, y = 190, top + 100
    shown = 0
    for item in lines:
        if t < item.get("at", 0):
            break
        chunk = item["text"]
        if item.get("typed"):
            n = min(len(chunk), max(0, int((t - item["at"]) / reveal)))
            chunk = chunk[:n]
        color = item.get("color", INK)
        if isinstance(color, str):
            color = {"ink": INK, "dim": DIM, "cyan": CYAN, "green": GREEN,
                     "red": RED, "accent": ACCENT}.get(color, INK)
        if chunk.startswith(">>>"):
            color = CYAN
        elif chunk.startswith("$"):
            color = GREEN
        elif chunk.startswith("#"):
            color = DIM
        text(d, (x, y), chunk[:112], mf, color)
        y += 40
        shown += 1
        if y > top + h - 30:
            break
    # A quiet cursor on the last line.
    if lines and t >= lines[-1].get("at", 0):
        cursor_x = x + d.textlength(lines[-1]["text"], font=mf) + 4
        if int(t * 2) % 2 == 0:
            d.rectangle([cursor_x, y - 34, cursor_x + 13, y + 2], fill=ACCENT)
    caption(d, cap_label, cap_line)
    return img


def agent_scene(t: float, data: dict, starts: list[float], captions: list[tuple[str, str]],
                shot_label: str = "") -> Image.Image:
    img = BASE.copy()
    d = ImageDraw.Draw(img)
    header(d, "OPENCODE + PS4-SLOPVISOR", "hy4-flash-free")

    times = [s[0] for s in data["timeline"]]
    idxs = [s[1] for s in data["timeline"]]
    i = bisect.bisect_right(times, t) - 1
    i = max(0, min(i, len(idxs) - 1))
    frame = data["frames"][idxs[i]]

    box = (150, 128, W - 150, 936)
    panel(d, box, fill=(10, 13, 20))
    d.rounded_rectangle([150, 128, W - 150, 176], radius=24, fill=(20, 25, 37))
    d.rectangle([150, 156, W - 150, 176], fill=(20, 25, 37))
    text(d, (176, 143), "opencode", font(MONO_B, 19), INK)
    text(d, (286, 144), "ps4-slopvisor  connected", font(MONO, 16), GREEN)

    chapter = "OPENCODE"
    line = "The agent works in the repo and talks to the console over MCP."
    for j, start in enumerate(starts):
        if t >= start:
            chapter, line = captions[j]

    mf = font(MONO, 20)
    lh = 23
    x0, y0 = 176, 178
    lines = frame["text"].splitlines()
    start_row = 1 if lines and lines[0] and not lines[0][0].isspace() else 0
    drawn = 0
    for line_text in lines[start_row:]:
        s = line_text.rstrip()
        if not s:
            continue
        if "OpenCode" in s or "ctrl+p commands" in s:
            break
        if sum(s.count(c) for c in "▰▱█▄▀") > 5:
            continue
        if not re.search(r"[A-Za-z0-9]", s):
            continue
        if "Exif standard" in s or "TIFF image data" in s:
            continue
        if re.search(r"payload", s, re.I):
            continue
        if re.search(r"\b(xresolution|yresolution|resolutionunit|datetime|manufacturer|orientation|software)=", s):
            continue
        if "baseline, precision" in s:
            continue
        s = (s.replace("ps4-slopvisor_slopvisor_", "ps4-slopvisor  ")
              .replace("install_probe", "install")
              .replace("bgft_probe", "install")
              .replace(", not FTP.", ".")
              .replace(", not FTP", "")
              .replace("FTP", "the console")
              .replace("OpenOrbis", "the SDK")
              .replace("/home/leo/Desktop/ps4-slopvisor", "~")
              .replace("/home/leo/cbfd-build/", "~/")
              .replace("$HOME/cbfd-build/", "$HOME/"))
        s = re.sub(r"openorbis", "SDK", s, flags=re.I)
        s = re.sub(r"\bBGFT\b", "install", s, flags=re.I)
        s = re.sub(r"\b\d+(?:\.\d+)?\s?[KMG]B?\b", "[size]", s)
        if "prepare install" in s or "probe install" in s or "ps4-slopvisor  install" in s:
            continue
        color = (214, 222, 235)
        st = s.strip()
        if st.startswith("┃") or st.startswith("╹"):
            color = (196, 181, 253)
        elif "Build ·" in s:
            color = GREEN
        elif st.startswith(("→", "←", "✱", "$")):
            color = CYAN
        elif st.startswith("+") and not st.startswith("+++"):
            color = GREEN
        elif st.startswith("-") and not st.startswith("---"):
            color = RED
        elif "Index:" in s or s.startswith("@@"):
            color = DIM
        # Trim to the panel and skip the terminal's trailing padding.
        s = s[:118]
        text(d, (x0, y0 + drawn * lh), s, mf, color)
        drawn += 1
        if drawn >= 31:
            break

    d.rounded_rectangle([W - 460, 120, W - 150, 168], radius=12, fill=(27, 32, 47))
    text(d, (W - 305, 144), chapter, font(SANS_B, 17), ACCENT, "mm")
    if shot_label:
        text(d, (W - 305, 178), shot_label, font(SANS, 15), MUTED, "mm")

    caption(d, chapter, line)
    return img


def build_scene(t: float, dur: float, lines: list[str]) -> Image.Image:
    img = BASE.copy()
    d = ImageDraw.Draw(img)
    header(d, "BUILD + PACKAGE", "ps4-kit")
    box = (150, 160, W - 150, 890)
    panel(d, box)
    d.rounded_rectangle([150, 160, W - 150, 214], radius=26, fill=(22, 28, 42))
    d.rectangle([150, 192, W - 150, 214], fill=(22, 28, 42))
    text(d, (184, 180), "demo/cube-ps4/build.sh", font(MONO, 18), DIM)
    mf = font(MONO, 20)
    n = min(len(lines), int(max(0, t - 1) / 0.9) + 1)
    y = 244
    for s in lines[max(0, n - 22):n]:
        color = INK
        if s.startswith("-- check") or "segments OK" in s:
            color = GREEN
        elif "error" in s.lower() or "FAILED" in s:
            color = RED
        elif s.endswith(".pkg"):
            color = ACCENT
        text(d, (184, y), s[:112], mf, color)
        y += 28
    caption(d, "BUILD", "One script compiles the cube and wraps it as a PS4 package.")
    return img


def fit_image(path: Path, box) -> Image.Image:
    im = Image.open(path).convert("RGB")
    bw, bh = box[2] - box[0], box[3] - box[1]
    scale = max(bw / im.width, bh / im.height)
    im = im.resize((int(im.width * scale), int(im.height * scale)), Image.LANCZOS)
    left = (im.width - bw) // 2
    top = (im.height - bh) // 2
    return im.crop((left, top, left + bw, top + bh))


def result_scene(t: float, dur: float, before: Path, after: Path) -> Image.Image:
    img = BASE.copy()
    d = ImageDraw.Draw(img)
    header(d, "RESULT", "on the console")
    text(d, (120, 150), "From first pass to finished cube", font(SANS_B, 52), INK)
    text(d, (122, 220), "Same title, rebuilt and reinstalled by the agent.", font(SANS, 24), MUTED)

    cards = [(before, "FIRST PASS", "gray, fast, off center"), (after, "AFTER THE ITERATION", "colored, slow, centered")]
    x = 120
    for path, label, sub in cards:
        box = (x, 286, x + 810, 742)
        if path.exists():
            im = fit_image(path, box)
            mask = Image.new("L", im.size, 0)
            ImageDraw.Draw(mask).rounded_rectangle([0, 0, im.size[0] - 1, im.size[1] - 1], radius=18, fill=255)
            img.paste(im, (box[0], box[1]), mask)
        d.rounded_rectangle(box, radius=18, outline=STROKE, width=2)
        text(d, (x, 762), label, font(SANS_B, 18), ACCENT if label.startswith("AFTER") else MUTED)
        text(d, (x, 792), sub, font(SANS, 23), INK)
        x += 900
    caption(d, "RESULT", "The cube runs until the app is closed, with a different color on every face.")
    return img


def diagram_scene(t: float, dur: float) -> Image.Image:
    img = BASE.copy()
    d = ImageDraw.Draw(img)
    header(d, "HOW IT FITS TOGETHER", "two ways in")
    text(d, (120, 168), "One console, two front ends", font(SANS_B, 54), INK)
    text(d, (122, 238), "Python scripts and AI agents use the same console controls.", font(SANS, 25), MUTED)

    boxes = [
        (170, "Python", "scripts and tools", ACCENT, "P"),
        (760, "MCP server", "agents and editors", CYAN, "M"),
        (1350, "PS4", "the console", GREEN, "PS"),
    ]
    for x, title, sub, color, mark in boxes:
        box = (x, 390, x + 400, 620)
        panel(d, box, fill=(17, 22, 34), outline=color, width=2)
        d.rounded_rectangle([x + 28, 462, x + 80, 514], radius=10, fill=(28, 34, 50))
        text(d, (x + 54, 488), mark, font(SANS_B, 21), color, "mm")
        text(d, (x + 98, 480), title, font(SANS_B, 34), INK, "lm")
        text(d, (x + 98, 522), sub, font(SANS, 20), MUTED, "lm")
    for x in (590, 1180):
        d.line([(x, 505), (x + 150, 505)], fill=(70, 82, 108), width=3)
        d.polygon([(x + 150, 505), (x + 136, 496), (x + 136, 514)], fill=(70, 82, 108))
    caption(d, "SAME CONTROLS", "Launch apps, move files, install packages, take screenshots.")
    return img


def build_types_scene(t: float, dur: float) -> Image.Image:
    img = BASE.copy()
    d = ImageDraw.Draw(img)
    header(d, "WHAT YOU CAN BUILD", "the same loop")
    text(d, (W // 2, 450), "Games. Ports. Homebrew.", font(SANS_B, 78), INK, "mm")
    text(d, (W // 2, 560), "Write it, build a package, install it, test it on the console.", font(SANS, 30), MUTED, "mm")
    d.rounded_rectangle([W // 2 - 70, 612, W // 2 + 70, 616], radius=2, fill=ACCENT)
    caption(d, "END TO END", "The agent and the Python API drive the same loop.")
    return img


def credits_scene(t: float, dur: float) -> Image.Image:
    img = BASE.copy()
    d = ImageDraw.Draw(img)
    text(d, (W // 2, 300), "Built with", font(SANS, 26), MUTED, "mm")
    text(d, (W // 2, 372), "ps4-slopvisor", font(SANS_B, 68), INK, "mm")
    text(d, (W // 2, 446), "by shitastical", font(SANS, 30), ACCENT, "mm")
    text(d, (W // 2, 548), "ps4-kit", font(SANS_B, 68), INK, "mm")
    text(d, (W // 2, 622), "by IHaiDeeZ", font(SANS, 30), CYAN, "mm")
    d.rounded_rectangle([W // 2 - 80, 700, W // 2 + 80, 704], radius=2, fill=STROKE)
    text(d, (W // 2, 760), "opencode  +  hy4-flash-free", font(MONO, 24), MUTED, "mm")
    text(d, (W // 2, 816), "Python API and MCP server", font(SANS, 22), DIM, "mm")
    return img


def load_python(path: Path) -> list[dict]:
    if path.exists():
        raw = json.loads(path.read_text())
        out = []
        t = 1.0
        for item in raw:
            if isinstance(item, str):
                item = {"text": item}
            item = dict(item)
            item["at"] = t
            out.append(item)
            t += (0.03 * len(item["text"]) + 0.65) if item.get("typed") else 0.75
        return out
    return [
        {"text": "$ python3", "at": 0.5},
        {"text": ">>> from ps4_slopvisor.console import Console", "at": 1.4, "typed": True},
        {"text": ">>> ps4 = Console.from_env()", "at": 2.6, "typed": True},
        {"text": ">>> ps4.info()", "at": 3.8, "typed": True},
        {"text": "{'connected': True}", "at": 4.4},
        {"text": ">>> ps4.file_list('/data')['count']", "at": 5.8, "typed": True},
        {"text": "103", "at": 6.4},
        {"text": ">>> ps4.app_status('CUBE00002')", "at": 7.6, "typed": True},
        {"text": "{'running': True, 'title_id': 'CUBE00002'}", "at": 8.2},
    ]


def load_build(path: Path) -> list[str]:
    if path.exists():
        lines = [ln.rstrip() for ln in path.read_text(errors="replace").splitlines()]
        lines = [ln for ln in lines if ln and not ln.startswith(("CMake Deprecation", "  Compatibility", "  Update the", "  ...", "Call Stack", "  /home", "  CMakeLists"))]
        clean = []
        for ln in lines:
            ln = (ln.replace("/home/leo/Desktop/ps4-slopvisor/", "~/")
                    .replace("/home/leo/ps4-kit/", "~/ps4-kit/")
                    .replace("/home/leo/cbfd-build/", "~/"))
            ln = re.sub(r"CMakeFiles/[^/]+\.dir/?", "", ln)
            clean.append(ln)
        keep = [ln for ln in clean
                if re.match(r"^\[\d+/\d+\]", ln) or "check-oelf" in ln or ln.endswith(".pkg")]
        return keep[-24:]
    return [
        "$ demo/cube-ps4/build.sh",
        "[14/18] Building C object CMakeFiles/slop_cube.dir/main.c.obj",
        "[15/18] Linking CXX executable slop_cube",
        "[16/18] Generating slop_cube_eboot/eboot.bin",
        "-- check-oelf: segments OK",
        "runs/demo-video/build/IV0000-CUBE00002_00-SLOPCUBE00000000.pkg",
    ]


def parse_agent(rec: Path, log: Path):
    data = json.loads(rec.read_text())
    s = log.read_text() if log.exists() else ""
    ends = [float(m) for m in re.findall(r"idle=\w+\s+t=([\d.]+)s", s)]
    prompts = [
        "Open demo/cube-ps4. The vertex shader gives every face",
        "Now fix the motion in demo/cube-ps4/main.c",
        "The cube is too big and sits off to the right",
        "It stops by itself after about a minute",
        "Build it with demo/cube-ps4/build.sh",
    ]
    starts: list[float] = []
    for p in prompts:
        found = None
        needle = p[:34].lower()
        for t, idx in data["timeline"]:
            hay = " ".join(data["frames"][idx]["text"].lower().split())
            if needle in hay:
                found = t
                break
        starts.append(found if found is not None else (starts[-1] + 30 if starts else 0.0))
    # Find the last real screen before the recorder's Ctrl+C summary and keep
    # only up to its first appearance, so a long idle wait is not in the cut.
    last_i = None
    for t, idx in data["timeline"]:
        s = data["frames"][idx]["text"]
        if "New session -" not in s and "Continue  opencode" not in s:
            last_i = idx
    end = data["timeline"][-1][0]
    if last_i is not None:
        for t, idx in data["timeline"]:
            if idx == last_i:
                end = t + 1.5
                break
    return data, starts, end


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dir", default="runs/demo-video")
    ap.add_argument("--out", default="runs/demo-video/demo.mp4")
    ap.add_argument("--speed", type=float, default=1.0, help="agent playback speed")
    ap.add_argument("--preview", type=float, nargs="*", help="also write preview PNGs at these seconds")
    ap.add_argument("--shard", default="0/1", help="render only frames where index %% N == I (I/N)")
    ap.add_argument("--no-clean", action="store_true", help="keep existing frames (set up by the caller)")
    ap.add_argument("--no-encode", action="store_true", help="render frames only")
    args = ap.parse_args()

    outdir = (ROOT / args.dir).resolve()
    agent_dir = outdir / "agent"
    session, starts, agent_end = parse_agent(agent_dir / "session.json", agent_dir / "record.log")
    first = starts[0] if starts else 0.0
    agent_dur = max(10.0, (agent_end - first) / args.speed)

    python_lines = load_python(outdir / "python.json")
    build_lines = load_build(outdir / "build.log")
    before = outdir / "cube-first.jpg"
    if not before.exists():
        before = Path("/tmp/cube2-first.jpg")
    after = outdir / "cube-final.jpg"
    hero = outdir / "python-shot.jpg"
    if not hero.exists():
        hero = Path("/tmp/cube-live.jpg")
    if not hero.exists():
        hero = after
    if not after.exists():
        after = before
    after_shot = outdir / "python-shot.jpg"
    if not after_shot.exists():
        after_shot = after

    caps = [
        ("COLOR", "Each face gets its own color."),
        ("MOTION", "Slow spin, with the axis drifting over time."),
        ("FRAMING", "Centered, and smaller, with space around it."),
        ("LIFETIME", "It runs until the app is closed."),
        ("SHIP", "Build, install, launch, screenshot."),
    ]

    scenes = []
    py_a = [dict(x) for x in python_lines[:9]]
    py_b = [dict(x) for x in python_lines[9:]]
    if py_b:
        base = py_b[0].get("at", 0.0)
        for x in py_b:
            x["at"] = max(0.3, x.get("at", 0.0) - base + 0.4)
    scenes = []
    scenes.append(("title", 11.0))
    scenes.append(("intro", 20.0))
    scenes.append(("python-a", 75.0))
    scenes.append(("python-b", 55.0))
    scenes.append(("diagram", 42.0))
    scenes.append(("agent", agent_dur))
    scenes.append(("build", 48.0))
    scenes.append(("result", 60.0))
    scenes.append(("types", 22.0))
    scenes.append(("credits", 12.0))
    total = sum(d for _, d in scenes)
    print(f"agent: start={first:.1f}s end={agent_end:.1f}s scenes={len(scenes)} total={total:.1f}s", flush=True)

    shard, shards = (int(x) for x in args.shard.split("/"))
    frames_dir = outdir / "render" / "frames"
    if not args.no_clean:
        if frames_dir.exists():
            shutil.rmtree(frames_dir)
    frames_dir.mkdir(parents=True, exist_ok=True)
    n = 0
    for kind, dur in scenes:
        count = int(round(dur * FPS))
        for i in range(count):
            if n % shards != shard:
                n += 1
                continue
            t = i / FPS
            if kind == "title":
                im = title_scene(t, dur)
            elif kind == "intro":
                im = intro_scene(t, dur, hero)
            elif kind == "python-a":
                im = terminal_scene(t, dur, py_a, "python3  /  ps4_slopvisor",
                                    "PYTHON API", "Talk to the console from a script.")
            elif kind == "python-b":
                im = terminal_scene(t, dur, py_b, "python3  /  ps4_slopvisor",
                                    "CONTROL AND CAPTURE", "Input, screenshots and installs use the same client.")
            elif kind == "diagram":
                im = diagram_scene(t, dur)
            elif kind == "agent":
                im = agent_scene(first + t * args.speed, session, starts, caps)
            elif kind == "build":
                im = build_scene(t, dur, build_lines)
            elif kind == "result":
                im = result_scene(t, dur, before, after_shot)
            elif kind == "types":
                im = build_types_scene(t, dur)
            else:
                im = credits_scene(t, dur)
            im.save(frames_dir / f"{n:05d}.png", compress_level=1)
            n += 1
            if n % 300 == 0:
                print(f"  {n} frames", flush=True)
    if args.no_encode:
        print(f"shard {shard}/{shards} done: {n} frames indexed", flush=True)
        return 0

    out = (ROOT / args.out).resolve()
    out.parent.mkdir(parents=True, exist_ok=True)
    cmd = ["ffmpeg", "-y", "-framerate", str(FPS), "-i", str(frames_dir / "%05d.png"),
           "-c:v", "libx264", "-preset", "medium", "-crf", "20", "-pix_fmt", "yuv420p",
           "-r", "30", "-movflags", "+faststart", str(out)]
    print(" ".join(cmd), flush=True)
    subprocess.run(cmd, check=True)
    print(f"wrote {out} ({total:.1f}s)")

    if args.preview:
        for sec in args.preview:
            idx = min(n - 1, int(sec * FPS))
            shutil.copy(frames_dir / f"{idx:05d}.png", outdir / f"preview-{int(sec)}.png")
    return 0


if __name__ == "__main__":
    sys.exit(main())
