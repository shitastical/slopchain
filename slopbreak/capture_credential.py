#!/usr/bin/env python3
"""Capture a PSN user credential by impersonating a PS4 on UDP 987.

The PS4 Second Screen app broadcasts on UDP 987 looking for consoles. This
listens as a fake console, so when you tap its name in the app the app sends
the account credential here.

Binding UDP 987 is privileged. Do one of these once:

    sudo setcap cap_net_bind_service=+ep /usr/bin/python3.12

...or run this script itself with sudo.

Then:
  1. PS4: Settings > Mobile App Connection Settings > Add Device (PIN shown)
  2. run this script
  3. phone on the same Wi-Fi: open PS4 Second Screen, tap "ps4-autojb"
  4. the credential prints below; use it with --pin in the pair/verify step
"""
import socket
import sys

from pyps4_2ndscreen.credential import Credentials

name = sys.argv[1] if len(sys.argv) > 1 else "ps4-autojb"
timeout = int(sys.argv[2]) if len(sys.argv) > 2 else 180

# Preflight the privileged port so the failure is one clear instruction
# instead of the library's own log line plus "no credential received".
probe = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
try:
    probe.bind(("0.0.0.0", 987))
except PermissionError:
    print("cannot bind UDP 987 (privileged port).")
    print("run once:  sudo setcap cap_net_bind_service=+ep $(readlink -f .venv/bin/python)")
    print("or run:    sudo %s %s" % (sys.executable, " ".join(sys.argv)))
    raise SystemExit(2)
finally:
    probe.close()

print("listening on UDP 987 as %r for %ds" % (name, timeout))
print("open PS4 Second Screen on your phone and tap %r" % name)

credential = Credentials(name).listen(timeout=timeout)

if not credential:
    print("\nno credential received (app not opened, or wrong device tapped)")
    raise SystemExit(1)

print("\nCREDENTIAL=%s" % credential)
