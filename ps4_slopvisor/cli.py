"""Command line entry point: setup checks, direct control, and MCP serving."""

from __future__ import annotations

import argparse
import json
import os
import sys
from pathlib import Path

from . import __version__
from .client import ReloadError, SlopvisorError
from .console import Console, button_mask
from .discovery import discover_console


def _print(value, pretty: bool) -> None:
    if isinstance(value, str):
        print(value)
    else:
        print(json.dumps(value, indent=2 if pretty else None, sort_keys=True))


def _console(args) -> Console:
    env = dict(os.environ)
    if getattr(args, "host", None):
        env["PS4_HOST"] = args.host
    if getattr(args, "port", None):
        env["SLOPVISOR_PORT"] = str(args.port)
    if getattr(args, "ftp_port", None):
        env["PS4_FTP_PORT"] = str(args.ftp_port)
    return Console.from_env(env)


def cmd_doctor(args) -> int:
    checks = []
    info = None
    local_build = None
    code = 0
    try:
        console = _console(args)
        info = console.info()
        checks.append({"check": "service", "ok": True,
                       "detail": f"{info.get('build')} pid={info.get('pid')}"})
        local_build = info.get("local_payload_build")
        if local_build:
            matches = bool(info.get("build_matches_local"))
            checks.append({
                "check": "build", "ok": matches,
                "detail": (f"live {info.get('build')} matches local {local_build}"
                           if matches else
                           f"live {info.get('build')} != local {local_build}; "
                           "reboot or reload the console to activate it")})
            if not matches:
                code = 1
        caps = set(info.get("capabilities") or [])
        for cap in ("pad", "shot"):
            checks.append({"check": cap, "ok": cap in caps,
                           "detail": "supported" if cap in caps else
                                     "missing from payload; deploy slopvisor 0.2+"})
        if "pad" not in caps:
            code = 1
    except Exception as exc:
        checks.append({"check": "service", "ok": False, "detail": str(exc)})
        code = 1
    if info is not None:
        try:
            console = _console(args)
            images = console._images()
            checks.append({"check": "ftp", "ok": True,
                           "detail": f"{len(images)} screenshot(s) under "
                                     f"{console.config.screenshot_root}"})
        except Exception as exc:
            checks.append({"check": "ftp", "ok": False,
                           "detail": f"{exc} (screenshots need FTP on port {args.ftp_port or 2121})"})
    payload = Path(__file__).resolve().parent.parent / "payload" / "slopvisor.elf"
    payload_ok = payload.is_file()
    checks.append({"check": "payload", "ok": payload_ok,
                   "detail": (f"{payload} ({local_build})" if payload_ok and local_build
                              else str(payload) if payload_ok else "missing prebuilt payload")})
    if args.json:
        _print({"ok": code == 0, "live_build": (info or {}).get("build"),
                "local_build": local_build, "checks": checks}, True)
    else:
        for check in checks:
            print(f"[{'ok' if check['ok'] else '!!'}] {check['check']}: {check['detail']}")
        if info is None:
            if getattr(args, "host", None) or os.environ.get("PS4_HOST"):
                print("\nCheck that the console is on and slopvisor is listening.")
            else:
                print("\nSet PS4_HOST to the console address and run "
                      "`ps4-slopvisor doctor` again.")
        elif local_build and info.get("build_matches_local") is False:
            print("\nReboot the PS4 (or reload the payload) to activate the local build.")
    return code


def cmd_discover(args) -> int:
    found = discover_console(use_cache=False)
    if found is None:
        _print({"found": False}, args.pretty)
        return 1
    _print({"found": True, "host": found.host, "ping": found.ping,
            "ftp": found.ftp, "klog": found.klog}, args.pretty)
    return 0


def cmd_mcp(args) -> int:
    from .mcp import main as mcp_main
    return mcp_main()


def cmd_info(args) -> int:
    _print(_console(args).info(), args.pretty)
    return 0


def cmd_reload(args) -> int:
    try:
        result = _console(args).reload(
            args.payload, allow_9090=args.allow_9090,
            loader_port=args.loader_port, timeout_seconds=args.timeout)
    except ReloadError as exc:
        if exc.result:
            _print(exc.result, args.pretty)
        print(f"ps4-slopvisor: {exc}", file=sys.stderr)
        return 1
    _print(result, args.pretty)
    return 0


