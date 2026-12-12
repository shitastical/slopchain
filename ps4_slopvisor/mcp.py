#!/usr/bin/env python3
"""Dependency-free MCP server for ps4-slopvisor.

Run directly (``python3 ps4_slopvisor/mcp.py``) or through the installed
``ps4-slopvisor mcp`` command. Protocol messages go to stdout; diagnostics go
to stderr, because stdout is the JSON-RPC channel.
"""

from __future__ import annotations

import base64
import json
import os
import sys
import traceback
from pathlib import Path
from typing import Any

try:
    from .console import Console, button_mask
    from .client import ReloadError, SlopvisorError
except ImportError:  # direct script execution
    sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
    from ps4_slopvisor.console import Console, button_mask
    from ps4_slopvisor.client import ReloadError, SlopvisorError

SERVER_NAME = "ps4-slopvisor"


def _server_build() -> str:
    try:
        value = (Path(__file__).resolve().parent.parent / "payload" / "BUILD").read_text().strip()
    except OSError:
        return "b00000"
    return f"b{int(value):05d}" if value.isdigit() else "b00000"


SERVER_VERSION = _server_build()
LATEST_PROTOCOL = "2024-11-05"


def _schema(properties: dict, required: list[str] | None = None) -> dict:
    return {"type": "object", "properties": properties,
            "required": required or [], "additionalProperties": False}


