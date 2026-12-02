# Tuning

Every number in `[automation]` exists because something was too slow or too
fast on a real console. This is what each one does, what the current default is,
and how it fails.

## Measured on 13.52

The last complete cold boot measured **38 s** from DDP detection to GoldHEN FTP
(2026-12-02): detection at `01:52:16`, control port at `01:52:18`, FTP at
`01:52:54`. That run used the old left clamp. The current folder-exit/clamp
path has not yet been cold-boot verified end-to-end.

The earlier full runs (58 s, 61 s, 49 s) are preserved in
[../PROOF.md](../PROOF.md) and [../../TECHNICAL.md](../../TECHNICAL.md).

## The knobs

| Setting | Default | Raise it when | Lower it when |
|---|---|---|---|
| `boot_settle_seconds` | 1 | the walk starts before the login screen paints and X does nothing | you have measured a faster boot — do not guess |
| `select_user_wait_seconds` | 1 | PS is pressed before the home screen appears | the home screen is reliably up sooner |
| `settle_seconds` | 4 | the page is still white when X arrives | the page is reliably interactive sooner |
| `key_delay_seconds` | 0.2 | a right press or X is dropped | the shell keeps up with a shorter gap |
| `nav_delay_seconds` | 0.05 | taps are dropped during the fallback clamp | — |
| `nav_left` | 10 | your strip is longer than 10 tiles; clamp from leftmost | never; it is a clamp |
| `nav_right` | 2 | a tile was added below the browser | a tile below the browser was removed |
| `nav_fallback` | true | — | you want a miss to fail instead of sweeping |
| `nav_fallback_left` | 10 | your strip is longer than 10 tiles | never; it is a clamp |
| `nav_fallback_right` | 2 | a tile was added below the browser | a tile below the browser was removed |
| `jail_timeout_seconds` | 45 | the chain is slow on your console (watch for 40 s+) | you want faster retries and the chain is reliably under 25 s |
| `attempts` | 3 | the chain is flaky | you want a single try per boot |
| `retry_delay_seconds` | 2 | the browser needs longer to recover after a crash | — |
| `poll_seconds` | 1 | you want quieter logs | you want faster pickup after power-on |
| `console_wait_seconds` | 180 | `--once` gives up before a slow boot | — |

## How to tune without guessing

Run once with `-v` and read the timestamps. Every phase logs its own line:

```text
INFO  console ...: 200 / None          <- t0
INFO  picking the user ...             <- t0 + boot_settle
DEBUG Login Successful
INFO  home screen: left x10, right x2, X  <- after select_user_wait
INFO  jailbreak is up ... in 38s
```

If the gap between two lines is bigger than the config value, the console was
slow, not the config. If the walk starts and nothing happens, the config is too
small for this console.

## Navigation and the cached page

The normal path is **Circle (leave folder), PS + Circle (close the quick menu),
then clamp left and Right twice**. The clamp is required because a restored
folder or focus can put the browser at an unknown distance. If DDP reports a
different foreground app after X, `nav_fallback` repeats the clamp and two
Rights.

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

The browser chain itself is roughly 20 s of the 38 s run. The remaining time is
boot settle, user selection, XMB key latency and the host page. The 30 s target
is not proven; the next measurement has to be a full cold boot with the
folder-exit/clamp path and the local start page already primed.
