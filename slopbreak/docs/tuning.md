# Tuning

Every number in `[automation]` exists because something was too slow or too
fast on a real console. This is what each one does, what the measured value was,
and how it fails.

## Measured on 13.52

From the two cold boots in [../PROOF.md](../PROOF.md):

| Phase | Measured | Set by |
|---|---|---|
| console answers → start of walk | 10 s | `boot_settle_seconds` |
| login round trip | 4 s | library |
| X on user screen → PS | 8 s | `select_user_wait_seconds` |
| clamp + two rights | ~3 s | `nav_left`, `nav_right`, `nav_delay_seconds` |
| X on tile → page press | 6 s | `settle_seconds` |
| page press → GoldHEN | 16–23 s | exploit chain (not tunable) |
| **total** | **58–61 s** | |

## The knobs

| Setting | Default | Raise it when | Lower it when |
|---|---|---|---|
| `boot_settle_seconds` | 10 | the walk starts before the login screen paints and X does nothing | you have measured a faster boot — do not guess |
| `select_user_wait_seconds` | 8 | PS is pressed before the home screen appears, so the walk runs on the user screen | the home screen is reliably up sooner |
| `settle_seconds` | 6 | the page is still white when X arrives (chain never starts) | the page is reliably interactive sooner |
| `key_delay_seconds` | 0.55 | a right press or X is dropped | — 0.55 is already fast |
| `nav_delay_seconds` | 0.05 | taps are dropped (unlikely; the shell keeps up) | — |
| `nav_left` | 35 | your strip has more than 35 tiles | never below your strip length; it is a clamp |
| `nav_right` | 2 | a tile was added below the browser | a tile below the browser was removed |
| `jail_timeout_seconds` | 45 | the chain is slow on your console (watch for 40 s+) | you want faster retries and the chain is reliably under 25 s |
| `attempts` | 3 | the chain is flaky | you want a single try per boot |
| `retry_delay_seconds` | 3 | the browser needs longer to recover after a crash | — |
| `poll_seconds` | 10 | you want quieter logs | you want faster pickup after power-on |
| `console_wait_seconds` | 180 | `--once` gives up before a slow boot | — |

## How to tune without guessing

Run once with `-v` and read the timestamps. Every phase logs its own line:

```
INFO  console ...: 200 / None          <- t0
INFO  picking the user ...             <- t0 + boot_settle
DEBUG Login Successful
INFO  home screen: left x35, right x2  <- after select_user_wait
INFO  attempt 1/3: pressing enter ...  <- after settle_seconds
INFO  jailbreak is up ... in 58s
```

If the gap between two lines is bigger than the config value, the console was
slow, not the config. If the walk starts and nothing happens, the config is too
small for this console.

## The two numbers that are not timings

**`nav_left` is a clamp.** It must exceed the number of tiles in the strip so
that the walk always starts from the leftmost one. Making it "exactly right" is
a pessimisation: you would have to know boot focus. Leave it large.

**`nav_right` comes from the database.** `--derive-index` reads the order and
writes both values; `--patch-browser-slot` instead forces `NPXS20102` to slot 3
and leaves the walk at a fixed two presses. See [tile-map.md](tile-map.md). If
you change it by trial and error you will eventually press X on a game tile and
launch a game at boot.

## What not to tune

- Do not shorten `settle_seconds` to "save time". The page render is the one
  step where being early means the chain never starts and the attempt loop
  wastes 45 s.
- Do not enable `force` to "make it more reliable". It closes a running game.
- Do not set `poll_seconds` below ~5. Each poll is a DDP round trip and a TCP
  probe; faster polling does not make the boot faster, it just starts the run
  sooner after power-on — and 10 s was already within one poll of the console
  answering.

## Expected best case

Under about 50 s is not achievable on this console without touching the
orchestration: ~29 s is deliberate settle time and ~16–23 s is the exploit.
The only real lever is a faster chain in `host/`, not a faster orchestrator.