TOOLS: list[dict[str, Any]] = [
    {
        "name": "slopvisor_console_info",
        "description": "Check that the console service is reachable and report its profile. A shared session reports reachability and profile only; owner diagnostics stay local. Use this first.",
        "inputSchema": _schema({}),
    },
    {
        "name": "slopvisor_app_launch",
        "description": "Launch an installed PS4 application by title id (for example CUSA12345).",
        "inputSchema": _schema({
            "title_id": {"type": "string", "description": "9-character title id"},
        }, ["title_id"]),
    },
    {
        "name": "slopvisor_app_kill",
        "description": "Kill a running PS4 application by title id or app id.",
        "inputSchema": _schema({
            "title_id": {"type": "string"},
            "app_id": {"type": "integer"},
        }),
    },
    {
        "name": "slopvisor_app_status",
        "description": "Report whether a title is running, its app id and uptime.",
        "inputSchema": _schema({"title_id": {"type": "string"}}, ["title_id"]),
    },
    {
        "name": "slopvisor_app_wait",
        "description": "Wait for a title to exit, crash, stall, or for the timeout. Bounded to 5 minutes.",
        "inputSchema": _schema({
            "title_id": {"type": "string"},
            "timeout_seconds": {"type": "number", "default": 60, "minimum": 1, "maximum": 300},
        }, ["title_id"]),
    },
    {
        "name": "slopvisor_bgft_probe",
        "description": "Load and initialize the BGFT install service without touching any title, and report whether a storage install is possible. Run this before a large install: it separates an init failure from an install failure.",
        "inputSchema": _schema({}),
    },
    {
        "name": "slopvisor_package_install",
        "description": "Upload a .pkg over FTP and install it. Optionally launch the installed title and wait. One call for the whole install workflow.",
        "inputSchema": _schema({
            "local_path": {"type": "string", "description": "Path to the .pkg on this machine"},
            "remote_path": {"type": "string", "description": "Console path; defaults to /data/pkg/<filename>"},
            "launch": {"type": ["boolean", "string"],
                       "description": "true to launch the installed title, or a title id string"},
            "wait_seconds": {"type": "number", "default": 0, "minimum": 0, "maximum": 300},
            "skip_upload": {"type": "boolean", "default": False,
                            "description": "Skip upload when remote_path is already present"},
        }, ["local_path"]),
    },
    {
        "name": "slopvisor_package_uninstall",
        "description": "Uninstall an installed title by title id.",
        "inputSchema": _schema({"title_id": {"type": "string"}}, ["title_id"]),
    },
    {
        "name": "slopvisor_file_upload",
        "description": "Upload a local file to the console, using the service or GoldHEN FTP when 9103 is down, and verify the remote SHA-256.",
        "inputSchema": _schema({
            "local_path": {"type": "string"},
            "remote_path": {"type": "string", "description": "Absolute console path"},
        }, ["local_path", "remote_path"]),
    },
    {
        "name": "slopvisor_service_log",
        "description": "Read the slopvisor service's in-memory log, including launch, install, pad and screenshot events.",
        "inputSchema": _schema({
            "lines": {"type": "integer", "default": 100, "minimum": 1, "maximum": 256},
        }),
    },
    {
        "name": "slopvisor_kernel_log",
        "description": "Read the console kernel/system log from GoldHEN's klog stream (default port 3232). Use for boot and loader errors, crashes, and system messages. Set capture_seconds to keep the socket open across a launch: the app crash lines (SIGSYS, App Crash, coredump path) arrive after the app has already been killed. GoldHEN allows one klog reader at a time.",
        "inputSchema": _schema({
            "max_bytes": {"type": "integer", "default": 65536, "minimum": 1024,
                          "maximum": 1048576},
            "timeout_seconds": {"type": "number", "default": 2, "minimum": 0.2,
                                "maximum": 10},
            "capture_seconds": {"type": "number", "default": 0, "minimum": 0,
                                "maximum": 120},
        }),
    },
    {
        "name": "slopvisor_file_list",
        "description": "List a console directory over GoldHEN FTP. Use this to find app logs, configs, install files, or homebrew data.",
        "inputSchema": _schema({
            "remote_path": {"type": "string", "default": "/data"},
            "limit": {"type": "integer", "default": 500, "minimum": 1, "maximum": 5000},
        }),
    },
    {
        "name": "slopvisor_file_download",
        "description": "Download any readable console file over FTP. Text logs and configs are returned inline (up to 64 KiB); pass save_to for binary files or anything large, which defaults max_bytes to 16 MiB. For app logs, point remote_path at the app's log file.",
        "inputSchema": _schema({
            "remote_path": {"type": "string", "description": "Absolute console path"},
            "save_to": {"type": "string", "description": "Optional local file or directory"},
            "max_bytes": {"type": "integer", "minimum": 1, "maximum": 16777216,
                          "description": "Transfer cap; defaults to 16 MiB with save_to, 1 MiB inline"},
        }, ["remote_path"]),
    },
    {
        "name": "slopvisor_directory_create",
        "description": "Create a console directory and any missing parents over FTP. Absolute paths only; /data/acnh is protected.",
        "inputSchema": _schema({
            "remote_path": {"type": "string", "description": "Absolute console directory"},
        }, ["remote_path"]),
    },
    {
        "name": "slopvisor_file_move",
        "description": "Rename or move a console file/directory over FTP. Absolute paths only; /data/acnh is protected.",
        "inputSchema": _schema({
            "source": {"type": "string"},
            "destination": {"type": "string"},
        }, ["source", "destination"]),
    },
    {
        "name": "slopvisor_directory_remove",
        "description": "Remove one empty console directory over FTP. Absolute path only, /data/acnh is protected, and confirm must be true.",
        "inputSchema": _schema({
            "remote_path": {"type": "string"},
            "confirm": {"type": "boolean", "description": "Must be true; the call is rejected otherwise"},
        }, ["remote_path", "confirm"]),
    },
    {
        "name": "slopvisor_file_delete",
        "description": "Delete one file (not a directory) over FTP. Absolute path only, /data/acnh is protected, and confirm must be true. Use slopvisor_file_list first.",
        "inputSchema": _schema({
            "remote_path": {"type": "string"},
            "confirm": {"type": "boolean", "description": "Must be true; the call is rejected otherwise"},
        }, ["remote_path", "confirm"]),
    },
    {
        "name": "slopvisor_controller_connect",
        "description": "Attach a Sony virtual DualShock 4. The PS4 shows 'Who's using this controller?'; by default this waits for the prompt, then taps Cross to accept the focused profile. With several profiles, choose the intended user on the console. user_id is the VDA user passed to AddDevice (normally 1), not the PS4 profile. The payload recovers the handle from klog.",
        "inputSchema": _schema({
            "user_id": {"type": "integer", "default": 1, "minimum": 0, "maximum": 15,
                       "description": "VDA user passed to AddDevice; normally 1. This is not the PS4 profile."},
            "assign": {"type": "boolean", "default": True,
                       "description": "Wait for the console prompt, then tap Cross to accept the focused profile."},
        }),
    },
    {
        "name": "slopvisor_controller_disconnect",
        "description": "Remove the virtual controller and free its device handle.",
        "inputSchema": _schema({}),
    },
    {
        "name": "slopvisor_controller_status",
        "description": "Report the virtual controller's handle, user and current button mask. A handle does not prove the console profile prompt was accepted; use slopvisor_controller_connect with assign=true or choose the profile on the console.",
        "inputSchema": _schema({}),
    },
    {
        "name": "slopvisor_controller_tap",
        "description": "Press a button or chord for a bounded time. Button names: cross, circle, square, triangle, up, down, left, right, l1, r1, l2, r2, l3, r3, options, share, ps, touchpad. Combine with '+' or use a hex mask.",
        "inputSchema": _schema({
            "buttons": {"type": "string", "default": "cross"},
            "duration_ms": {"type": "integer", "default": 150, "minimum": 20, "maximum": 10000},
        }, ["buttons"]),
    },
    {
        "name": "slopvisor_controller_set",
        "description": "Set the persistent virtual pad state. Use slopvisor_controller_run to keep sending it while the stick or button is held.",
        "inputSchema": _schema({
            "buttons": {"type": "string", "default": "none"},
            "left_stick_x": {"type": "integer", "default": 128, "minimum": 0, "maximum": 255},
            "left_stick_y": {"type": "integer", "default": 128, "minimum": 0, "maximum": 255},
            "right_stick_x": {"type": "integer", "default": 128, "minimum": 0, "maximum": 255},
            "right_stick_y": {"type": "integer", "default": 128, "minimum": 0, "maximum": 255},
            "l2": {"type": "integer", "default": 0, "minimum": 0, "maximum": 255},
            "r2": {"type": "integer", "default": 0, "minimum": 0, "maximum": 255},
        }),
    },
    {
        "name": "slopvisor_controller_run",
        "description": "Keep the current pad state (or a supplied state) active for a duration, sending at about 60 Hz. Use this to hold a direction or trigger in a game.",
        "inputSchema": _schema({
            "duration_ms": {"type": "integer", "minimum": 20, "maximum": 60000},
            "buttons": {"type": "string"},
            "left_stick_x": {"type": "integer", "minimum": 0, "maximum": 255},
            "left_stick_y": {"type": "integer", "minimum": 0, "maximum": 255},
            "right_stick_x": {"type": "integer", "minimum": 0, "maximum": 255},
            "right_stick_y": {"type": "integer", "minimum": 0, "maximum": 255},
            "l2": {"type": "integer", "minimum": 0, "maximum": 255},
            "r2": {"type": "integer", "minimum": 0, "maximum": 255},
        }, ["duration_ms"]),
    },
    {
        "name": "slopvisor_controller_neutral",
        "description": "Release every button and center both sticks.",
        "inputSchema": _schema({}),
    },
    {
        "name": "slopvisor_screenshot",
        "description": "Take a screenshot with the system SHARE shortcut and return it as an image. Taps SHARE for 150 ms (a short press; a long hold records video). Saves to save_to if supplied. The virtual pad must be attached and assigned first. Pass title_id when a game is in front: captures are filed under photo/NPXS20001/<title>/ or under NPXS20001 while the app has no capturable surface.",
        "inputSchema": _schema({
            "save_to": {"type": "string", "description": "Optional local PNG path or directory"},
            "title_id": {"type": "string", "description": "Title whose photo folder to scan, e.g. ACNH00001"},
        }),
    },
    {
        "name": "slopvisor_payload_boot",
        "description": "Cold-start a payload through GoldHEN's 9090 loader when 9103 is offline. Requires allow_9090=true after explicit user approval. It refuses to touch 9090 while another build is still serving, waits for the exact build to answer, then stages and verifies both disk copies. Use slopvisor_payload_reload for a live transactional handoff.",
        "inputSchema": _schema({
            "allow_9090": {"type": "boolean",
                            "description": "Must be true. Only set after the user explicitly approves sending the payload to port 9090."},
            "local_path": {"type": "string", "description": "Local ELF; defaults to payload/slopvisor.elf"},
            "loader_port": {"type": "integer", "default": 9090,
                            "minimum": 1, "maximum": 65535},
            "timeout_seconds": {"type": "number", "default": 30,
                                "minimum": 5, "maximum": 60},
        }, ["allow_9090"]),
    },
    {
        "name": "slopvisor_payload_reload",
        "description": "Transactionally hot-reload the payload without rebooting. With allow_9090=false this is a read-only preflight: it checks the local ELF, live build, and a verified last-good fallback, but uploads nothing and never contacts 9090. With allow_9090=true and explicit user approval, it activates the candidate in memory, waits for a token-tagged claim, sends COMMIT and PROMOTE, then stages and hash-verifies both disk copies. The old disk copies are not changed until the candidate answers. A candidate that never claims is rolled back to last-good automatically; a claimed but hung candidate is never overwritten and reports manual recovery. The live build must already have the RELOAD command; for the first activation use GoldHEN's payload menu or reboot.",
        "inputSchema": _schema({
            "allow_9090": {"type": "boolean",
                            "description": "Must be true. Only set after the user explicitly approves sending the payload to port 9090."},
            "local_path": {"type": "string", "description": "Local ELF; defaults to payload/slopvisor.elf"},
            "loader_port": {"type": "integer", "default": 9090,
                            "minimum": 1, "maximum": 65535},
            "timeout_seconds": {"type": "number", "default": 20,
                                "minimum": 5, "maximum": 60},
        }, ["allow_9090"]),
    },
    {
        "name": "slopvisor_sequence",
        "description": "Run up to 50 tool calls in one MCP round trip. Steps are {tool, arguments, stop_on_error}. Use this for fast launch/input/screenshot chains; nested sequences are rejected.",
        "inputSchema": _schema({
            "steps": {
                "type": "array", "minItems": 1, "maxItems": 50,
                "items": {
                    "type": "object",
                    "properties": {
                        "tool": {"type": "string"},
                        "arguments": {"type": "object"},
                        "stop_on_error": {"type": "boolean", "default": True},
                    },
                    "required": ["tool"],
                    "additionalProperties": False,
                },
            },
        }, ["steps"]),
    },
]


