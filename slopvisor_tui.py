#!/usr/bin/env python3
"""slopvisor_tui - the interactive front door for slopchain.

A small curses dashboard that wraps the existing slopvisor commands.  It is
deliberately a front end, not a second implementation: every action launches
the real CLI in a child process, so the terminal UI cannot drift away from the
automation that has been tested on the console.

    python3 slopvisor.py            # dashboard
    python3 slopvisor.py tui        # same thing, explicitly

The UI is keyboard-only.  Up/Down (or j/k) picks an action, Enter runs it,
Esc backs out, and q quits.  Setup output streams into the activity pane; if
the console asks for an Add Device code, the TUI opens a PIN box and feeds the
answer back to the child process.
"""

from __future__ import annotations

import curses
import locale
import os
import queue
import re
import shutil
import signal
import socket
import subprocess
import sys
import threading
import time
from collections import deque
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SLOPVISOR = ROOT / "slopvisor.py"
DEFAULT_CONFIG = ROOT / "slopbreak" / "config.toml"
EXAMPLE_CONFIG = ROOT / "slopbreak" / "config.example.toml"
PAYLOAD = ROOT / "slopkit" / "payload" / "slopvisor.elf"
HOST_PAGE_PORT = 8000

PIN_PROMPT = "8-digit Add Device code:"
ANSI_RE = re.compile(r"\x1b\[[0-?]*[ -/]*[@-~]")

# Curses colour pair numbers.  Kept together so the theme is one place.
C_HEADER = 1
C_ACCENT = 2
C_WARN = 3
C_ERROR = 4
C_MUTED = 5
C_SELECT = 6
C_PIN = 7


@dataclass(frozen=True)
class Action:
    label: str
    command: tuple[str, ...]
    summary: str
    steps: tuple[str, ...] = ()
    quit: bool = False
    needs_server: bool = False
    next_step: str = ""
    next_action: str = ""


ACTIONS: tuple[Action, ...] = (
    Action(
        "Setup console",
        ("setup",),
        "Run this once on a new console. It is safe to run again.",
        (
            "Find the PS4 on your network.",
            "Jailbreak it and load GoldHEN.",
            "Rename the browser tile to Enable GoldHEN.",
            "Install slopkit and pair this computer.",
            "If the PS4 shows an Add Device code, type it here.",
        ),
        needs_server=True,
        next_step="Next: Auto-jailbreak.",
        next_action="Auto-jailbreak",
    ),
    Action(
        "Auto-jailbreak",
        ("watch",),
        "Keep the console jailbroken automatically.",
        (
            "Wait for the PS4 to come back after a reboot.",
            "Jailbreak it and load GoldHEN.",
            "Stay open in this dashboard while it watches.",
            "Press Esc or x to stop it.",
        ),
        needs_server=True,
    ),
    Action(
        "Jail once",
        ("once",),
        "Try one jailbreak now, then come back here.",
        (
            "Wait up to three minutes for the console.",
            "Run one browser jailbreak and load GoldHEN.",
            "Useful for testing without leaving it running.",
        ),
        needs_server=True,
    ),
    Action(
        "Find console",
        ("discover",),
        "Find the PS4 on your network without typing an IP.",
        (
            "Send a discovery request on the LAN.",
            "Print the address it found.",
            "Set console.host only if discovery is blocked.",
        ),
    ),
    Action(
        "Install slopkit",
        ("kit",),
        "Install the console helper used for screenshots.",
        (
            "Copy the payload into GoldHEN's AutoRun folder.",
            "Start it once through GoldHEN's loader.",
            "Skip this if slopkit is already running.",
        ),
    ),
    Action(
        "Pair this computer",
        ("pair",),
        "Let this computer control the PS4.",
        (
            "Use the saved login first.",
            "Ask for the code on the TV if needed.",
            "On 13.52, a screenshot can find the code.",
        ),
    ),
    Action(
        "Screenshot console",
        ("capture",),
        "Take a screenshot from the PS4.",
        (
            "Load slopkit if it is not running.",
            "Press SHARE on a virtual controller.",
            "Save the image and look for a PIN.",
        ),
    ),
    Action(
        "Quit",
        (),
        "Leave the dashboard. A running job is stopped first.",
        (),
        quit=True,
    ),
)

HOME_FOOTER = "{arrow} move    Enter run    r rescan    q quit"
RUN_FOOTER = "Esc stop & back    x stop    {arrow} scroll"
DONE_FOOTER = "Esc back    Enter run again    q quit"


def strip_ansi(text: str) -> str:
    return ANSI_RE.sub("", text)


def is_pin_prompt(buffer: str) -> bool:
    """True when a child has printed the Add Device prompt without a newline."""
    return buffer.rstrip().endswith(PIN_PROMPT)


