# Finding the tile

The home-screen walk is the part people get wrong, because the obvious approach
— "press right N times" — breaks the moment a tile is added or removed. This
project derives the path from the console's own tile database instead.

## Why not start-title

`start_title("NPXS20102")` does not launch the browser, and it does not fail
loudly either: the legacy connection answers with an ACK (`0x0b`) and the
console drops the request.

Measured on 13.52 (2026-12-01), console at the home screen, an HTTP listener on
`:8000`, one packet per test:

| request              | response                          | result after 20 s |
| -------------------- | --------------------------------- | ----------------- |
| `NPXS20102` plain    | `0c000000 0b000000 0b000000` ACK   | no launch         |
| `NPXS20102` + 8-byte trailer 1 / 0xff | same ACK        | no launch         |
| `NPXS20102` length 0x10 / 0x20        | same ACK        | no launch         |
| `NPXS20102` type 0x0b                 | no response     | no launch         |
| `NPXS39041` (Store)  | `0c000000 12000000 00000000`       | refused           |
| `NPXS20111` (Library)| no response                       | refused           |

Nothing fetched the listener and `running-app-titleid` stayed empty for the
whole window, so the browser process never started. The ACK only confirms the
packet parsed. This is the trap: `_handle_response()` in the library treats
`0x0b` as success, so a caller that trusts it believes it launched something.

A direct launch does exist, but on the console side only:
`sceSystemServiceLaunchWebBrowser(uri, NULL)` in `libSceSystemService`, and
`sceShellUIUtilLaunchByUri` for shell deep links. Both need code running on the
PS4, which is exactly what we do not have before the browser opens. No packet
in the second-screen protocol reaches them.

So for a cold boot the only path is the XMB. What the tool can do is stop
*assuming* where the browser is: see the verification section below.

### What the console actually says

On an authenticated socket the reply is not the short ACK. It is the same
`0x25` the first version of this project saw, and it is a real answer:

```
18010000 25000000 00000000 00000000 "NPXS20102" ...   (288 bytes)
```

The console puts up a dialog reading **"Cannot find this application."** The
shell reached its app lookup and had nothing to boot. The DB row says why:

| field       | browser `NPXS20102` | a game `QUAK03000`     |
| ----------- | ------------------- | ---------------------- |
| `contentId` | empty               | `IV0000-QUAK03000_...` |
| `linkUri`   | empty               | empty                  |
| `#_size`    | 0                   | 14168064               |
| app id      | absent              | present                |

The browser is a **VSH built-in**, not an installed package. Its tile runs a
shell command (which is why pressing X works) while `start_title` boots
packages from the app DB. Games launch because they are packages; the browser
has nothing for the launcher to find. The launch primitive that does work on a
built-in, `sceSystemServiceLaunchWebBrowser`, is a shell/console API, and no
message in this protocol carries a shell URI.

### The row is not missing anything

`/system_ex/app/NPXS20102/sce_sys/param.sfo` on the console reads:

```
TITLE      = 'Internet Browser'
TITLE_ID   = 'NPXS20102'
CATEGORY   = 'gdi'
FORMAT     = 'obs'
CONTENT_ID = ''
```

and the directory holds `sce_sys` only: `icon0.png`, `param.sfo`,
`pronunciation.xml`. There is no `eboot.bin`. For contrast, Settings
(`NPXS20001`, `gdf`) and Video Edit (`NPXS20103`, `gda`) both have one, and
both are launchable. The browser and Capture Gallery (`NPXS20104`, `gdi/obs`)
are VSH built-ins with no executable at all; their tiles are drawn from
`app.db` but the code lives in the shell, not in a bootable package.

So `app.db` already contains the right row on a stock console — same title id,
same `gdi`, same empty `contentId`, same `FORMAT=obs`. Adding an app id or a
content id cannot create an executable, and repointing `_org_path` at a real
binary would boot *that* binary, not the browser. The launch fails before the
DB matters.

Backups of the live DB are kept outside the repo (they contain account data):
`/user/app/app.db`, pulled to `~/Desktop/ps4-db-backup/app.db.<timestamp>.bak`
with a SHA-256 and `PRAGMA integrity_check` before any experiment.

## The database

The home screen layout lives in:

```
/system_data/priv/mms/app.db
```

Pull it over GoldHEN's FTP (this is why `2121` is in `jail_ports` — once
GoldHEN is up, the console hands you the file):

```bash
curl -s -o /tmp/app.db ftp://192.168.0.2:2121/system_data/priv/mms/app.db
```

Tables:

```
tbl_appbrowse_0430315945   tbl_appbrowse_0430315946
tbl_appinfo                tbl_info_0430315945 / _0430315946
tbl_addon_0430315945 / _0430315946
tbl_cmdfunc                tbl_version
```

`tbl_appbrowse_*` is the browse list: one row per tile, ordered for display.
The suffix is a schema/build id and differs between firmware; list the tables
and use whichever `tbl_appbrowse_*` is populated rather than hard-coding it.