def _text(payload: Any, is_error: bool = False) -> dict:
    text = payload if isinstance(payload, str) else json.dumps(payload, indent=2, sort_keys=True)
    return {"content": [{"type": "text", "text": text}], "isError": is_error}


MAX_IMAGE_BYTES = 8 << 20
MAX_SEQUENCE_IMAGES = 8


def _shot_result(shot, include_path: bool = True) -> dict:
    if len(shot.data) > MAX_IMAGE_BYTES:
        raise SlopvisorError(
            f"screenshot is larger than the {MAX_IMAGE_BYTES}-byte response limit")
    meta = {"bytes": len(shot.data), "mime": shot.mime}
    if include_path:
        meta["path"] = shot.path
    return {"content": [
        {"type": "text", "text": json.dumps(meta, sort_keys=True)},
        {"type": "image", "data": base64.b64encode(shot.data).decode("ascii"),
         "mimeType": shot.mime},
    ], "isError": False}


def _state_args(args: dict) -> dict:
    allowed = ("buttons", "left_stick_x", "left_stick_y", "right_stick_x",
               "right_stick_y", "l2", "r2")
    return {key: args[key] for key in allowed if key in args}


TOOL_NAMES = {tool["name"] for tool in TOOLS}

# Tools backed by commands that the shared payload does not compile in. They are
# hidden from tools/list and refused at call time so a shared console cannot
# advertise an installer or a payload loader it will never be able to run.
PRIVATE_TOOL_NAMES = {
    "slopvisor_bgft_probe",
    "slopvisor_package_install",
    "slopvisor_package_uninstall",
    "slopvisor_payload_boot",
    "slopvisor_payload_reload",
    "slopvisor_file_upload",
    "slopvisor_file_download",
    "slopvisor_file_list",
    "slopvisor_file_move",
    "slopvisor_file_delete",
    "slopvisor_directory_create",
    "slopvisor_directory_remove",
    "slopvisor_service_log",
    "slopvisor_kernel_log",
}

