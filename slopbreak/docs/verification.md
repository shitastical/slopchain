# Verification

> The supported entry point is `python3 slopvisor.py` from the repository root
> (dashboard, `status`, `once`, `setup`, `watch`). The `autojb.py` commands below
> are component-level debugging paths; `--simulate` and `--patch-browser-slot` have
> no `slopvisor` equivalent and still run against the component directly.

Three levels, cheapest first. None of them can prove the browser opened — the
console does not report system apps over DDP — so the last step is always
"did a port open".

## 0. Offline self-test

No console, no network:

```bash
.venv/bin/python autojb.py --simulate --once -v
```

Expected: the full sequence against `SimConsole`, exit `0`.

```bash
.venv/bin/python autojb.py --simulate-fail --once
```

Expected: exit `1` after the attempt loop exhausts. This is the regression test
for the retry path; if it starts exiting 0, the retry logic is broken.

Both are safe to run on any machine and are what CI would run.

## 1. Preflight — discovery, status, ports

```bash
.venv/bin/python autojb.py --probe
```

Prints the resolved config (credential shown as `set`, never the value), the
discovered consoles, the DDP status and whether a jailbreak port answers. This
answers "is the console reachable and is it already jailbroken" without touching
it.

Equivalent by hand:

```bash
# discovery
python3 -c "from pyps4_2ndscreen.ps4 import Ps4Legacy; \
print(Ps4Legacy('192.168.0.2','',device_name='p').get_status())"

# jailbreak probe (FTP only; never empty-connect to 9090)
timeout 2 bash -c "</dev/tcp/192.168.0.2/2121" 2>/dev/null \
  && echo "2121 open" || echo "2121 closed"
```

## 2. The staged harness

`verify_live.py` separates the control channel into stages, so a failure names
the broken layer instead of "it didn't work".

```bash
# stages 1-2 only: status + handshake, changes nothing
.venv/bin/python verify_live.py --host 192.168.0.2 --no-launch

# full: login, walk the home screen, press a key
# (a valid credential needs no PIN; --pin is only for Add Device mode)
.venv/bin/python verify_live.py --host 192.168.0.2 \
    --credential <64 hex chars>
```

| Stage | What it proves | How it can fail |
|---|---|---|
| 1 DDP discovery | console is on the LAN and answers | VLAN, AP isolation, wrong IP |
| 2 wake + handshake | TCP 997 is reachable and speaks `pcco` | console in rest mode, firewall |
| 3 login | the credential is accepted (no PIN needed) | wrong credential, console in rest mode, credential for another account |
| 4 home-screen walk | the D-pad path reaches the browser tile | dropped press, wrong `nav_right` |
| 5 key press | input is accepted on the page | page not focused |
| 6 PS | can leave the app | — |

Stage 4 is the one to watch on the TV. DDP reports `running-app-titleid: None`
after the browser opens because it is a system app, so the harness can only say
"presses were sent". The browser opening is confirmed by the page rendering —
and in the automation, by the payload opening a port.

## 3. Full cold boot

This is the only test that proves the claim:

1. Stop any running watcher.
2. Start the service in the foreground with `-v`:
   `.venv/bin/python autojb.py --once -v`
3. Power the console **off**, wait for it to be fully off.
4. Power it on with the button. Do not touch a controller.
5. Watch. The latest complete run was **31 s** with the right-only path,
   login-refusal raw-PS fallback, immediate PS, and stale-pad cleanup. Expect
   roughly 28–35 s on this console; the sub-30 target is close but not
   consistently proven.

Success looks like:

```
INFO    console 192.168.0.2: 200 / None
INFO    picking the user and walking to the browser tile (NPXS20102)
DEBUG   Login Successful
INFO    home screen: right x1, X
INFO    jailbreak is up (port 2121 open) in 31s
INFO    leaving the browser (PS)
INFO    key ps
```

The watcher waits up to 8 s between the jail line and PS for the page's
`/notify-report`, then adds 0.8 s for the toast; a report closes the browser
sooner. With `post_jail_notify_seconds = 0`, PS is immediate and that toast is
best-effort.
A cached page can omit the GET line entirely; that is expected.

A cached page can log `no host request` and still be running; the FTP probe is
the success signal.

Observed numbers for both runs are in [../PROOF.md](../PROOF.md).

### How to falsify it

- **Discriminating test:** power the console on with the service stopped. No
  jailbreak appears. Start the service 30 s later: it must still work from the
  home screen (it will find a port closed, send a raw PS if needed, then take
  the one-Right path).
- **Input test:** during the walk, hold a direction on a real controller. The
  fallback should still recover on the right-only path.
- **Wrong-path test:** set `nav_right = 0` and confirm X opens the previous
  tile, not the browser. That is what a wrong tile map looks like — and why the
  DB, not a screenshot, is the source of truth.

## 4. Setup without the phone app

```bash
.venv/bin/python autojb.py --pair --host 192.168.0.2
```

Expected: `harvested the account credential over FTP; no phone app needed`,
then `paired`, exit `0` **if the console still has this device registered**.
If it says `Device not registered`, open `Settings > Mobile App Connection
Settings > Add Device` on the console and run
`autojb.py --pair --pin <8 digits>`; that is the only PIN in the flow, and it
comes from the TV, not the phone. The console must be jailbroken at that moment
(FTP 2121). `--pair` writes `credentials.json`; `--probe` should then print
`credential=set`.

## 5. Slot-3 patch matrix

```bash
.venv/bin/python autojb.py --patch-browser-slot --dry-run --host 192.168.0.2
.venv/bin/python autojb.py --patch-browser-slot --host 192.168.0.2
```

On a live console the patch was run from seven starting states and read back
every time:

| Start | Result |
|---|---|
| slot 1 / slot 2 / slot 10 | moved to slot 3, other tiles' order unchanged |
| no integer gap at the boundary | one later tile shifted by 1, slot 3 |
| hidden in a folder | pulled out to slot 3 |
| already slot 3 | nothing written |
| a second run | no-op |

All seven: `PRAGMA integrity_check = ok`, row count unchanged, browser at
index 2, every other tile in the same relative order. The DB was restored
byte-for-byte afterwards. `--dry-run` prints the plan without writing.

## What each level does not cover

| Level | Does not cover |
|---|---|
| 0 simulate | anything about the real protocol |
| 1 preflight | auth, input, browser |
| 2 harness | whether the page rendered or the chain ran |
| 3 cold boot | other firmwares, other exploit hosts, long-run stability |
| 4 setup | the first jailbreak itself; that one still happens by hand |
| 5 patch | the shell's runtime behaviour after the reboot — the DB order is checked, not the walk |

The honest summary: level 3 was run multiple times on one 13.52 console, with
the latest complete run at 31 s. That is a proof of concept on one unit, not a
compatibility matrix.
