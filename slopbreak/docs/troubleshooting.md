# Troubleshooting

> The supported entry point is `python3 slopvisor.py` (dashboard) or
> `python3 slopvisor.py status` from the repository root. `autojb.py --probe` below is the component-level equivalent.

Start with `status`; it answers most of these in one command.

```bash
python3 slopvisor.py status
curl -s http://127.0.0.1:8000/status
```

## Discovery and login

| Symptom | Cause | Fix |
|---|---|---|
| `no PS4 found on the LAN` | different VLAN, guest Wi-Fi, AP/client isolation | set `console.host` explicitly; ensure UDP 987 and TCP 997 are not filtered |
| discovered the wrong console | several on the LAN | set `console.host` or `console.host_name` |
| `no credential` | nothing harvested yet, or `credentials.json` is next to a different config | run `--pair --host <ip>` while the console is jailbroken; if FTP is closed, jailbreak once by hand first |
| `LoginFailed: Device not registered` on the Welcome screen | the console refuses DDP login there while still accepting raw control packets | let the service send its raw PS; if testing by hand, send PS on the open socket before login |
| `LoginFailed: Device not registered` after the Welcome screen | the device was removed, or this console never registered one | `Settings > Mobile App Connection Settings > Add Device`, then `--pair --pin <8-digit code>`; no phone app is involved |
| other `LoginFailed` | wrong account, rest mode, stale credential | `--pair` to re-harvest; make sure the console is on and signed in |
| login works but nothing happens | stale TCP session after a console reboot | the orchestrator calls `reconnect()` per run; if you are testing by hand, reconnect before pressing |
| `cannot bind UDP 987` | only the legacy `--capture` path binds this port | use `--pair` (FTP 2121) instead; if you must capture, `sudo setcap cap_net_bind_service=+ep $(readlink -f .venv/bin/python)` |

## The browser does not open

The log tells you how far it got. Walk it in order:

1. `selecting the user at the login screen` then nothing → `select_user_wait_seconds`
   too short, or the account has a passcode. Enable automatic login on the
   console.
2. `home screen: right x1, X` logged, then the TV shows the wrong app → the
   strip changed or the console restored on a different focus. The fallback
   only runs when DDP can see the other app; re-derive the slot with
   `--derive-index` (or force slot 3 with `--patch-browser-slot`):
   [tile-map.md](tile-map.md).
3. X lands on a game tile → the worst outcome; stop and re-derive. Verify
   `nav_right` against `app.db`; do not guess a smaller number. The console
   must not be left with a game tile under X.
4. Browser opens but a blank page → the cached page is not the host. Run
   `slopvisor setup` again so it rewrites all three browser DBs and
   `endhistory.txt`, then leave the browser on `http://<host>:8000/`; do not
   clear cache or history.
5. Browser opens, page renders, nothing starts → the page needs a button press
   the automation is not sending. Change `press_keys`, or use a host that
   auto-starts.
6. Page renders and starts, but the console reboots → the chain crashed the
   kernel. That is the exploit, not the orchestrator.

## GoldHEN never detected

```bash
timeout 2 bash -c "</dev/tcp/192.168.0.2/2121" 2>/dev/null \
  && echo "2121 open" || echo "2121 closed"
```

- Closed and the browser is sitting on a page: the chain did not run — go back
  to the previous section.
- Closed and the browser is gone: the chain crashed the browser. The retry loop
  re-opens it; if it keeps failing, the page/payload is wrong.
- Do **not** test 9090 with an empty connection. GoldHEN's BinLoader can die on
  it. The service only sends the slopkit ELF there, at most once.

## Watch mode / service

| Symptom | Cause | Fix |
|---|---|---|
| `status` stays `offline` | console off, or host on another subnet | check `--probe` from the same machine |
| `status` says `jailbroken` but the console is not | a port in `jail_ports` is open for another reason | change `jail_ports` to something only the payload opens |
| runs again after a successful jailbreak | GoldHEN died, or the port probe is wrong | check the port by hand |
| service exits immediately | bad config, port 8000 taken | `journalctl -u slopvisor -n 50`; `ss -ltnp | grep 8000` |
| restarts every 5 s | `Restart=always` with a crash loop | read the journal; usually config or credential |

## Logs that lie

- `running-app-titleid` is `None` after the browser opens. DDP cannot see system
  apps; this is normal, not a failure. It also means the fallback cannot detect
  every wrong system tile.
- `no host request ...` is normal on a cached page. The page was served from
  AppCache and made no HTTP GET; do not treat that line as a failed launch.
- `INFO jailbreak is up` means a TCP connect succeeded. A port that accepts and
  immediately closes still counts. If you need stronger proof, fetch a directory
  listing over FTP.
- `DEBUG TX:` lines contain the credential in hex. Redact before sharing.

## Nuclear option

If the console's device list is full or wedged (`Add Device` refuses):

1. `Settings > Mobile App Connection Settings` → remove old devices.
2. Re-run `--pair` (it re-harvests). If it says `Device not registered`, use
   `--pair --pin <8-digit code>`; no phone app is needed.
3. If that fails, the credential belongs to a different account than the one
   signed in. Harvest again from the account that is actually signed in.

Nothing here requires re-flashing or touching the exploit host.