def cmd_status(args) -> int:
    _print(_console(args).status(args.title_id), args.pretty)
    return 0


def cmd_launch(args) -> int:
    _print({"app_id": _console(args).launch(args.title_id, args.threaded)}, args.pretty)
    return 0


def cmd_kill(args) -> int:
    _print(_console(args).kill(args.title_id, args.app_id), args.pretty)
    return 0


def cmd_wait(args) -> int:
    _print(_console(args).wait(args.title_id, args.timeout), args.pretty)
    return 0


def cmd_install(args) -> int:
    _print(_console(args).install(args.package, args.remote, args.launch,
                                  args.wait, args.skip_upload), args.pretty)
    return 0


def cmd_uninstall(args) -> int:
    _print(_console(args).uninstall(args.title_id), args.pretty)
    return 0


def cmd_upload(args) -> int:
    _print(_console(args).upload(args.local, args.remote), args.pretty)
    return 0


def cmd_logs(args) -> int:
    for line in _console(args).logs(args.lines):
        print(line)
    return 0


def cmd_pad(args) -> int:
    console = _console(args)
    if args.pad_command == "connect":
        result = console.pad_connect(args.user, not args.no_assign)
    elif args.pad_command == "disconnect":
        result = console.pad_disconnect()
    elif args.pad_command == "status":
        result = console.pad_status()
    elif args.pad_command == "neutral":
        result = console.pad_neutral()
    elif args.pad_command == "tap":
        result = console.pad_tap(args.buttons, args.duration)
    elif args.pad_command == "run":
        state = {}
        if args.buttons is not None:
            state = console.pad_set(args.buttons, args.lx, args.ly, args.rx, args.ry,
                                    args.l2, args.r2)
        console.pad_run(args.duration)
        result = {**state, "duration_ms": args.duration}
    else:
        result = console.pad_set(args.buttons or "none", args.lx, args.ly, args.rx,
                                 args.ry, args.l2, args.r2)
    _print(result, args.pretty)
    return 0


def cmd_shot(args) -> int:
    console = _console(args)
    target = args.out
    if target and Path(target).is_dir():
        target = None
    shot = console.screenshot(target)
    result = {"path": shot.path, "bytes": len(shot.data), "mime": shot.mime}
    if target:
        result["saved_to"] = str(Path(target).expanduser().resolve())
    _print(result, args.pretty)
    return 0


