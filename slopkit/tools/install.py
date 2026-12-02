#!/usr/bin/env python3
"""Install ps4-slopvisor on a console over GoldHEN's FTP server.

This changes three things on the console:
  * /data/payloads/slopvisor.elf
  * /user/data/payloads/slopvisor.elf
  * /data/GoldHEN/payloads.ini  (one canonical [AutoRun] entry, with a backup)

Nothing is sent to port 9090, and /data/acnh is never touched.
"""

from __future__ import annotations

import argparse
import hashlib
import sys
from pathlib import Path, PurePosixPath

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from ps4_slopvisor.client import ConsoleFTP, ProtocolError, SlopvisorError  # noqa: E402
from ps4_slopvisor.discovery import discover_console  # noqa: E402

PAYLOAD_NAME = "slopvisor.elf"
PAYLOAD_DIR = "/data/payloads"
AUTORUN_PATH = "/user/data/payloads/slopvisor.elf"
PAYLOAD_COPIES = (f"{PAYLOAD_DIR}/{PAYLOAD_NAME}", AUTORUN_PATH)
INI_PATH = "/data/GoldHEN/payloads.ini"
BACKUP_PATH = INI_PATH + ".bak-ps4-slopvisor"


def find_slopvisor_entries(text: str) -> list[str]:
    """Return distinct slopvisor paths listed under [AutoRun]."""
    targets: list[str] = []
    in_autorun = False
    for line in text.splitlines():
        stripped = line.strip()
        if stripped.startswith("[") and stripped.endswith("]"):
            in_autorun = stripped[1:-1].strip().lower() == "autorun"
            continue
        if not in_autorun:
            continue
        body = stripped.split(";", 1)[0].split("#", 1)[0].strip()
        if not body or "=" not in body:
            continue
        lhs = body.split("=", 1)[0].strip().strip('"')
        if PurePosixPath(lhs).name.lower().startswith("slopvisor"):
            if lhs not in targets:
                targets.append(lhs)
    return targets


def remove_other_slopvisor_entries(text: str,
                                   keep: str = AUTORUN_PATH) -> tuple[str, list[str]]:
    """Remove old slopvisor AutoRun paths, keeping only the canonical one."""
    lines = text.splitlines(keepends=True)
    out: list[str] = []
    removed: list[str] = []
    in_autorun = False
    for line in lines:
        stripped = line.strip()
        if stripped.startswith("[") and stripped.endswith("]"):
            in_autorun = stripped[1:-1].strip().lower() == "autorun"
            out.append(line)
            continue
        if in_autorun:
            body = stripped.split(";", 1)[0].split("#", 1)[0].strip()
            if body and "=" in body:
                lhs = body.split("=", 1)[0].strip().strip('"')
                if (PurePosixPath(lhs).name.lower().startswith("slopvisor")
                        and lhs != keep):
                    removed.append(lhs)
                    continue
        out.append(line)
    return "".join(out), removed


def add_autorun_line(text: str, target: str = AUTORUN_PATH) -> tuple[str, bool]:
    """Add target to [AutoRun], preserving other sections and line endings."""
    newline = "\r\n" if "\r\n" in text else "\n"
    target_name = PurePosixPath(target).name
    lines = text.splitlines(keepends=True)
    start = end = None
    for index, line in enumerate(lines):
        stripped = line.strip()
        if not (stripped.startswith("[") and stripped.endswith("]")):
            continue
        if stripped[1:-1].strip().lower() != "autorun":
            continue
        start = index
        end = len(lines)
        for later in range(index + 1, len(lines)):
            nxt = lines[later].strip()
            if nxt.startswith("[") and nxt.endswith("]"):
                end = later
                break
        break

    entry = f"{target} = 1"
    if start is None:
        if text and not text.endswith(("\n", "\r")):
            text += newline
        if text and not text.endswith(newline + newline):
            text += newline
        return f"{text}[AutoRun]{newline}{entry}{newline}", True

    for index in range(start + 1, end):
        body = lines[index].split(";", 1)[0].split("#", 1)[0].strip()
        if not body or "=" not in body:
            continue
        lhs, rhs = body.split("=", 1)
        lhs = lhs.strip().strip('"')
        if lhs != target and PurePosixPath(lhs).name != target_name:
            continue
        if rhs.strip().strip('"') == "1":
            return text, False
        # Keep the position but turn a disabled entry back on.
        lines[index] = entry + newline
        return "".join(lines), True

    if end == len(lines):
        if lines and not lines[-1].endswith(("\n", "\r")):
            lines[-1] += newline
        lines.append(entry + newline)
    else:
        if not lines[end - 1].endswith(("\n", "\r")):
            lines[end - 1] += newline
        lines.insert(end, entry + newline)
    return "".join(lines), True


