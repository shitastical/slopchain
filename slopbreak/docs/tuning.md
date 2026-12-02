# Tuning

Every number in `[automation]` exists because something was too slow or too
fast on a real console. This is what each one does, what the current default is,
and how it fails.

## Measured on 13.52

The latest complete run measured **31 s** from DDP detection to GoldHEN FTP
(2026-12-02 04:27:23–04:27:53) with the current right-only path
(`nav_left = 0`), login-refusal raw-PS fallback, immediate PS, and stale-pad
cleanup.

```text
04:27:23 console 192.168.0.2: 200 / None
04:27:24 selecting the user at the login screen
04:27:29 home screen: right x1, X
04:27:53 jailbreak is up (port 2121 open) in 31s
04:27:53 leaving the browser (PS)
```

The page was served from AppCache, so there is no GET line. The earlier full
runs (61 s, 58 s, 49 s, 35 s) are preserved in [../PROOF.md](../PROOF.md) and
[../../TECHNICAL.md](../../TECHNICAL.md). The sub-30 target is close but not
consistently proven: this run was 1 s over.

## The knobs

| Setting | Default | Raise it when | Lower it when |
|---|---|---|---|
| `boot_settle_seconds` | 0.3 | the walk starts before the login screen paints and X does nothing | you have measured a faster boot — do not guess |
| `select_user_wait_seconds` | 0.3 | PS is pressed before the home screen appears | the home screen is reliably up sooner |
| `settle_seconds` | 4 | the page is still white when X arrives | the page is reliably interactive sooner |
| `key_delay_seconds` | 0.15 | a right press or X is dropped | the shell keeps up with a shorter gap |
| `nav_delay_seconds` | 0.05 | taps are dropped during a fallback press | — |
| `nav_left` | 0 | you want the legacy left clamp (slower) | keep it at 0 for right-only |
| `nav_right` | 1 | a tile was added below the browser | a tile below the browser was removed |
| `nav_fallback` | true | — | you want a miss to fail instead of sweeping |
| `nav_fallback_left` | 0 | — | keep at 0; there is no left movement |
| `nav_fallback_right` | 1 | a tile was added below the browser | a tile below the browser was removed |
| `jail_timeout_seconds` | 45 | the chain is slow on your console (watch for 40 s+) | you want faster retries and the chain is reliably under 25 s |
| `attempts` | 3 | the chain is flaky | you want a single try per boot |
| `retry_delay_seconds` | 2 | the browser needs longer to recover after a crash | — |
| `poll_seconds` | 0.25 | you want quieter logs | you want faster pickup after power-on |
| `post_jail_notify_seconds` | 0 | you deliberately want the slopbreak toast before the browser closes | keep at 0: PS must close the browser immediately |
| `console_wait_seconds` | 180 | `--once` gives up before a slow boot | — |

## How to tune without guessing

Run once with `-v` and read the timestamps. Every phase logs its own line:

```text
INFO  console ...: 200 / None          <- t0
INFO  picking the user ...             <- t0 + boot_settle
DEBUG Login Successful
INFO  home screen: right x1, X       <- after select_user_wait + nav_settle
INFO  jailbreak is up ... in 31s
```

If the gap between two lines is bigger than the config value, the console was
slow, not the config. If the walk starts and nothing happens, the config is too
small for this console.

## Navigation and the cached page

The normal path is **select the profile, wait for the strip, then Right once
and X**. There is no Circle and no PS in the walk. If DDP reports a different
foreground app after X, `nav_fallback` repeats the one-Right path. The package
never moves left, so `nav_left` and `nav_fallback_left` stay at 0.

On the Welcome screen ("press the PS button to use the controller") DDP login
is refused. The service sends a raw PS packet on the open control socket and
retries the same Enter; that fallback is what clears the screen without a real
controller. Do not send PS while the console is still booting: auto-login can
finish before the pending Enter, and Enter then opens SSPI instead of the
profile screen.

A missing HTTP GET is **not** a navigation failure. The PS4 restores the local
page from AppCache without contacting the host, so the service waits for the GET
only briefly and then lets the jail probe decide. If you make the GET the only
success test, every cached boot will run a pointless fallback sweep and may
press X on a different tile. If you change `nav_right`, verify it against the
console's own `app.db` with `--derive-index`; do not guess.

## What not to tune

- Do not shorten `settle_seconds` to "save time". Being early can mean the
  chain never starts and the attempt loop wastes the full `jail_timeout`.
- Do not enable `force` to "make it more reliable". It closes a running game.
- Do not make the fallback the normal path. It exists for a different initial
  focus, not as the boot route.

## Expected best case

The browser chain itself is roughly 23 s of the 31 s run. The remaining time is
the 0.3 s boot settle, the 0.3 s profile wait, the 0.9 s strip settle, and the
DDP key/login latency. The sub-30 target is not proven: this run was 1 s over.
The next measurement has to be a full cold boot with the same path; do not trim
values blindly to chase the last second.