def wrap_text(text: str, width: int) -> list[str]:
    """Wrap plain text without breaking words; explicit newlines are kept."""
    if width < 4:
        return [text[:max(1, width)]]
    out: list[str] = []
    for paragraph in str(text).splitlines() or [""]:
        words = paragraph.split()
        if not words:
            out.append("")
            continue
        line = words[0]
        for word in words[1:]:
            if len(line) + 1 + len(word) <= width:
                line += " " + word
            else:
                out.append(line)
                line = word
        out.append(line)
    return out


def parse_status(text: str) -> dict[str, str]:
    """Turn `slopvisor status` lines into the fields the dashboard shows."""
    data: dict[str, str] = {}
    for raw in text.splitlines():
        line = strip_ansi(raw).strip()
        if not line or line.startswith("slopvisor:"):
            continue
        if ": " not in line:
            continue
        key, value = line.split(": ", 1)
        data[key.strip()] = value.strip()
    return data


def build_command(config: str | Path, host: str | None,
                  command: tuple[str, ...]) -> list[str]:
    """Build a child CLI invocation with the global options first."""
    argv = [sys.executable, "-u", str(SLOPVISOR),
            "--config", str(Path(config).expanduser())]
    if host:
        argv.extend(["--host", host])
    argv.extend(command)
    return argv


def ensure_config(path: str | Path) -> str | None:
    """Create a first-run config from the example. Never overwrites."""
    target = Path(path).expanduser()
    if target.exists():
        return None
    if not EXAMPLE_CONFIG.is_file():
        return f"config missing and no example at {EXAMPLE_CONFIG}"
    target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(EXAMPLE_CONFIG, target)
    return f"created {target} from config.example.toml"


def _terminal_supports_unicode() -> bool:
    encoding = (getattr(sys.stdout, "encoding", "") or "").lower()
    return "utf" in encoding


def local_port_open(port: int = HOST_PAGE_PORT) -> bool:
    """True when something is already serving on the host-page port."""
    try:
        with socket.create_connection(("127.0.0.1", port), timeout=0.3):
            return True
    except OSError:
        return False


def process_cmdline(pid: int) -> str:
    """Return a process command line for the local user, or an empty string."""
    try:
        raw = Path(f"/proc/{pid}/cmdline").read_bytes()
        return raw.replace(b"\0", b" ").decode("utf-8", "replace").strip()
    except OSError:
        pass
    try:
        proc = subprocess.run(
            ["ps", "-p", str(pid), "-o", "command="],
            capture_output=True, text=True, timeout=2,
            stdin=subprocess.DEVNULL,
        )
        return (proc.stdout or "").strip()
    except (OSError, subprocess.SubprocessError):
        return ""


def port_listener_pid(port: int = HOST_PAGE_PORT) -> int | None:
    """PID listening on a local port. Uses lsof when it is available."""
    if not shutil.which("lsof"):
        return None
    try:
        proc = subprocess.run(
            ["lsof", "-nP", f"-tiTCP:{port}", "-sTCP:LISTEN"],
            capture_output=True, text=True, timeout=2,
            stdin=subprocess.DEVNULL,
        )
    except (OSError, subprocess.SubprocessError):
        return None
    for token in (proc.stdout or "").split():
        if token.isdigit():
            return int(token)
    return None


def watcher_pid(port: int = HOST_PAGE_PORT) -> int | None:
    """PID of this project's watcher if it owns the host-page port."""
    pid = port_listener_pid(port)
    if pid is None:
        return None
    cmd = process_cmdline(pid)
    if "slopvisor.py" not in cmd:
        return None
    if not re.search(r"(^|\s)watch(\s|$)", cmd):
        return None
    return pid


def stop_watcher(pid: int, port: int = HOST_PAGE_PORT) -> bool:
    """Stop one verified watcher and wait for its host page to go away."""
    if watcher_pid(port) != pid:
        return False
    try:
        os.kill(pid, signal.SIGTERM)
    except ProcessLookupError:
        pass
    except OSError:
        return False

    deadline = time.monotonic() + 5.0
    while time.monotonic() < deadline and local_port_open(port):
        time.sleep(0.1)
    if local_port_open(port):
        try:
            os.kill(pid, signal.SIGKILL)
        except OSError:
            pass
        deadline = time.monotonic() + 2.0
        while time.monotonic() < deadline and local_port_open(port):
            time.sleep(0.1)
    return not local_port_open(port)


