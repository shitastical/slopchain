# Adding another firmware

Three independent layers decide whether a firmware works. Add them in this
order; do not call a firmware supported until all three are checked on real
hardware.

| Layer | What it controls | Where |
|---|---|---|
| 1. Browser route | Which exploit page the console is allowed to load | `slopbreak/autojb.py`, `slopbreak/host/<route>/` |
| 2. XMB navigation | Which tile gets focus and whether X opens it | `slopbreak/config.toml`, `slopbreak/docs/tile-map.md` |
| 3. slopkit payload | Pad, screenshot, FTP, installs, pairing | `slopvis.py`, `slopkit/payload/` |

The browser chain and the slopkit payload are deliberately separate. A new
firmware can boot GoldHEN through the browser while pad/screenshot/FTP support
is still absent; `slopvisor` must refuse to inject the 13.52 ELF into a kernel
it was not built for.

## 1. Browser route

Firmware is encoded as `major * 100 + minor` (`13.52 -> 1352`). The parser
accepts both User-Agent forms, `PlayStation 4 13.52` and
`PlayStation 4/14.02`, and the console's `system-version` is used when there is
no UA yet.

Edit `slopbreak/autojb.py`:

1. Extend `firmware_code()` / `firmware_from_ua()` if the new firmware uses a
   UA form not already covered.
2. Extend `route_for_firmware()` with the new range. Keep unsupported ranges
   explicit; do not route an unknown firmware to `relapse` just to make the
   request succeed.
3. Add `slopbreak/host/<route>/` with:
   - `index.html` that starts the chain on load (no button to tap);
   - the chain's JavaScript and `ps4_offsets.js` / `patches/*.bin` it needs;
   - `cache.appcache` listing every cached file;
   - `goldhen.bin` only if that chain needs it;
   - `NOTICE.md` with the upstream source and license.

Every cached entry is hashed by the host. The manifest must be served as
`text/cache-manifest`, always `200`, never `304`. If the chain requires a
different AppCache contract, fix the host first; a firmware route that cannot
survive a reload is not finished.

Add tests in `slopbreak/tests/test_router.py` for:

- the firmware code and both UA spellings;
- the exact route for the new range, and the refusal page for every gap;
- a restored tab from another firmware being re-routed through `/`;
- the new entry page returning the expected no-UI bootstrap;
- AppCache MIME, hashing, and no-304 behavior.

Run:

```bash
cd slopbreak
../.venv/bin/python -m unittest discover -s tests -v
```

## 2. XMB navigation

The browser is a system title (`NPXS20102`); DDP `start-title` refuses it on
13.52, so the service walks the home screen. The tile position is derived from
the console's own `app.db`, not from a screenshot. See
[`tile-map.md`](tile-map.md).

For a new firmware:

1. Run `slopvisor setup` once to patch the browser to **Enable GoldHEN** and
   slot 3, or derive the index with `--derive-index` and a manual `app.db`.
2. Record the restored focus and folder state. The normal path is one Right
   from the home screen; the fallback repeats one Right. There is no left
   movement and no Circle in the normal path.
3. If the firmware restores into a folder or a different focus, fix the
   navigation model rather than adding blind Left presses. A Left can land on a
   game tile and launch it.
4. Set `nav_right` / `nav_fallback_right` in `config.toml` only after checking
   `app.db` on that console. `nav_left` and `nav_fallback_left` stay `0`.
5. Verify with a real cold boot: page request, then GoldHEN FTP `2121`.

The Welcome screen ("press the PS button to use the controller") does not
answer DDP login. `slopvisor` sends a raw PS packet on the open DDP socket to
clear it, then performs the normal login and walk. If a firmware changes that
screen, the raw-PS fallback is the first thing to re-check.

## 3. slopkit payload

`slopvis.py` has `KIT_FIRMWARE = "13.52"`. The gate in `start_kit()` refuses to
stage or send `slopkit/payload/slopvisor.elf` on any other firmware. Keep that
gate until the payload has real offsets for the target kernel.

To port it:

1. Add the firmware's kernel offsets to the payload sources, following the
   existing 13.52 tables in `slopkit/payload/main.c` and the build notes in
   `slopkit/payload/README.md`. Offsets are not portable between kernels.
2. Build a separate ELF for that firmware. Do not overwrite the 13.52 ELF.
3. Select the ELF by firmware. The current code assumes one `KIT_FIRMWARE` and
   one path; a real port needs a firmware-to-ELF map in `slopvis.py`.
4. Keep `slopvisor setup/kit/capture/pair` refusing mismatched payloads until
   the new ELF is verified on hardware.
5. Re-check the service protocol (`PAD`, `SHOT`, FTP) against
   `slopkit/docs/PROTOCOL.md`; a new kernel can change syscall numbers and
   structure layouts even when the offsets look right.

Minimum hardware proof for a new firmware:

- browser route serves the right page and the chain reaches GoldHEN;
- XMB walk opens the browser from a cold boot;
- GoldHEN FTP `2121` opens;
- slopkit `9103` answers and `PAD STATUS` works;
- one screenshot is decoded on the host;
- the final PS closes the browser and the console returns to the home screen.

Until every line above is observed, mark the firmware "upstream-supported, not
tested here" in the matrix. Do not add it to the verified row.