def cmd_sequence(args) -> int:
    raw = sys.stdin.read() if args.file == "-" else Path(args.file).read_text()
    data = json.loads(raw)
    steps = data.get("steps") if isinstance(data, dict) else data
    if not isinstance(steps, list):
        raise SlopvisorError("sequence file must be a list or {\"steps\": [...]}")
    console = _console(args)
    from .mcp import _run_sequence
    result = _run_sequence(console, {"steps": steps})
    for item in result.get("content", []):
        if item.get("type") == "text":
            print(item["text"])
    return 1 if result.get("isError") else 0


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="ps4-slopvisor",
        description="Control an exploited PS4 from the command line or expose it as MCP.")
    parser.add_argument("--version", action="version", version=__version__)
    parser.add_argument("--host", help="console address (or PS4_HOST)")
    parser.add_argument("--port", type=int, help="service port (or SLOPVISOR_PORT)")
    parser.add_argument("--ftp-port", type=int, help="GoldHEN FTP port (default 2121)")
    parser.add_argument("--pretty", action="store_true", help="indent JSON output")
    sub = parser.add_subparsers(dest="command", required=True)

    doctor = sub.add_parser("doctor", help="check service, capabilities and FTP")
    doctor.add_argument("--json", action="store_true")
    doctor.set_defaults(func=cmd_doctor)

    sub.add_parser("discover", help="scan the local /24 for the console").set_defaults(
        func=cmd_discover)
    sub.add_parser("mcp", help="serve MCP over stdio").set_defaults(func=cmd_mcp)
    sub.add_parser("info", help="ping and capabilities").set_defaults(func=cmd_info)

    reload = sub.add_parser(
        "reload", help="preflight or activate a payload without rebooting")
    reload.add_argument("--payload", help="local ELF (default: payload/slopvisor.elf)")
    reload.add_argument(
        "--allow-9090", action="store_true",
        help="send the verified ELF to GoldHEN's 9090 loader after a clean thread exit; "
             "without this flag the command only performs read-only preflight")
    reload.add_argument("--loader-port", type=int, default=9090)
    reload.add_argument("--timeout", type=float, default=20,
                        help="seconds to wait for the new build on 9103")
    reload.set_defaults(func=cmd_reload)

    status = sub.add_parser("status")
    status.add_argument("title_id")
    status.set_defaults(func=cmd_status)

    launch = sub.add_parser("launch")
    launch.add_argument("title_id")
    launch.add_argument("--threaded", action="store_true")
    launch.set_defaults(func=cmd_launch)

    kill = sub.add_parser("kill")
    kill.add_argument("title_id", nargs="?")
    kill.add_argument("--id", dest="app_id", type=int)
    kill.set_defaults(func=cmd_kill)

    wait = sub.add_parser("wait")
    wait.add_argument("title_id")
    wait.add_argument("--timeout", type=float, default=60)
    wait.set_defaults(func=cmd_wait)

    install = sub.add_parser("install")
    install.add_argument("package")
    install.add_argument("--remote")
    install.add_argument("--launch", nargs="?", const=True,
                         help="launch after install; optionally a title id")
    install.add_argument("--wait", type=float, default=0)
    install.add_argument("--skip-upload", action="store_true")
    install.set_defaults(func=cmd_install)

    uninstall = sub.add_parser("uninstall")
    uninstall.add_argument("title_id")
    uninstall.set_defaults(func=cmd_uninstall)

    upload = sub.add_parser("upload")
    upload.add_argument("local")
    upload.add_argument("remote")
    upload.set_defaults(func=cmd_upload)

    logs = sub.add_parser("logs")
    logs.add_argument("-n", "--lines", type=int, default=100)
    logs.set_defaults(func=cmd_logs)

    pad = sub.add_parser("pad", help="virtual controller")
    pad_sub = pad.add_subparsers(dest="pad_command", required=True)
    connect = pad_sub.add_parser("connect")
    connect.add_argument("--user", type=int, default=1)
    connect.add_argument("--no-assign", action="store_true")
    connect.set_defaults(func=cmd_pad)
    pad_sub.add_parser("disconnect").set_defaults(func=cmd_pad)
    pad_sub.add_parser("status").set_defaults(func=cmd_pad)
    pad_sub.add_parser("neutral").set_defaults(func=cmd_pad)
    tap = pad_sub.add_parser("tap")
    tap.add_argument("buttons")
    tap.add_argument("--duration", type=int, default=150)
    tap.set_defaults(func=cmd_pad)
    for name in ("set", "run"):
        node = pad_sub.add_parser(name)
        if name == "set":
            node.add_argument("buttons", nargs="?", default="none")
        else:
            node.add_argument("buttons", nargs="?")
            node.add_argument("--duration", type=int, required=True)
        node.add_argument("--lx", type=int, default=128)
        node.add_argument("--ly", type=int, default=128)
        node.add_argument("--rx", type=int, default=128)
        node.add_argument("--ry", type=int, default=128)
        node.add_argument("--l2", type=int, default=0)
        node.add_argument("--r2", type=int, default=0)
        node.set_defaults(func=cmd_pad)

    shot = sub.add_parser("shot", help="take and optionally save a screenshot")
    shot.add_argument("-o", "--out", help="local PNG path")
    shot.set_defaults(func=cmd_shot)

    sequence = sub.add_parser("sequence", help="run JSON tool steps in one batch")
    sequence.add_argument("file", help="JSON file or - for stdin")
    sequence.set_defaults(func=cmd_sequence)
    return parser


def main(argv: list[str] | None = None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    try:
        return int(args.func(args) or 0)
    except (SlopvisorError, OSError, ValueError) as exc:
        print(f"ps4-slopvisor: {exc}", file=sys.stderr)
        return 1