class Job:
    def __init__(self, action: Action, argv: list[str]):
        self.action = action
        self.argv = argv
        self.lines: deque[tuple[str, str]] = deque(maxlen=4000)
        self.running = True
        self.exit_code: int | None = None
        self.started = time.monotonic()
        self.ended: float | None = None
        self.proc = subprocess.Popen(
            argv,
            cwd=str(ROOT),
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True,
            encoding="utf-8",
            errors="replace",
            bufsize=1,
            start_new_session=True,
            env={**os.environ, "PYTHONUNBUFFERED": "1",
                 "NO_COLOR": "1", "TERM": "dumb"},
        )

    def send_pin(self, pin: str) -> bool:
        if not self.proc.stdin or self.proc.poll() is not None:
            return False
        try:
            self.proc.stdin.write(pin + "\n")
            self.proc.stdin.flush()
            return True
        except (BrokenPipeError, OSError):
            return False

    def skip_pin(self) -> None:
        try:
            if self.proc.stdin:
                self.proc.stdin.close()
        except OSError:
            pass

    def stop(self) -> None:
        if self.proc.poll() is not None:
            return
        try:
            os.killpg(os.getpgid(self.proc.pid), signal.SIGTERM)
        except OSError:
            try:
                self.proc.terminate()
            except OSError:
                return

        def hard_kill() -> None:
            if self.proc.poll() is None:
                try:
                    os.killpg(os.getpgid(self.proc.pid), signal.SIGKILL)
                except OSError:
                    pass

        timer = threading.Timer(4.0, hard_kill)
        timer.daemon = True
        timer.start()


