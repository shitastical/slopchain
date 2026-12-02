#!/usr/bin/env python3
"""Harvest the second-screen credential from a jailbroken PS4.

The PS4 Second Screen app is a convenience, not a requirement: the console
stores the same 64-hex credential that the app presents, in plaintext, in
each user's home config. Once GoldHEN is running, this script reads it over
FTP and writes credentials.json, so no phone, no app and no PSN login are
needed on the host.

    /system_data/priv/home/<user-id>/config.dat

The file also contains the account's online ID, email address and date of
birth. This script never writes that file to disk and never prints those
fields; only the credential is extracted.

Usage:
    python harvest_credential.py --host 192.168.0.2
    python harvest_credential.py --host 192.168.0.2 --dry-run
    python harvest_credential.py --host 192.168.0.2 --user-id 19a619a9

Requires GoldHEN's FTP server (default port 2121) and nothing else: ftplib
is in the standard library.
"""
import argparse
import ftplib
import io
import json
import os
import re
import sys

CONFIG_DIR = "/system_data/priv/home"
CONFIG_NAME = "config.dat"
# The credential is 64 lowercase hex characters, NUL terminated, in a
# fixed-width record. Anchor on the terminator so we do not pick up a
# fragment of a longer field.
HEX64 = re.compile(rb"(?<![0-9a-fA-F])([0-9a-f]{64})(?=\x00)")
USER_DIR = re.compile(r"^[0-9a-f]{8}$")


class HarvestError(RuntimeError):
    pass


def connect(host, port, timeout):
    ftp = ftplib.FTP()
    try:
        ftp.connect(host, port, timeout=timeout)
        ftp.login()  # GoldHEN's FTP is anonymous
    except OSError as err:
        raise HarvestError("cannot reach %s:%s (%s)" % (host, port, err))
    except ftplib.all_errors as err:
        raise HarvestError("FTP login refused by %s:%s (%s)" % (host, port, err))
    return ftp


def user_ids(ftp):
    try:
        entries = ftp.nlst(CONFIG_DIR)
    except ftplib.error_perm as err:
        raise HarvestError(
            "cannot list %s (%s). Is this a GoldHEN FTP, and is the "
            "console jailbroken?" % (CONFIG_DIR, err))
    ids = []
    for entry in entries:
        name = entry.rstrip("/").rsplit("/", 1)[-1]
        if USER_DIR.match(name):
            ids.append(name)
    return sorted(ids)


def read_config(ftp, user_id):
    buf = io.BytesIO()
    path = "%s/%s/%s" % (CONFIG_DIR, user_id, CONFIG_NAME)
    try:
        ftp.retrbinary("RETR " + path, buf.write)
    except ftplib.error_perm as err:
        raise HarvestError("cannot read %s (%s)" % (path, err))
    return buf.getvalue()


def extract(blob):
    """Return the first credential-sized NUL-terminated hex token."""
    seen = []
    for match in HEX64.finditer(blob):
        value = match.group(1).decode("ascii")
        if value not in seen:
            seen.append(value)
    if not seen:
        return None, 0
    return seen[0], len(seen)


def harvest(host, port=2121, timeout=10.0, user_id=""):
    """Return (user_id, credential, candidates) or None. No printing."""
    ftp = connect(host, port, timeout)
    try:
        ids = [user_id] if user_id else user_ids(ftp)
        for uid in ids:
            try:
                blob = read_config(ftp, uid)
            except HarvestError:
                continue
            credential, count = extract(blob)
            del blob
            if credential:
                return uid, credential, count
        return None
    finally:
        try:
            ftp.quit()
        except Exception:
            ftp.close()


def main(argv=None):
    ap = argparse.ArgumentParser(
        description=__doc__,
        formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--host", required=True, help="console IP")
    ap.add_argument("--port", type=int, default=2121, help="GoldHEN FTP port")
    ap.add_argument("--timeout", type=float, default=10.0)
    ap.add_argument("--user-id", default="",
                    help="pick one user directory instead of the first match")
    ap.add_argument("--output", default="credentials.json",
                    help="where to write the credential (default: "
                         "credentials.json next to this script)")
    ap.add_argument("--device-name", default="ps4-autojb",
                    help="device name sent at login")
    ap.add_argument("--dry-run", action="store_true",
                    help="find the credential but do not write anything")
    args = ap.parse_args(argv)

    try:
        ftp = connect(args.host, args.port, args.timeout)
    except HarvestError as err:
        print("error: %s" % err, file=sys.stderr)
        return 2

    try:
        ids = [args.user_id] if args.user_id else user_ids(ftp)
        if not ids:
            print("error: no user directories under %s" % CONFIG_DIR,
                  file=sys.stderr)
            return 1

        found = []
        for user_id in ids:
            try:
                blob = read_config(ftp, user_id)
            except HarvestError as err:
                print("skip %s: %s" % (user_id, err), file=sys.stderr)
                continue
            credential, count = extract(blob)
            # Do not keep the blob: it holds PII we have no use for.
            del blob
            if credential:
                found.append((user_id, credential, count))
                print("user %s: credential found (%d chars)" %
                      (user_id, len(credential)))
            else:
                print("user %s: no credential in %s" % (user_id, CONFIG_NAME))
    finally:
        try:
            ftp.quit()
        except Exception:
            ftp.close()

    if not found:
        print("\nNo credential found. If this account signs in to PSN only "
              "sometimes, start the console signed in and try again.",
              file=sys.stderr)
        return 1

    user_id, credential, count = found[0]
    if count > 1:
        print("\nwarning: %d candidate tokens in this file; using the first. "
              "Check with --dry-run and a login test." % count, file=sys.stderr)
    if len(found) > 1:
        print("\nwarning: %d users have credentials; using %s. "
              "Pass --user-id to choose." % (len(found), user_id),
              file=sys.stderr)

    if args.dry_run:
        print("\n--dry-run: nothing written")
        return 0

    payload = {
        "host": args.host,
        "credential": credential,
        "device_name": args.device_name,
    }
    out = os.path.abspath(args.output)
    fd = os.open(out, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600)
    with os.fdopen(fd, "w") as fh:
        json.dump(payload, fh, indent=2)
        fh.write("\n")
    os.chmod(out, 0o600)
    print("\nwrote %s (mode 600) for user %s" % (out, user_id))
    print("the credential itself is not printed; test it with --probe")
    return 0


if __name__ == "__main__":
    sys.exit(main())
