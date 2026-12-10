# Architecture

One process, one event loop, four moving parts: a UDP discovery client, a TCP
control channel, an HTTP server that feeds the console, and a state machine that
decides when to press what.

```
                    ┌─────────────── slopbreak/autojb.py ───────────────┐
                    │                                                   │
  UDP 987 ◄────────►│  RealConsole.discover()   DDP search/response      │
                    │        │                                          │
  TCP 997 ◄────────►│  RealConsole.reconnect()  hello → login → keys     │
                    │        │                                          │
  TCP 8000 ◄────────│  HostServer.start()  firmware router + /status    │
                    │        │                                          │
                    │  Orchestrator.run_once() ──► PortProbe(2121)       │
                    │        │                                          │
                    │  Orchestrator.watch()     poll loop + signals      │
                    └───────────────────────────────────────────────────┘
```

## Components

| Component | Responsibility | Failure mode it owns |
|---|---|---|
| `Config` / `load_config` | TOML → dataclass, defaults, path resolution | bad config exits 2 with the key name |
| `RealConsole` | discovery, login, key presses, reconnect | stale socket after a console reboot |
| `SimConsole` | same interface, scripted, no network | used by `--simulate` |
| `HostServer` | firmware-routes `/`, serves `host/`, `/status` JSON, optional redirect | port already in use |
| `PortProbe` | TCP connect to `jail_ports` | payload did not come up |
| `Orchestrator` | the sequence and the retry policy | everything above |

`RealConsole` wraps `pyps4_2ndscreen.ps4.Ps4Legacy` with `auto_close=False`, so
one login session is reused for every key press in a run. The library's default
(`auto_close=True`) reconnects per press, which added seconds to every step.
`press_ps_raw()` sends the PS button on the already-open control socket without
logging in; `wait_for_console()` and the watch offline branch use it when DDP
status or login is refused on the Welcome screen.

`reconnect()` exists because the console closes TCP sessions when it reboots.
The first run after a power-on can otherwise inherit a socket from a previous
session that looks open and is not. It re-runs discovery, drops the old socket
and logs in again; it is called once at the start of every run, not per press.

`HostServer` is started before the console is touched. If the console reaches
the browser before the host is listening, the cached page 404s and the whole run
is wasted.

## The sequence

```
power on
   │
   ├─ wait_for_console()            poll DDP until a 200 with a status code
   │
   ├─ _jail()                       already jailed? stop here
   │
   ├─ _is_game()?                   refuse unless automation.force
   │
   ├─ sleep boot_settle_seconds     let the login screen finish painting
   │
   ├─ open_browser(select_user=True)
   │     ├─ key enter               pick the user  (if select_user)
   │     ├─ if login refused: raw PS, retry the same enter
   │     ├─ sleep select_user_wait  wait for the home screen
   │     ├─ sleep nav_settle        wait for the strip to settle
   │     ├─ key right × nav_right  step once to NPXS20102
   │     ├─ key enter              open the browser
   │     └─ if a different app is foreground:
   │           key right × fallback_right, enter  (no left, no Circle)
   │
   ├─ sleep settle_seconds          cached page renders (may make no GET)
   │
   ├─ for attempt in 1..attempts:
   │     ├─ key enter (press_keys)  start the chain
   │     ├─ wait_for_jail(timeout)  poll 2121
   │     ├─ on success: wait for /notify-report (post_jail_notify_seconds timeout), key ps, drop the stale pad
   │     └─ on failure: re-open the browser and retry
   │
   └─ idle until the next poll
```

The raw PS is not decoration. On the Welcome screen the console refuses DDP
login while still accepting remote-control packets on the open socket; the raw
PS clears the screen, then the same Enter retries the login and profile
selection. PS is never sent while the console is still booting: that lets
auto-login finish first, and Enter then opens SSPI. The walk itself is one
Right from the settled home strip. There is no Left and no Circle, so a game
tile cannot be launched by a sweep.

## State machine

`/status` reports one of these. They exist for dashboards and for the retry
logic, not for the console.

| State | Meaning | Next |
|---|---|---|
| `waiting` | run started, console not found yet | `offline`, `standby`, `exploiting` |
| `offline` | no DDP answer | `waiting` on next poll |
| `standby` | console answered but is in rest mode | `waiting`; wakes only if `wake_from_standby` |
| `jailbroken` | a port in `jail_ports` is open | stays; no input sent |
| `skipped-game` | a game is running and `force=false` | `waiting` on next poll |
| `exploiting` | presses have been sent, waiting on a port | `jailbroken`, `retrying` |
| `retrying` | an attempt timed out | `exploiting` |
| `failed` | all attempts failed | `waiting` on next poll |

`jailbroken` is sticky in the sense that it is re-evaluated from the port probe
every poll; if GoldHEN dies, the next poll sees `offline` ports and starts over.

## Ports

| Port | Proto | Direction | Purpose |
|---|---|---|---|
| 987 | UDP | host → console, console → host | DDP discovery (`SRCH`, `HTTP/1.1 200`) |
| 997 | TCP | host → console | second-screen control channel |
| 1987 | UDP | local | source port for DDP searches |
| 8000 | TCP | console → host | exploit page + `/status` |
| 9090 | TCP | host → console | GoldHEN BinLoader (one ELF send only; never probed) |
| 2121 | TCP | host → console | GoldHEN FTP (jail probe; also how `app.db` was pulled) |

Only 8000 is inbound. The console initiates the page fetch; the host never
connects to the browser.

## Failure paths

| Failure | Handled how |
|---|---|
| Console reboots between polls | `status() is None` → `offline`; next poll reconnects |
| Console in rest mode | detected via DDP status, refused unless configured |
| Game running | refused unless `force=true`; pressing X on a game tile would launch it |
| Login refused | run aborts with the exception; `--pair` is the fix |
| Page does not render | `settle_seconds` too short, or the cache was cleared |
| Exploit crashes the browser | attempt loop re-opens the browser and presses again |
| Host page server dies | nothing works; the server is started once at boot and logs if the port is taken |
| Host reboots | nothing works until the service starts again; see the systemd unit |

## Deliberate non-features

- **No start-title.** It cannot launch system apps on 13.52 (see
  [protocol.md](protocol.md#why-start-title-cannot-open-the-browser)), so the
  code does not pretend to have a fast path.
- **No credential before the first jailbreak.** The credential lives on the
  console, so reading it needs code execution once. Setup is a manual
  jailbreak, then `--pair` harvests it over FTP. The console's one-time Add
  Device PIN registers the device (typed from the TV, no phone app); after
  that, logins need no PIN.
- **No update blocking.** That is a payload concern, not an orchestrator one.