## The query

```bash
sqlite3 -header -column /tmp/app.db \
  "SELECT titleId, titleName, sortPriority
     FROM tbl_appbrowse_0430315946
    WHERE sortPriority < 100
    ORDER BY sortPriority;"
```

Result on this console:

```
titleId    titleName                       sortPriority
---------  ------------------------------  ------------
NPXS39041  Store                           6
SRCH00001  Super Simple Package Installer  8
NPXS20102  Enable GoldHEN                  10
```

Rows at priority ≥ 100 are library entries that do not sit on the main row
(Capture Gallery, What's New). Everything below 100 is the visible strip, in
order.

## The arithmetic

- The browser is at priority 10, and there are exactly **two** tiles below it
  (6 and 8).
- From the home screen the walk presses Right once (`nav_left = 0`,
  `nav_right = 1`). X lands on `NPXS20102`. There is no Circle and no PS in the
  normal path.
- A different foreground app after X triggers the explicit fallback, which
  repeats the one-Right path. There is no left movement.

`NPXS20102` is the system Internet Browser. Its `titleName` is `Enable GoldHEN`
here because it was renamed on the console — the automation does not care about
the name, only the position the DB implies.

## Re-deriving after a change

If you install a homebrew app, add a folder, or change themes:

1. Pull `app.db` again (it is rewritten when the home screen changes).
2. Re-run the query.
3. `nav_right` = 1 for the restored focus one tile before the browser;
   `nav_fallback_right` = 1 as a repeat.
4. Keep `nav_left = 0` and `nav_fallback_left = 0`; the package never moves
   left, normal or fallback.

Or let the component do it: `python slopbreak/autojb.py --derive-index --host <console-ip>`
reads `app.db` over FTP (the console must be jailbroken), counts the
top-level visible tiles below `NPXS20102`, and writes `nav_left`/`nav_right`
into the config. It only reads the database; no rows are written and no tile
moves. Run it once per console, or again after reordering.

## Forcing slot 3 on any console

`python slopbreak/autojb.py --patch-browser-slot --host <console-ip>` rewrites `app.db`
so `NPXS20102` is the **third** top-level visible tile, keeping every other
tile in its current order. It only changes `sortPriority`; when there is no
integer gap between slots 2 and 3 it shifts the tiles after the browser up by
the smallest amount, which preserves their relative order. Slot 3 is
deliberate: slots 1-2 are known to make the browser load slowly enough that
GoldHEN does not trigger reliably.

The command reads the DB over FTP, so the console must be jailbroken. It stores
`app.db.pre_slot3_<timestamp>` on the console and a copy in
`~/Desktop/ps4-db-backup/` before writing, verifies the upload byte-for-byte,
and does nothing if the browser is already third. Reboot afterwards so the
shell loads the new order. `--dry-run` prints the plan without writing.

## Caveats

- **Folders** are separate top-level tiles (for example `[HOMEBREW GAMES]`
  at priority 23). Opening one hides the strip until it is exited, so a
  restored *inside-a-folder* boot needs a deliberate folder-exit model; the
  current one-Right path assumes the home strip. The browser itself must stay
  top-level; if it is moved inside a folder, position arithmetic no longer
  describes it and you must remove it from the folder.
- **Add-ons / `tbl_addon_*`** can inject entries into the strip on some
  firmwares. If the query and the screen disagree, dump the table and look for
  rows with a non-null position.
- **Multiple `tbl_appbrowse_*` tables**: the populated one is the live one; the
  other is a previous schema left behind by a firmware update.
- The DB tells you the **order**, and the order is what was verified on
  hardware. It is not a documented Sony contract; treat it as strong evidence,
  not gospel.

## Verification, not assumption

A hardcoded `nav_right` is only correct for one console. Two signals make the
walk checkable instead:

- `running-app-titleid` in the DDP status reports games reliably (the failure
  mode that matters: X landed on a game).
- The host page server sees the browser's GET when the page actually loads, but
  a cached page can make that GET disappear. The jail probe is the final check.

Anything else in the foreground is treated as untouchable: `_is_game()` returns
True for *any* title id other than `NPXS20102`, because homebrew ids
(`QUAK03000`, `LAPY20009`, ...) do not use the `CUSA` prefix. Sending keys while
an unknown app is foreground is how you launch a game by accident.

## Why one Right is the normal path

The browser is slot 3 and the verified boot lands on the home strip with the
focus one tile left of it. One Right is the shortest path and the one measured
at 31 s. The old clamp (37 Lefts then Right) is no longer the normal path; it
was slow and could land on a game tile while sweeping. The explicit fallback
remains for the one signal DDP can still report: a different foreground app
after X.

This is still focus-dependent. A console that restores inside a folder, on an
activity card, or on the last game's tile needs a different model, not a blind
Left sweep. Verify the strip against `app.db` after any reorder.