# A cloud session executes tools in the control-plane process. Any tool that
# reads or writes a path on that host is a path-traversal and file-exfiltration
# primitive for the developer on the other end of the session.
CLOUD_HIDDEN_TOOL_NAMES = {
    "slopvisor_file_upload",
    "slopvisor_file_download",
    "slopvisor_file_list",
    "slopvisor_file_move",
    "slopvisor_file_delete",
    "slopvisor_directory_create",
    "slopvisor_directory_remove",
    "slopvisor_service_log",
    "slopvisor_kernel_log",
}

_KNOWN_PROFILE: str | None = None
if (os.environ.get("SLOPVISOR_PROFILE") or "").strip().lower() in ("full", "shared", "cloud"):
    _KNOWN_PROFILE = (os.environ.get("SLOPVISOR_PROFILE") or "").strip().lower()


def _profile(console: Console | None = None) -> str | None:
    """Return the connected payload's profile, or None when it is unknown.

    The payload is authoritative. The environment override exists for a cloud
    session that already knows which build it issued, so tools/list does not
    have to reach the console before the first request.
    """
    global _KNOWN_PROFILE
    override = getattr(console, "profile_override", None)
    if override in ("full", "shared", "cloud"):
        return override
    if _KNOWN_PROFILE in ("full", "shared", "cloud"):
        return _KNOWN_PROFILE
    if console is None:
        try:
            console = get_console()
        except Exception:
            return None
    try:
        value = str(console.info().get("profile") or "").strip().lower()
    except Exception:
        return None
    if value in ("full", "shared", "cloud"):
        _KNOWN_PROFILE = value
        return value
    return None


