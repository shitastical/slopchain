#!/usr/bin/env python3
"""Drive the opencode TUI in a pty and record its screen for the demo video.

Each prompt is typed one character at a time, submitted with Enter, and the
screen is sampled until opencode is idle again. Frames keep a small palette so
the renderer can draw the TUI without storing an RGB image per cell.
"""
from __future__ import annotations

import argparse
import fcntl
import hashlib
import json
import os
import pty
import re
import select
import signal
import struct
import sys
import termios
import time
from pathlib import Path

import pyte

COLS, ROWS = 120, 36
FPS = 10.0

ANSI = {
    "default": (0xD8, 0xDE, 0xE9),
    "black": (0x1B, 0x1F, 0x27),
    "red": (0xF0, 0x6A, 0x6A),
    "green": (0x8B, 0xD4, 0x8B),
    "brown": (0xE5, 0xC0, 0x7B),
    "yellow": (0xE5, 0xC0, 0x7B),
    "blue": (0x7A, 0xA2, 0xF7),
    "magenta": (0xC9, 0x92, 0xF0),
    "cyan": (0x6F, 0xD3, 0xE0),
    "white": (0xF2, 0xF4, 0xF8),
}
BG = (0x10, 0x13, 0x18)


def rgb(name: str) -> tuple[int, int, int]:
    if not name or name == "default":
        return ANSI["default"]
    if name in ANSI:
        return ANSI[name]
    if re.fullmatch(r"[0-9a-fA-F]{6}", name):
        return tuple(int(name[i:i + 2], 16) for i in (0, 2, 4))
    return ANSI["default"]


def redact(line: str) -> str:
    line = re.sub(r"slopvisor-b\d+", "slopvisor [build hidden]", line)
    line = re.sub(r'"build"\s*:\s*"[^"]*"', '"build": "[hidden]"', line)
    line = re.sub(r'"capabilities"\s*:\s*\d+', '"capabilities": [hidden]', line)
    line = re.sub(r'"caps"\s*:\s*\d+', '"caps": [hidden]', line)
    line = re.sub(r'"pid"\s*:\s*\d+', '"pid": [hidden]', line)
    line = re.sub(r'"port"\s*:\s*\d+', '"port": [hidden]', line)
    line = re.sub(r'"host"\s*:\s*"[^"]*"', '"host": "[hidden]"', line)
    line = re.sub(r'"sha256"\s*:\s*"[^"]*"', '"sha256": "[hidden]"', line)
    line = re.sub(r'"bytes"\s*:\s*\d+', '"bytes": [hidden]', line)
    line = re.sub(r"\b\d{1,3}(?:\.\d{1,3}){3}\b", "[console]", line)
    return line


class Recorder:
    def __init__(self, out: Path):
        self.out = out
        self.screen = pyte.Screen(COLS, ROWS)
        self.stream = pyte.Stream(self.screen)
        self.frames: list[dict] = []
        self.timeline: list[list[float]] = []
        self.last_key = None
        self.last_change = time.monotonic()
        self.t0 = time.monotonic()

    def sample(self, force: bool = False) -> None:
        text = "\n".join(redact(line) for line in self.screen.display)
        key = hashlib.sha1(text.encode()).hexdigest()
        now = time.monotonic() - self.t0
        if key == self.last_key and not force:
            self.timeline.append([round(now, 3), len(self.frames) - 1])
            return
        palette: list[tuple[int, int, int]] = [ANSI["default"]]
        index: dict[tuple[int, int, int], int] = {palette[0]: 0}
        cells = bytearray()
        for y in range(ROWS):
            for x in range(COLS):
                ch = self.screen.buffer[y][x]
                color = rgb(ch.fg)
                if color not in index:
                    index[color] = len(palette)
                    palette.append(color)
                cells.append(index[color])
        self.frames.append({
            "text": text,
            "palette": palette,
            "cells": cells.hex(),
        })
        self.last_key = key
        self.last_change = time.monotonic()
        self.timeline.append([round(now, 3), len(self.frames) - 1])

    def feed(self, data: bytes) -> None:
        self.stream.feed(data.decode("utf-8", "replace"))

    def save(self) -> None:
        self.out.parent.mkdir(parents=True, exist_ok=True)
        self.out.write_text(json.dumps({
            "cols": COLS,
            "rows": ROWS,
            "bg": BG,
            "frames": self.frames,
            "timeline": self.timeline,
        }))
        print(f"saved {len(self.frames)} frames, {len(self.timeline)} samples -> {self.out}")


