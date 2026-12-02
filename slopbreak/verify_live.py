#!/usr/bin/env python3
"""Live proof harness for the second-screen control channel.

Each stage prints PASS/FAIL so a failure identifies the exact break:

  1  DDP discovery / status                     (no auth)
  2  remote-control service wake + handshake    (needs the DDP LAUNCH packet)
  3  login                                      (PIN on the first pairing)
  4  walk the home screen to the browser tile   (system titles are refused
                                                by start-title, so this is
                                                the only way in)
  5  send a key press
  6  optionally return to the home screen

Stage 4 cannot be confirmed through DDP: the browser is a system app and
DDP only reports content apps. Watch the TV for the page.

Examples:
    # preflight only: status + handshake, changes nothing on the console
    python verify_live.py --host 192.168.0.2 --no-launch

    # full test, first pairing (PIN from Settings > Mobile App Connection
    # Settings > Add Device); walks the home screen to the browser
    python verify_live.py --host 192.168.0.2 --pin 12345678
"""
import argparse
import sys
import time

from pyps4_2ndscreen.errors import LoginFailed, NotReady, PSConnectionError
from pyps4_2ndscreen.ps4 import Ps4Legacy

DEFAULT_DEVICE = "ps4-autojb"


def ddp_status(host):
    """Status via a throwaway DDP client (unauthenticated)."""
    probe = Ps4Legacy(host, "", device_name="verify-probe")
    return probe.get_status()


def show(status):
    if not status:
        print("  (no DDP answer)")
        return None
    tid = status.get("running-app-titleid")
    print("  status=%s  app=%s  (%s)" % (
        status.get("status_code"), tid, status.get("running-app-name")))
    return tid


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--host", required=True)
    ap.add_argument("--credential", default="a" * 64,
                    help="64-char credential; a dummy is fine to test login")
    ap.add_argument("--pin", default="", help="PIN shown by Add Device")
    ap.add_argument("--no-launch", action="store_true",
                    help="stop after the handshake; do not change the console")
    ap.add_argument("--home", action="store_true",
                    help="press PS at the end to return to the home screen")
    args = ap.parse_args()

    results = []

    def record(stage, ok, detail=""):
        results.append((stage, ok, detail))
        print("  -> %s%s" % ("PASS" if ok else "FAIL",
                             ("  " + detail) if detail else ""))

    print("\n[1] DDP discovery / status")
    status = ddp_status(args.host)
    before = show(status)
    record("ddp", status is not None)
    if status is None:
        return summarize(results)

    print("\n[2] wake control service + handshake")
    ps4 = Ps4Legacy(args.host, args.credential, device_name=DEFAULT_DEVICE,
                    auto_close=False)
    try:
        ps4.open()
        record("handshake", True, "connected=%s" % ps4.connected)
    except (OSError, PSConnectionError, NotReady) as err:
        record("handshake", False, "%s: %s" % (type(err).__name__, err))
        return summarize(results)

    if args.no_launch:
        ps4.close()
        print("\n(--no-launch: stopping before login; console unchanged)")
        return summarize(results)

    print("\n[3] login (pairing)" + (" with PIN" if args.pin else " without PIN"))
    try:
        ok = ps4.login(args.pin)
        record("login", bool(ok), "loggedin=%s" % ps4.loggedin)
    except LoginFailed as err:
        record("login", False, "LoginFailed: %s" % err)
        ps4.close()
        return summarize(results)
    if not ok:
        ps4.close()
        return summarize(results)

    print("\n[4] open the browser from the home screen")
    # start-title answers 0x25 for system titles on 13.52, so drive the XMB.
    ps4.remote_control("ps"); time.sleep(1.0)
    ps4.remote_control("back"); time.sleep(0.6)
    for _ in range(35):
        ps4.remote_control("left")
    time.sleep(0.6)
    for _ in range(2):
        ps4.remote_control("right")
        time.sleep(0.6)
    ps4.remote_control("enter")
    record("browser-menu", True, "sent; confirm on the TV (DDP cannot see it)")
    time.sleep(2.0)

    print("\n[5] key press")
    record("key", bool(ps4.remote_control("enter")))

    if args.home:
        print("\n[6] returning home (PS)")
        record("home", bool(ps4.remote_control("ps")))

    ps4.close()
    return summarize(results)


def summarize(results):
    failed = [r for r in results if not r[1]]
    print("\n=== %d/%d stages passed ===" % (len(results) - len(failed), len(results)))
    for stage, ok, detail in results:
        print("  %-20s %s %s" % (stage, "PASS" if ok else "FAIL", detail))
    print("\nVERDICT:", "control channel works" if not failed else "blocked at: " +
          ", ".join(r[0] for r in failed))
    return 0 if not failed else 1


if __name__ == "__main__":
    sys.exit(main())