def install_payload(ftp: ConsoleFTP, payload: Path, copies: tuple[str, ...],
                    local_sha: str) -> list[dict]:
    """Publish and verify every payload copy, AutoRun last.

    On this console `/data/payloads` and `/user/data/payloads` resolve to the
    same files. Renaming both `.next` files therefore makes the second rename
    fail. Publish the first copy, check the second final path, and only stage
    the second when it is a genuinely distinct old file. A separate AutoRun
    copy is still published last, so a partial failure leaves a bootable old
    generation at the path GoldHEN executes.
    """
    def publish(remote: str) -> dict:
        staging = remote + ".next"
        ftp.ensure_dir(str(PurePosixPath(remote).parent))
        ftp.upload(payload, staging)
        remote_data = ftp.download(staging)
        remote_sha = hashlib.sha256(remote_data).hexdigest()
        if remote_sha != local_sha:
            raise SlopvisorError(
                f"staged verification failed at {staging} (console {remote_sha}, "
                f"local {local_sha}); this final copy was not changed")
        ftp.rename(staging, remote)
        remote_data = ftp.download(remote)
        remote_sha = hashlib.sha256(remote_data).hexdigest()
        if remote_sha != local_sha:
            raise SlopvisorError(
                f"installed verification failed at {remote} "
                f"(console {remote_sha}, local {local_sha}); inspect both copies")
        return {"remote": remote, "bytes": len(remote_data),
                "sha256": remote_sha}

    installed = [publish(copies[0])]
    for remote in copies[1:]:
        data = ftp.download(remote)
        if hashlib.sha256(data).hexdigest() == local_sha:
            installed.append({"remote": remote, "bytes": len(data),
                              "sha256": local_sha})
            continue
        installed.append(publish(remote))
    return installed


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--host", required=True,
                        help="console IP address, or 'auto' to scan the local /24")
    parser.add_argument("--ftp-port", type=int, default=2121)
    parser.add_argument("--ftp-user", default="anonymous")
    parser.add_argument("--ftp-password", default="")
    parser.add_argument("--payload", default=str(ROOT / "payload" / "slopvisor.elf"),
                        help="local ELF to install")
    parser.add_argument("--remote-dir", default=PAYLOAD_DIR)
    parser.add_argument("--no-autorun", action="store_true",
                        help="upload only, do not edit payloads.ini")
    parser.add_argument("--dry-run", action="store_true",
                        help="check files and print the plan without writing")
    args = parser.parse_args(argv)

    host = args.host.strip()
    if host.lower() in ("auto", "discover"):
        found = discover_console()
        if found is None:
            print("error: no PS4 found on the local /24; pass --host <address>",
                  file=sys.stderr)
            return 1
        host = found.host
        print(f"discovered console at {host}")

    payload = Path(args.payload).expanduser()
    if not payload.is_file():
        print(f"error: payload not found: {payload}", file=sys.stderr)
        print("Build it with payload/build.sh, or use the prebuilt file in payload/.",
              file=sys.stderr)
        return 1
    if payload.stat().st_size > 4 * 1024 * 1024:
        print(f"error: {payload} is unexpectedly large for a flat payload", file=sys.stderr)
        return 1

    ftp = ConsoleFTP(host, args.ftp_port, args.ftp_user, args.ftp_password)
    text = None
    target = AUTORUN_PATH
    existing: list[str] = []
    if not args.no_autorun:
        try:
            text = ftp.read_text(INI_PATH)
            if text is None:
                # A 550 can mean "missing" or "not readable". Only treat it as
                # missing after confirming the parent listing agrees.
                if ftp.exists(INI_PATH):
                    raise ProtocolError(f"{INI_PATH} exists but could not be read")
                text = ""
            existing = find_slopvisor_entries(text)
        except SlopvisorError as exc:
            print(f"error: could not read {INI_PATH}: {exc}", file=sys.stderr)
            return 1

    copies = (f"{args.remote_dir.rstrip('/')}/{PAYLOAD_NAME}", AUTORUN_PATH)
    local_sha = hashlib.sha256(payload.read_bytes()).hexdigest()

    print(f"payload : {payload} ({payload.stat().st_size} bytes, sha256 {local_sha[:16]}...)")
    for remote in copies:
        print(f"remote  : {remote}")
    print(f"autorun : {'no' if args.no_autorun else target}")
    if existing and target not in existing:
        print(f"migrate : {', '.join(existing)} -> {target}")

    if args.dry_run:
        for directory in dict.fromkeys(str(PurePosixPath(p).parent) for p in copies):
            try:
                entries = ftp.listdir(directory)
                print(f"ftp     : reachable, {len(entries)} entries in {directory}")
            except SlopvisorError as exc:
                # A fresh GoldHEN install often has no payloads directory yet.
                # Check the parent before promising that install will create it.
                parent = str(PurePosixPath(directory).parent)
                try:
                    parent_entries = ftp.listdir(parent)
                    print(f"ftp     : {directory} is missing; install will create it "
                          f"({len(parent_entries)} entries in {parent})")
                except SlopvisorError as parent_exc:
                    print(f"ftp     : NOT reachable: {exc}; parent check: {parent_exc}",
                          file=sys.stderr)
                    return 1
        return 0

    try:
        installed = install_payload(ftp, payload, copies, local_sha)
    except SlopvisorError as exc:
        print(f"error: upload failed: {exc}", file=sys.stderr)
        return 1
    for item in installed:
        print(f"upload  : verified {item['remote']} ({item['bytes']} bytes)")

    if not args.no_autorun:
        try:
            assert text is not None
            updated, removed = remove_other_slopvisor_entries(text, target)
            updated, added = add_autorun_line(updated, target)
            if removed or added:
                if text:
                    ftp.write_text(BACKUP_PATH, text)
                ftp.write_text(INI_PATH, updated)
                detail = f"removed {', '.join(removed)}; " if removed else ""
                print(f"autorun : {detail}added {target}; backup at {BACKUP_PATH}")
            else:
                print("autorun : already present")
        except SlopvisorError as exc:
            print(f"error: could not update {INI_PATH}: {exc}", file=sys.stderr)
            print("The payload is uploaded but will not autorun until it is added manually.",
                  file=sys.stderr)
            return 1

    print("\nDone. Reboot the PS4 (or run the payload once from GoldHEN's payload menu).")
    print(f"Then on this machine: PS4_HOST={host} ps4-slopvisor doctor")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