class App:
    def __init__(self, stdscr, config: Path, host: str | None,
                 notice: str | None = None):
        self.scr = stdscr
        self.config = config
        self.host = host
        self.notice = notice
        self.utf8 = _terminal_supports_unicode()
        self.events: queue.Queue = queue.Queue()
        self.selected = 0
        self.screen = "home"
        self.job: Job | None = None
        self.alive = True
        self.status: dict[str, str] = {}
        self.status_text = ""
        self.status_error = ""
        self.status_ready = False
        self.status_busy = False
        self.status_at = 0.0
        self.scroll = 0
        self.pin_mode = False
        self.pin_buf = ""
        self.confirm: str | None = None
        self.pending_quit = False
        self.pending_action: Action | None = None
        self.pending_watcher_pid: int | None = None
        self._last_draw = 0.0
        self._init_glyphs()
        self._init_colors()

    # ---------------------------------------------------------------- glyphs

    def _init_glyphs(self) -> None:
        if self.utf8:
            self.g = {
                "tl": "╭", "tr": "╮", "bl": "╰", "br": "╯",
                "h": "─", "v": "│", "sel": "▸", "dot": "●",
                "bullet": "•", "arrow": "↑↓",
            }
        else:
            self.g = {
                "tl": "+", "tr": "+", "bl": "+", "br": "+",
                "h": "-", "v": "|", "sel": ">", "dot": "*",
                "bullet": "-", "arrow": "up/down",
            }

    def _init_colors(self) -> None:
        if not curses.has_colors():
            return
        try:
            curses.start_color()
            try:
                curses.use_default_colors()
                bg = -1
            except curses.error:
                bg = curses.COLOR_BLACK
            curses.init_pair(C_HEADER, curses.COLOR_CYAN, bg)
            curses.init_pair(C_ACCENT, curses.COLOR_GREEN, bg)
            curses.init_pair(C_WARN, curses.COLOR_YELLOW, bg)
            curses.init_pair(C_ERROR, curses.COLOR_RED, bg)
            curses.init_pair(C_MUTED, curses.COLOR_WHITE, bg)
            curses.init_pair(C_SELECT, curses.COLOR_BLACK, curses.COLOR_CYAN)
            curses.init_pair(C_PIN, curses.COLOR_BLACK, curses.COLOR_YELLOW)
        except curses.error:
            pass

    def attr(self, pair: int, extra: int = 0) -> int:
        if not curses.has_colors():
            return extra
        return curses.color_pair(pair) | extra

    # ---------------------------------------------------------------- drawing

    def put(self, y: int, x: int, text: str, attr: int = 0) -> None:
        h, w = self.scr.getmaxyx()
        if y < 0 or y >= h or x < 0 or x >= w or not text:
            return
        text = text[:max(0, w - x)]
        try:
            self.scr.addstr(y, x, text, attr)
        except curses.error:
            pass

    def box(self, y: int, x: int, h: int, w: int, title: str = "",
            attr: int = 0) -> None:
        if h < 2 or w < 4 or y < 0 or x < 0:
            return
        g = self.g
        self.put(y, x, g["tl"] + g["h"] * (w - 2) + g["tr"], attr)
        for yy in range(y + 1, y + h - 1):
            self.put(yy, x, g["v"], attr)
            self.put(yy, x + w - 1, g["v"], attr)
        self.put(y + h - 1, x, g["bl"] + g["h"] * (w - 2) + g["br"], attr)
        if title:
            label = f" {title} "
            self.put(y, x + 2, label[:max(0, w - 4)], attr | curses.A_BOLD)

    def fill(self, y: int, x: int, h: int, w: int, attr: int = 0) -> None:
        for yy in range(y, min(y + h, self.scr.getmaxyx()[0])):
            self.put(yy, x, " " * w, attr)

    def wrap(self, y: int, x: int, width: int, text: str, attr: int = 0,
             max_rows: int = 99) -> int:
        rows = wrap_text(text, width)
        for row in rows[:max_rows]:
            self.put(y, x, row, attr)
            y += 1
        return y

    def draw(self) -> None:
        self.scr.erase()
        h, w = self.scr.getmaxyx()
        if h < 18 or w < 64:
            self.put(1, 2, "Terminal is too small.", self.attr(C_WARN, curses.A_BOLD))
            self.put(3, 2, f"Need at least 64x18, have {w}x{h}.")
            self.put(5, 2, "Resize the terminal or press q to quit.")
            self.scr.refresh()
            return
        if self.screen == "home":
            self.draw_home(h, w)
        else:
            self.draw_run(h, w)
        if self.pin_mode:
            self.draw_pin(h, w)
        elif self.confirm:
            self.draw_confirm(h, w)
        self.scr.refresh()

    def draw_header(self, w: int, title: str = "slopchain",
                    right: str = "", right_attr: int = 0) -> int:
        self.box(0, 0, 4, w, "", self.attr(C_HEADER))
        self.put(0, 2, f" {title} ", self.attr(C_HEADER, curses.A_BOLD))
        state, state_attr = self.console_state()
        if right:
            state, state_attr = right, right_attr
        pill = f"{self.g['dot']} {state}"
        self.put(1, max(2, w - len(pill) - 3), pill, state_attr)
        if self.screen == "home":
            self.put(1, 3, "PS4 jailbreak bridge", self.attr(C_MUTED, curses.A_BOLD))
            ready = self.readiness()
            self.put(2, 3, ready, self.attr(C_MUTED))
        else:
            cmd = " ".join(self.job.action.command) if self.job else ""
            self.put(1, 3, f"$ slopvisor {cmd}", self.attr(C_MUTED))
            timing = self.job_timing()
            self.put(2, 3, timing, self.attr(C_MUTED))
        return 4

    def console_state(self) -> tuple[str, int]:
        if self.status_busy and not self.status_ready:
            return "SCANNING", self.attr(C_MUTED)
        if self.status.get("GoldHEN FTP 2121") == "open":
            return "JAILBROKEN", self.attr(C_ACCENT, curses.A_BOLD)
        if self.status_ready:
            return "NEEDS JAILBREAK", self.attr(C_WARN, curses.A_BOLD)
        return "NO CONSOLE", self.attr(C_ERROR, curses.A_BOLD)

    def readiness(self) -> str:
        paired = (self.config.parent / "credentials.json").is_file()
        items = [
            "settings ready" if self.config.is_file() else "settings missing",
            ("PIN reader ready" if shutil.which("tesseract")
             else "manual PIN only"),
            "payload ready" if PAYLOAD.is_file() else "payload missing",
            "computer paired" if paired else "pairing pending",
        ]
        return "  ·  ".join(items)

    def draw_home(self, h: int, w: int) -> None:
        self.draw_header(w)
        top = 4
        body_h = h - top - 2
        left_w = max(32, min(38, w * 2 // 5))
        console_h = 7 if body_h >= 17 else 5
        gap = 1
        actions_h = body_h - console_h - gap
        if actions_h < 10:
            gap = 0
            actions_h = body_h - console_h

        # Console summary.
        self.box(top, 0, console_h, left_w, "Console", self.attr(C_HEADER))
        host = self.status.get("configured") or self.status.get("discovered")
        if not host and self.host:
            host = self.host
        firmware = self.status.get("firmware", "")
        firmware = firmware.split(" (", 1)[0] if firmware else "unknown"
        goldhen_state = self.status.get("GoldHEN FTP 2121", "unknown")
        goldhen = {"open": "running", "closed": "not running"}.get(
            goldhen_state, goldhen_state)
        kit_state = self.status.get("slopkit 9103", "unknown")
        kit_state = kit_state.split(" ", 1)[0] if kit_state else "unknown"
        kit = {"up": "running", "down": "not running"}.get(kit_state, kit_state)
        rows = [
            ("Host", host or ("checking…" if self.status_busy else "not found")),
            ("Firmware", firmware),
            ("GoldHEN", goldhen),
            ("Slopkit", kit),
            ("Computer", "paired" if (self.config.parent /
                                       "credentials.json").is_file()
                          else "not paired"),
        ]
        if console_h == 5:
            rows = rows[:3]
        for i, (label, value) in enumerate(rows):
            y = top + 1 + i
            if y >= top + console_h - 1:
                break
            self.put(y, 2, f"{label:<10}", self.attr(C_MUTED))
            color = 0
            if label == "GoldHEN":
                color = self.attr(C_ACCENT if value == "running" else C_ERROR)
            elif label == "Slopkit":
                color = self.attr(C_ACCENT if value == "running" else C_MUTED)
            elif label == "Computer":
                color = self.attr(C_ACCENT if value == "paired" else C_WARN)
            self.put(y, 13, value[: max(0, left_w - 15)], color)

        # Action list, scrolled around the selection on short terminals.
        ay = top + console_h + gap
        inner = max(1, actions_h - 2)
        first = 0
        if len(ACTIONS) > inner:
            first = max(0, min(self.selected - inner // 2,
                               len(ACTIONS) - inner))
        shown = min(inner, len(ACTIONS) - first)
        list_title = "Actions"
        if shown < len(ACTIONS):
            list_title = f"Actions {first + 1}-{first + shown}/{len(ACTIONS)}"
        self.box(ay, 0, actions_h, left_w, list_title, self.attr(C_HEADER))
        for offset, action in enumerate(ACTIONS[first:first + inner]):
            i = first + offset
            y = ay + 1 + offset
            if i == self.selected:
                self.fill(y, 1, 1, left_w - 2, self.attr(C_SELECT, curses.A_BOLD))
                self.put(y, 2, f"{self.g['sel']} {action.label}",
                         self.attr(C_SELECT, curses.A_BOLD))
            else:
                self.put(y, 2, f"  {action.label}", 0)
        # Detail panel.
        dx = left_w + 1
        dw = w - dx
        self.box(top, dx, body_h, dw, ACTIONS[self.selected].label,
                 self.attr(C_HEADER))
        inner_x = dx + 3
        inner_w = max(10, dw - 6)
        y = top + 2
        self.put(y, inner_x, ACTIONS[self.selected].label.upper(),
                 self.attr(C_ACCENT, curses.A_BOLD))
        y += 2
        y = self.wrap(y, inner_x, inner_w,
                      ACTIONS[self.selected].summary, 0, max_rows=4)
        y += 1
        steps = ACTIONS[self.selected].steps
        if steps:
            self.put(y, inner_x, "WHAT IT DOES", self.attr(C_MUTED, curses.A_BOLD))
            y += 1
            for step in steps:
                if y >= top + body_h - 3:
                    break
                self.put(y, inner_x, f"{self.g['bullet']} ", self.attr(C_ACCENT))
                y = self.wrap(y, inner_x + 2, inner_w - 2, step, 0, max_rows=2)
        if y < top + body_h - 3:
            self.put(y + 1, inner_x, "ENTER TO RUN",
                     self.attr(C_ACCENT, curses.A_BOLD))
        if self.notice:
            self.put(top + body_h - 2, inner_x, self.notice[:inner_w],
                     self.attr(C_WARN, curses.A_BOLD))
        # Bottom hint. On narrow terminals the status would collide with the
        # key help, so drop it instead of printing run-together text.
        updated = self.status_age()
        footer = HOME_FOOTER.format(arrow=self.g["arrow"])
        self.put(h - 2, 2, footer, self.attr(C_MUTED))
        if updated and w - len(updated) - 3 > len(footer) + 5:
            self.put(h - 2, w - len(updated) - 3, updated,
                     self.attr(C_MUTED))

    def status_age(self) -> str:
        if self.status_busy:
            return "checking console…"
        if not self.status_at:
            return ""
        if self.status_error:
            return self.status_error[:34]
        age = max(0, int(time.monotonic() - self.status_at))
        if age < 2:
            return "just updated"
        return f"updated {age}s ago"

    def job_timing(self) -> str:
        if not self.job:
            return ""
        end = self.job.ended if self.job.ended is not None else time.monotonic()
        elapsed = max(0, int(end - self.job.started))
        if self.job.running:
            return f"running · {elapsed // 60:02d}:{elapsed % 60:02d}"
        return f"finished in {elapsed}s · exit {self.job.exit_code}"

    def draw_run(self, h: int, w: int) -> None:
        if not self.job:
            self.screen = "home"
            self.draw_home(h, w)
            return
        running = self.job.running
        state = "RUNNING" if running else "DONE"
        color = C_ACCENT if running else (
            C_ACCENT if self.job.exit_code == 0 else C_ERROR)
        self.draw_header(w, self.job.action.label, state, self.attr(color, curses.A_BOLD))
        log_y = 4
        log_h = h - log_y - 2
        self.box(log_y, 0, log_h, w, "Activity", self.attr(C_HEADER))
        visible = max(1, log_h - 2)
        lines = list(self.job.lines)
        max_scroll = max(0, len(lines) - visible)
        self.scroll = min(self.scroll, max_scroll)
        start = max(0, len(lines) - visible - self.scroll)
        shown = lines[start:start + visible]
        for i, (stamp, text) in enumerate(shown):
            y = log_y + 1 + i
            if y >= log_y + log_h - 1:
                break
            self.put(y, 2, stamp, self.attr(C_MUTED))
            attr = 0
            lower = text.lower()
            if ("error" in lower or "failed" in lower or "refused" in lower
                    or lower.startswith("!")):
                attr = self.attr(C_ERROR)
            elif ("warning" in lower or "skipped" in lower or "not found" in lower
                  or "closed" in lower):
                attr = self.attr(C_WARN)
            elif ("ready" in lower or "complete" in lower or "success" in lower
                  or "is up" in lower or "open" in lower):
                attr = self.attr(C_ACCENT)
            self.put(y, 11, text[: max(0, w - 14)], attr)
        if not shown:
            note = ("starting…" if running else "no output")
            self.put(log_y + 1, 2, note, self.attr(C_MUTED))
        if self.scroll:
            self.put(log_y + log_h - 1, w - 18,
                     f"↑ {self.scroll} lines", self.attr(C_WARN))
        if running:
            footer = RUN_FOOTER.format(arrow=self.g["arrow"])
            self.put(h - 2, 2, footer, self.attr(C_MUTED))
        elif self.job.exit_code == 0 and self.job.action.next_step:
            next_label = self.job.action.next_action or "the next step"
            line = (f"NEXT  Press Enter to run {next_label}"
                    "    Esc back")
            self.put(h - 2, 2, line, self.attr(C_ACCENT, curses.A_BOLD))
        else:
            self.put(h - 2, 2, DONE_FOOTER, self.attr(C_MUTED))

    def draw_pin(self, h: int, w: int) -> None:
        ph, pw = 11, min(58, w - 4)
        y = max(1, (h - ph) // 2)
        x = max(1, (w - pw) // 2)
        self.fill(y, x, ph, pw, self.attr(C_PIN))
        self.box(y, x, ph, pw, "Add Device PIN", self.attr(C_PIN, curses.A_BOLD))
        self.put(y + 2, x + 3, "Enter the 8-digit code shown on the PS4.",
                 self.attr(C_PIN, curses.A_BOLD))
        self.put(y + 3, x + 3, "Settings > Mobile App Connection Settings", 0)
        self.put(y + 4, x + 3, "> Add Device", 0)
        if self.pin_buf:
            code = " ".join(self.pin_buf[i:i + 4] for i in range(0, 8, 4))
        else:
            code = "________"
        self.put(y + 5, x + 3, f"  {code:<20}", self.attr(C_PIN, curses.A_BOLD))
        self.put(y + 8, x + 3, "Enter submit    Esc skip    Backspace edit",
                 0)

    def draw_confirm(self, h: int, w: int) -> None:
        ph, pw = 9, min(62, w - 4)
        y = max(1, (h - ph) // 2)
        x = max(1, (w - pw) // 2)
        self.fill(y, x, ph, pw)
        self.box(y, x, ph, pw, "Confirm", self.attr(C_WARN, curses.A_BOLD))
        if self.confirm == "replace_watcher":
            label = self.pending_action.label if self.pending_action else "setup"
            title = "A watcher is already running."
            note = f"Stop it and run {label}?"
            hint = "y stop and run    n / Esc cancel"
        elif self.confirm == "quit":
            title = "Stop the running job and quit?"
            note = "The console automation will be terminated."
            hint = "y stop    n / Esc keep running"
        else:
            title = f"Stop {self.job.action.label if self.job else 'the job'}?"
            note = "The child process and console commands stop."
            hint = "y stop    n / Esc keep running"
        self.put(y + 2, x + 3, title[:pw - 6], self.attr(C_WARN, curses.A_BOLD))
        self.put(y + 3, x + 3, note[:pw - 6], 0)
        self.put(y + 6, x + 3, hint, self.attr(C_MUTED))

    # ---------------------------------------------------------------- actions

    def request_action(self, action: Action) -> None:
        """Start an action, handling an existing watcher or busy port first."""
        if action.quit:
            self.alive = False
            return
        if action.needs_server and local_port_open(HOST_PAGE_PORT):
            pid = watcher_pid(HOST_PAGE_PORT)
            if pid is not None:
                if action.command == ("watch",):
                    self.notice = (
                        f"Auto-jailbreak is already running (PID {pid}). "
                        "Leave it running in the background."
                    )
                    return
                self.pending_action = action
                self.pending_watcher_pid = pid
                self.confirm = "replace_watcher"
                return
            self.notice = (
                f"Port {HOST_PAGE_PORT} is already in use by another program. "
                "Stop that program, then try again."
            )
            return
        self.start_job(action)

    def start_job(self, action: Action) -> None:
        if action.quit:
            self.alive = False
            return
        self.notice = None
        argv = build_command(self.config, self.host, action.command)
        try:
            self.job = Job(action, argv)
        except OSError as err:
            self.notice = f"could not start: {err}"
            return
        self.job.lines.append((time.strftime("%H:%M:%S"),
                               f"$ slopvisor {' '.join(action.command)}"))
        self.screen = "run"
        self.scroll = 0
        self.pin_mode = False
        self.pin_buf = ""
        threading.Thread(target=self._read_job, args=(self.job,),
                         daemon=True).start()

    def _read_job(self, job: Job) -> None:
        assert job.proc.stdout is not None
        buf = ""
        while True:
            ch = job.proc.stdout.read(1)
            if not ch:
                break
            if ch == "\r":
                ch = "\n"
            buf += ch
            if ch == "\n":
                line = strip_ansi(buf.rstrip("\r\n"))
                buf = ""
                if line:
                    self.events.put(("line", line, job))
            elif is_pin_prompt(buf):
                line = strip_ansi(buf)
                buf = ""
                self.events.put(("line", line, job))
                self.events.put(("pin", job))
        if buf:
            self.events.put(("line", strip_ansi(buf), job))
        code = job.proc.wait()
        job.running = False
        job.exit_code = code
        job.ended = time.monotonic()
        try:
            if job.proc.stdin:
                job.proc.stdin.close()
            if job.proc.stdout:
                job.proc.stdout.close()
        except OSError:
            pass
        self.events.put(("exit", code, job))

    def stop_job(self) -> None:
        if self.job and self.job.running:
            self.job.lines.append((time.strftime("%H:%M:%S"),
                                   "stopping the job…"))
            self.job.stop()

    def refresh_status(self) -> None:
        if self.status_busy:
            return
        self.status_busy = True
        threading.Thread(target=self._status_worker, daemon=True).start()

    def _status_worker(self) -> None:
        argv = build_command(self.config, self.host, ("status",))
        try:
            proc = subprocess.run(
                argv, cwd=str(ROOT), capture_output=True, text=True,
                stdin=subprocess.DEVNULL, timeout=30,
                env={**os.environ, "NO_COLOR": "1", "TERM": "dumb"},
            )
            text = strip_ansi((proc.stdout or "") + (proc.stderr or ""))
            self.events.put(("status", text, proc.returncode))
        except Exception as err:  # noqa: BLE001 - surface any failure in the UI
            self.events.put(("status", "", str(err)))

    def drain_events(self) -> None:
        while True:
            try:
                event = self.events.get_nowait()
            except queue.Empty:
                return
            kind = event[0]
            if kind == "line":
                if self.job is event[2]:
                    text = re.sub(r"^\d{2}:\d{2}:\d{2}\s+", "", event[1], 1)
                    self.job.lines.append((time.strftime("%H:%M:%S"), text))
            elif kind == "pin":
                if self.job is event[1] and self.job.running:
                    self.pin_mode = True
                    self.pin_buf = ""
            elif kind == "exit":
                if self.job is not event[2]:
                    continue
                self.job.running = False
                self.job.ended = time.monotonic()
                self.job.exit_code = int(event[1])
                self.job.lines.append(
                    (time.strftime("%H:%M:%S"),
                     f"finished · exit {self.job.exit_code}"))
                self.pin_mode = False
                self.scroll = 0
                if self.job.exit_code == 0 and self.job.action.next_step:
                    self.notice = "Setup complete. " + self.job.action.next_step
            elif kind == "status":
                text, code = event[1], event[2]
                self.status_busy = False
                self.status_at = time.monotonic()
                if code == 0:
                    self.status = parse_status(text)
                    self.status_ready = True
                    self.status_error = ""
                else:
                    self.status_error = text.strip().splitlines()[-1] if text.strip() else f"exit {code}"
                    self.status_ready = False

    # ---------------------------------------------------------------- input

    def handle(self, ch: int) -> None:
        if self.confirm:
            if self.confirm == "replace_watcher":
                action = self.pending_action
                pid = self.pending_watcher_pid
                self.confirm = None
                self.pending_action = None
                self.pending_watcher_pid = None
                if ch in (ord("y"), ord("Y")) and action and pid:
                    if stop_watcher(pid, HOST_PAGE_PORT):
                        self.start_job(action)
                    else:
                        self.notice = (
                            "Could not stop the watcher. Stop it from another "
                            "terminal and try again."
                        )
                return
            if ch in (ord("y"), ord("Y")):
                self.stop_job()
                self.confirm = None
                if self.pending_quit:
                    self.alive = False
                elif self.job:
                    self.screen = "home"
            elif ch in (ord("n"), ord("N"), 27):
                self.confirm = None
                self.pending_quit = False
            return
        if self.pin_mode:
            self.handle_pin(ch)
            return
        if self.screen == "home":
            self.handle_home(ch)
        else:
            self.handle_run(ch)

    def handle_home(self, ch: int) -> None:
        if ch in (curses.KEY_UP, ord("k")):
            self.selected = (self.selected - 1) % len(ACTIONS)
        elif ch in (curses.KEY_DOWN, ord("j")):
            self.selected = (self.selected + 1) % len(ACTIONS)
        elif ch in (10, 13, curses.KEY_ENTER):
            action = ACTIONS[self.selected]
            if action.quit:
                self.alive = False
            elif self.job and self.job.running:
                # A stopped job is still winding down. Do not start a second
                # child and mix its output into the old activity buffer.
                try:
                    curses.beep()
                except curses.error:
                    pass
            else:
                self.request_action(action)
        elif ch in (ord("r"), ord("R")):
            self.refresh_status()
        elif ch in (ord("q"), ord("Q"), 27):
            self.alive = False

    def handle_run(self, ch: int) -> None:
        if ch in (curses.KEY_UP, ord("k")) and self.job:
            self.scroll = min(self.scroll + 1, max(0, len(self.job.lines) - 1))
        elif ch in (curses.KEY_DOWN, ord("j")):
            self.scroll = max(0, self.scroll - 1)
        elif ch in (curses.KEY_END, ord("g")):
            self.scroll = 0
        elif ch == 27:  # Esc
            if self.job and self.job.running:
                self.confirm = "stop"
            else:
                self.screen = "home"
                self.refresh_status()
        elif ch in (ord("x"), ord("X")):
            if self.job and self.job.running:
                self.confirm = "stop"
        elif ch in (ord("q"), ord("Q")):
            if self.job and self.job.running:
                self.confirm = "quit"
                self.pending_quit = True
            else:
                self.alive = False
        elif ch in (10, 13, curses.KEY_ENTER):
            if self.job and not self.job.running:
                target = self.job.action
                if self.job.exit_code == 0 and self.job.action.next_action:
                    target = next((a for a in ACTIONS
                                   if a.label == self.job.action.next_action),
                                  target)
                self.request_action(target)

    def handle_pin(self, ch: int) -> None:
        if ch in (curses.KEY_BACKSPACE, 8, 127):
            self.pin_buf = self.pin_buf[:-1]
        elif ch in (10, 13, curses.KEY_ENTER):
            if len(self.pin_buf) == 8 and self.job and self.job.send_pin(self.pin_buf):
                self.job.lines.append((time.strftime("%H:%M:%S"),
                                       "PIN sent to the child process"))
                self.pin_mode = False
                self.pin_buf = ""
            else:
                try:
                    curses.beep()
                except curses.error:
                    pass
        elif ch == 27:
            if self.job:
                self.job.skip_pin()
                self.job.lines.append((time.strftime("%H:%M:%S"),
                                       "PIN skipped"))
            self.pin_mode = False
            self.pin_buf = ""
        elif ord("0") <= ch <= ord("9") and len(self.pin_buf) < 8:
            self.pin_buf += chr(ch)

    # ---------------------------------------------------------------- loop

    def run(self) -> int:
        try:
            curses.curs_set(0)
        except curses.error:
            pass
        self.scr.keypad(True)
        self.scr.timeout(120)
        self.refresh_status()
        try:
            while self.alive:
                self.drain_events()
                if (self.screen == "home" and not self.status_busy
                        and time.monotonic() - self.status_at > 4.0):
                    self.refresh_status()
                now = time.monotonic()
                if now - self._last_draw >= 0.1:
                    self.draw()
                    self._last_draw = now
                try:
                    ch = self.scr.getch()
                except curses.error:
                    ch = -1
                if ch != -1:
                    self.handle(ch)
        finally:
            if self.job and self.job.running:
                self.job.stop()
        return 0


def run_tui(config: str | Path | None = None,
            host: str | None = None) -> int:
    """Run the dashboard. Returns a shell-style exit code."""
    if not (sys.stdin.isatty() and sys.stdout.isatty()):
        print("slopvisor tui: needs an interactive terminal.\n"
              "Use `python3 slopvisor.py --help` for the scriptable commands.")
        return 2

    path = Path(config or os.environ.get("SLOPCHAIN_CONFIG") or DEFAULT_CONFIG)
    path = path.expanduser().resolve()
    try:
        notice = ensure_config(path)
    except OSError as err:
        print(f"slopvisor tui: could not create config: {err}")
        return 2

    try:
        locale.setlocale(locale.LC_ALL, "")
    except locale.Error:
        pass
    os.environ.setdefault("ESCDELAY", "25")
    try:
        return curses.wrapper(
            lambda scr: App(scr, path, host, notice=notice).run())
    except KeyboardInterrupt:
        return 130
    except curses.error as err:
        print(f"slopvisor tui: terminal setup failed: {err}")
        return 2