class Session:
    def __init__(self, out: Path, model: str):
        self.rec = Recorder(out)
        self.pid, self.fd = pty.fork()
        if self.pid == 0:
            env = dict(os.environ)
            env.update({"TERM": "xterm-256color", "COLORTERM": "truecolor"})
            os.execvpe("opencode", ["opencode", "--model", model], env)
        fcntl.ioctl(self.fd, termios.TIOCSWINSZ, struct.pack("HHHH", ROWS, COLS, 0, 0))
        self.closed = False
        # The TUI animates its splash for several seconds; typing before the
        # composer exists loses the first prompt.
        end = time.monotonic() + 18.0
        while time.monotonic() < end:
            self.pump(0.25)
            if "Ask anything" in "\n".join(self.rec.screen.display):
                break
        self.pump(0.5)

    def pump(self, seconds: float, force_each: bool = False) -> None:
        end = time.monotonic() + seconds
        next_sample = 0.0
        while time.monotonic() < end:
            r, _, _ = select.select([self.fd], [], [], 0.02)
            if r:
                try:
                    data = os.read(self.fd, 65536)
                except OSError:
                    self.closed = True
                    break
                if not data:
                    self.closed = True
                    break
                self.rec.feed(data)
            now = time.monotonic()
            if force_each or now >= next_sample:
                self.rec.sample(force=force_each)
                next_sample = now + 1.0 / FPS

    def type(self, text: str, delay: float = 0.018) -> None:
        for ch in text:
            os.write(self.fd, ch.encode())
            self.pump(delay, force_each=True)

    def submit(self) -> None:
        os.write(self.fd, b"\r")

    def idle(self) -> bool:
        text = "\n".join(self.rec.screen.display)
        if "esc interrupt" in text.lower():
            return False
        if not re.search(r"Build · .+ · \d+\.\d+s", text):
            return False
        return (time.monotonic() - self.rec.last_change) > 1.2

    def wait_idle(self, limit: float) -> bool:
        end = time.monotonic() + limit
        started = time.monotonic()
        while time.monotonic() < end and not self.closed:
            self.pump(0.2)
            if time.monotonic() - started > 3.0 and self.idle():
                self.pump(1.0)
                return True
        return False

    def close(self) -> None:
        try:
            os.write(self.fd, b"\x03")
        except OSError:
            pass
        self.pump(0.4)
        try:
            os.kill(self.pid, signal.SIGKILL)
        except OSError:
            pass
        self.rec.save()


PROMPTS = [
    "Open demo/cube-ps4. The vertex shader gives every face its own color, but the fragment shader throws that away and paints the whole cube gray. Make each face show its own color. Keep the change small and only touch the shader.",
    "Now fix the motion in demo/cube-ps4/main.c. The cube spins too fast and always around the same fixed axis. Make it spin slowly, and let the axis drift so the direction changes slowly over time. Keep it frame rate independent.",
    "The cube is too big and sits off to the right. Center it on screen and make it about 70 percent of its current size, with empty space around it.",
    "It stops by itself after about a minute. Make it keep running until the app is closed, without changing how the cube looks or animates.",
    "Build it with demo/cube-ps4/build.sh. Then use the ps4-slopvisor MCP tools to install the new package on the PS4, launch it, and take a screenshot saved to runs/demo-video/cube-final.jpg. Use the MCP server, not FTP. Do not print console info.",
]


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="runs/demo-video/agent/session.json")
    ap.add_argument("--model", default="opencode/hy4-flash-free")
    ap.add_argument("--prompt", action="append", help="override the built-in prompt list")
    ap.add_argument("--limit", type=float, default=420.0)
    args = ap.parse_args()

    prompts = args.prompt or PROMPTS
    session = Session(Path(args.out), args.model)
    try:
        for i, prompt in enumerate(prompts, 1):
            print(f"[{i}/{len(prompts)}] {prompt[:70]}...", flush=True)
            session.type(prompt)
            session.pump(0.4)
            session.submit()
            ok = session.wait_idle(args.limit)
            print(f"    idle={ok} t={time.monotonic() - session.rec.t0:.1f}s", flush=True)
            if session.closed:
                break
    finally:
        session.close()
    return 0


if __name__ == "__main__":
    sys.exit(main())