def visible_tools(console: Console | None = None) -> list[dict]:
    """The tool surface for the connected build and session type."""
    hidden = set()
    cloud = bool(getattr(console, "cloud_session", False))
    # A cloud caller is never the owner at the console, whatever profile the
    # developer row has. Keep install, reload, BGFT, file and log tools off the
    # remote surface even for a mistakenly provisioned full-profile session.
    if _profile(console) == "shared" or cloud:
        hidden |= PRIVATE_TOOL_NAMES
    if cloud:
        hidden |= CLOUD_HIDDEN_TOOL_NAMES
    if hidden:
        return [tool for tool in TOOLS if tool["name"] not in hidden]
    return TOOLS


def execute_tool(console: Console, name: str, arguments: dict | None = None) -> dict:
    """Execute one tool and always return an MCP content result, never an exception."""
    args = arguments or {}
    if not isinstance(args, dict):
        return _text("arguments must be an object", True)
    if not isinstance(name, str) or name not in TOOL_NAMES:
        return _text(f"unknown tool: {name}", True)
    if getattr(console, "cloud_session", False):
        if name in CLOUD_HIDDEN_TOOL_NAMES:
            return _text(f"{name} is not available in a cloud session", True)
        if name in ("slopvisor_file_download", "slopvisor_screenshot") and \
                args.get("save_to"):
            return _text("save_to is not available in a cloud session; "
                         "the result is returned inline", True)
    if name in PRIVATE_TOOL_NAMES and (
            getattr(console, "cloud_session", False) or _profile(console) == "shared"):
        return _text(f"{name} is not available on the shared build", True)
    try:
        if name == "slopvisor_console_info":
            return _text(console.info())
        if name == "slopvisor_app_launch":
            app_id = console.launch(str(args["title_id"]))
            return _text({"title_id": args["title_id"], "app_id": app_id, "running": True})
        if name == "slopvisor_app_kill":
            app_id = args.get("app_id")
            title = args.get("title_id")
            if app_id is None and not title:
                raise SlopvisorError("slopvisor_app_kill needs title_id or app_id")
            if app_id is not None and (
                    getattr(console, "cloud_session", False) or
                    _profile(console) == "shared"):
                return _text("killing by app_id is not available on the shared build; "
                             "pass title_id instead", True)
            return _text(console.kill(title, int(app_id) if app_id is not None else None))
        if name == "slopvisor_app_status":
            return _text(console.status(str(args["title_id"])))
        if name == "slopvisor_app_wait":
            return _text(console.wait(str(args["title_id"]),
                                      float(args.get("timeout_seconds", 60))))
        if name == "slopvisor_bgft_probe":
            return _text(console.bgft())
        if name == "slopvisor_package_install":
            local = Path(str(args["local_path"])).expanduser()
            launch_arg = args.get("launch")
            if launch_arg is False:
                launch_arg = None
            result = console.install(
                local, args.get("remote_path"), launch_arg,
                float(args.get("wait_seconds", 0)), bool(args.get("skip_upload", False)))
            return _text(result)
        if name == "slopvisor_package_uninstall":
            return _text(console.uninstall(str(args["title_id"])))
        if name == "slopvisor_file_upload":
            return _text(console.upload(str(args["local_path"]), str(args["remote_path"])))
        if name == "slopvisor_service_log":
            return _text(console.logs(int(args.get("lines", 100))))
        if name == "slopvisor_kernel_log":
            seconds = float(args.get("capture_seconds") or 0)
            return _text(console.klog(int(args.get("max_bytes", 65536)),
                                      max(2.0, seconds + 1) if seconds else
                                      float(args.get("timeout_seconds", 2)),
                                      seconds or None))
        if name == "slopvisor_file_list":
            return _text(console.listdir(str(args.get("remote_path", "/data")),
                                         int(args.get("limit", 500))))
        if name == "slopvisor_file_download":
            cap = args.get("max_bytes")
            return _text(console.download(
                str(args["remote_path"]), args.get("save_to"),
                int(cap) if cap is not None else None))
        if name == "slopvisor_directory_create":
            return _text(console.mkdir(str(args["remote_path"])))
        if name == "slopvisor_file_move":
            return _text(console.move(str(args["source"]), str(args["destination"])))
        if name == "slopvisor_directory_remove":
            if args.get("confirm") is not True:
                raise SlopvisorError("slopvisor_directory_remove requires confirm=true")
            return _text(console.rmdir(str(args["remote_path"])))
        if name == "slopvisor_file_delete":
            if args.get("confirm") is not True:
                raise SlopvisorError("slopvisor_file_delete requires confirm=true")
            return _text(console.delete(str(args["remote_path"])))
        if name == "slopvisor_controller_connect":
            return _text(console.pad_connect(int(args.get("user_id", 1)),
                                             bool(args.get("assign", True))))
        if name == "slopvisor_controller_disconnect":
            return _text(console.pad_disconnect())
        if name == "slopvisor_controller_status":
            return _text(console.pad_status())
        if name == "slopvisor_controller_tap":
            return _text(console.pad_tap(args.get("buttons", "cross"),
                                         int(args.get("duration_ms", 150))))
        if name == "slopvisor_controller_set":
            return _text(console.pad_set(**{
                key: args[key] for key in (
                    "buttons", "left_stick_x", "left_stick_y", "right_stick_x",
                    "right_stick_y", "l2", "r2") if key in args}))
        if name == "slopvisor_controller_run":
            if any(key in args for key in ("buttons", "left_stick_x", "left_stick_y",
                                           "right_stick_x", "right_stick_y", "l2", "r2")):
                state = console.pad_set(**{
                    key: args[key] for key in (
                        "buttons", "left_stick_x", "left_stick_y", "right_stick_x",
                        "right_stick_y", "l2", "r2") if key in args})
            else:
                state = {}
            duration = int(args["duration_ms"])
            console.pad_run(duration)
            return _text({**state, "duration_ms": duration})
        if name == "slopvisor_controller_neutral":
            return _text(console.pad_neutral())
        if name == "slopvisor_payload_boot":
            allow_9090 = args.get("allow_9090")
            if not isinstance(allow_9090, bool):
                raise SlopvisorError(
                    "slopvisor_payload_boot requires allow_9090 to be false for preflight or true "
                    "after explicit user approval")
            try:
                result = console.boot(
                    args.get("local_path"), allow_9090=allow_9090,
                    loader_port=int(args.get("loader_port", 9090)),
                    timeout_seconds=float(args.get("timeout_seconds", 30)))
            except ReloadError as exc:
                return _text({"error": str(exc), "result": exc.result}, True)
            return _text(result)
        if name == "slopvisor_payload_reload":
            allow_9090 = args.get("allow_9090")
            if not isinstance(allow_9090, bool):
                raise SlopvisorError(
                    "slopvisor_payload_reload requires allow_9090 to be false for preflight or true "
                    "after explicit user approval")
            try:
                result = console.reload(
                    args.get("local_path"), allow_9090=allow_9090,
                    loader_port=int(args.get("loader_port", 9090)),
                    timeout_seconds=float(args.get("timeout_seconds", 20)))
            except ReloadError as exc:
                return _text({"error": str(exc), "result": exc.result}, True)
            return _text(result)
        if name == "slopvisor_screenshot":
            save_to = args.get("save_to")
            if not getattr(console, "cloud_session", False) and not save_to:
                save_to = os.environ.get("PS4_SCREENSHOT_SAVE_DIR")
            save_dir = None
            if save_to:
                candidate = Path(str(save_to)).expanduser()
                if candidate.is_dir():
                    save_dir = candidate
                else:
                    save_to = str(candidate)
            shot = console.screenshot(None if save_dir else save_to,
                                      args.get("title_id") or None)
            if save_dir:
                target = save_dir / Path(shot.path).name
                shot.save(target)
                result = _shot_result(shot)
                result["content"][0]["text"] = json.dumps(
                    {"path": shot.path, "bytes": len(shot.data), "mime": shot.mime,
                     "saved_to": str(target.resolve())}, sort_keys=True)
                return result
            return _shot_result(
                shot, include_path=not getattr(console, "cloud_session", False))
        if name == "slopvisor_sequence":
            return _run_sequence(console, args)
        raise SlopvisorError(f"tool is listed but has no handler: {name}")
    except KeyError as exc:
        return _text(f"missing required argument: {exc.args[0]}", True)
    except Exception as exc:  # a tool error must never kill the MCP loop
        if os.environ.get("SLOPVISOR_MCP_DEBUG"):
            traceback.print_exc(file=sys.stderr)
        return _text(_tool_error_text(console, exc), True)


def _tool_error_text(console: Console, exc: Exception) -> str:
    if getattr(console, "cloud_session", False):
        return f"{type(exc).__name__}: console operation failed"
    return f"{type(exc).__name__}: {exc}"


def _run_sequence(console: Console, args: dict) -> dict:
    steps = args.get("steps")
    if not isinstance(steps, list) or not steps:
        raise SlopvisorError("steps must be a non-empty array")
    if len(steps) > 50:
        raise SlopvisorError("a sequence may contain at most 50 steps")
    summary = []
    images = []
    image_bytes = 0
    for index, step in enumerate(steps):
        if not isinstance(step, dict):
            raise SlopvisorError(f"step {index} is not an object")
        tool = str(step.get("tool", ""))
        if tool == "slopvisor_sequence":
            raise SlopvisorError("nested slopvisor_sequence is not allowed")
        result = execute_tool(console, tool, step.get("arguments") or {})
        text = next((item["text"] for item in result.get("content", [])
                     if item.get("type") == "text"), "")
        summary.append({"index": index, "tool": tool, "isError": bool(result.get("isError")),
                        "text": text[:1000]})
        for item in result.get("content", []):
            if item.get("type") != "image":
                continue
            encoded = str(item.get("data") or "")
            image_bytes += len(encoded) * 3 // 4
            if len(images) >= MAX_SEQUENCE_IMAGES or image_bytes > MAX_IMAGE_BYTES:
                raise SlopvisorError("sequence image budget exceeded")
            images.append(item)
        if result.get("isError") and step.get("stop_on_error", True):
            summary.append({"stopped": True, "index": index})
            break
    return {"content": [{"type": "text",
                         "text": json.dumps({"steps": summary}, indent=2, sort_keys=True)}]
            + images,
            "isError": any(step["isError"] for step in summary if "isError" in step)}


_CONSOLE: Console | None = None


def get_console() -> Console:
    global _CONSOLE
    if _CONSOLE is None:
        _CONSOLE = Console.from_env()
    else:
        try:
            _CONSOLE.refresh_host()
        except Exception:
            pass
    return _CONSOLE


def handle_message(message: Any, console: Console | None = None) -> dict | None:
    if not isinstance(message, dict) or message.get("jsonrpc") != "2.0":
        return {"jsonrpc": "2.0", "id": None,
                "error": {"code": -32600, "message": "invalid JSON-RPC request"}}
    method = message.get("method")
    request_id = message.get("id")
    params = message.get("params") or {}

    if request_id is None:
        return None  # notification, including notifications/initialized

    def ok(result: Any) -> dict:
        return {"jsonrpc": "2.0", "id": request_id, "result": result}

    def err(code: int, text: str) -> dict:
        return {"jsonrpc": "2.0", "id": request_id,
                "error": {"code": code, "message": text}}

    if method == "initialize":
        requested = params.get("protocolVersion") if isinstance(params, dict) else None
        cloud = bool(getattr(console, "cloud_session", False))
        instructions = (
            "Control a shared PS4 session. Start with slopvisor_console_info. "
            "Use the public launch, status, pad, screenshot, and sequence tools. "
            "Console address, build tag, pids, internal paths, logs, and the "
            "private tool surface are not reported."
            if cloud else
            "Control a PS4 on the local network. Start with slopvisor_console_info. "
            "Use slopvisor_service_log for the service log, slopvisor_kernel_log for the kernel/system "
            "log, and slopvisor_file_download for app log files. If slopvisor_console_info reports "
            "build_matches_local=false, run slopvisor_payload_reload without allow_9090 for a "
            "read-only preflight; only set allow_9090=true after explicit user "
            "approval. If the live build has no reload capability, use GoldHEN's "
            "payload menu or reboot before trusting pad or screenshot results. File mutations "
            "(slopvisor_directory_create, slopvisor_file_move, slopvisor_file_delete, slopvisor_directory_remove) are for the console's FTP "
            "filesystem; /data/acnh is protected. Use slopvisor_sequence for fast "
            "chains. Screenshots are returned as images."
        )
        return ok({
            "protocolVersion": requested or LATEST_PROTOCOL,
            "capabilities": {"tools": {"listChanged": False},
                             "resources": {"subscribe": False, "listChanged": False}},
            "serverInfo": {"name": SERVER_NAME,
                          "version": "shared" if cloud else SERVER_VERSION},
            "instructions": instructions,
        })
    if method == "ping":
        return ok({})
    if method == "tools/list":
        return ok({"tools": visible_tools(console)})
    if method == "tools/call":
        if not isinstance(params, dict):
            return err(-32602, "params must be an object")
        name = params.get("name")
        if not isinstance(name, str) or name not in TOOL_NAMES:
            return err(-32602, f"unknown tool: {name}")
        try:
            active = console or get_console()
        except Exception as exc:
            return ok(_text(_tool_error_text(console, exc), True))
        return ok(execute_tool(active, str(name), params.get("arguments") or {}))
    if method == "resources/list":
        return ok({"resources": [{
            "uri": "ps4://screen",
            "name": "Current PS4 screen",
            "description": "Takes a fresh screenshot via the system shortcut",
            "mimeType": "image/png",
        }]})
    if method == "resources/read":
        uri = params.get("uri") if isinstance(params, dict) else None
        if uri != "ps4://screen":
            return err(-32602, f"unknown resource: {uri}")
        try:
            shot = (console or get_console()).screenshot()
            if len(shot.data) > MAX_IMAGE_BYTES:
                raise SlopvisorError(
                    f"screenshot is larger than the {MAX_IMAGE_BYTES}-byte response limit")
        except Exception as exc:
            return err(-32603, _tool_error_text(console, exc))
        return ok({"contents": [{
            "uri": "ps4://screen",
            "mimeType": shot.mime,
            "blob": base64.b64encode(shot.data).decode("ascii"),
        }]})
    return err(-32601, f"method not found: {method}")


def serve(stdin=None, stdout=None) -> None:
    stdin = stdin or sys.stdin
    stdout = stdout or sys.stdout
    for line in stdin:
        if not line.strip():
            continue
        try:
            message = json.loads(line)
        except json.JSONDecodeError as exc:
            response = {"jsonrpc": "2.0", "id": None,
                        "error": {"code": -32700, "message": f"parse error: {exc}"}}
            stdout.write(json.dumps(response) + "\n")
            stdout.flush()
            continue
        if isinstance(message, list):
            responses = [result for result in (handle_message(item) for item in message)
                         if result is not None]
            if responses:
                stdout.write(json.dumps(responses) + "\n")
                stdout.flush()
            continue
        response = handle_message(message)
        if response is not None:
            stdout.write(json.dumps(response) + "\n")
            stdout.flush()


def main() -> int:
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8", newline="\n")
    if os.environ.get("SLOPVISOR_MCP_DEBUG"):
        print(f"{SERVER_NAME} {SERVER_VERSION} ready on stdio", file=sys.stderr)
    try:
        serve()
    except BrokenPipeError:
        return 0
    except KeyboardInterrupt:
        return 130
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
