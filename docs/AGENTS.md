# Using slopvisor from an AI agent

The MCP tools are intentionally small and composable. Prefer one
`slopvisor_sequence` over a dozen separate round trips when the steps are known.

## First contact

1. `slopvisor_console_info` — confirm the build and that `pad` and `shot` are present.
2. `slopvisor_controller_status` — see whether a virtual pad already exists.
3. `slopvisor_controller_connect` once. It attaches the pad and, by default, taps Cross to
   answer the console's controller-assignment prompt. Do not connect again on
   every step. If a game is already running, pass `assign: false`; the default
   tap is a real Cross press.

If `slopvisor_console_info` returns `Unreachable`, the console is off, GoldHEN has not started
the payload, or `PS4_HOST` is wrong. Do not retry in a tight loop.

## Input

- Use `slopvisor_controller_tap` for menus and one-shot actions. `cross`, `circle`,
  `options`, `up`/`down`/`left`/`right` are the common ones.
- Use `slopvisor_controller_set` then `slopvisor_controller_run` to hold a direction or trigger. The
  duration is capped at 60 seconds.
- Always call `slopvisor_controller_neutral` before finishing a run that set a held state.
- `slopvisor_controller_tap` blocks the service for the hold duration. Keep holds short
  unless the game needs a long press.
- The virtual pad is a real system controller. A stray Cross can select
  something in the game. Check the screen before blind input.

## Seeing the result

`slopvisor_screenshot` returns an image content block. It triggers the system SHARE
shortcut, waits for the file, and fetches it over FTP. If it errors:

- `PAD_UNAVAILABLE`: deploy the 0.2 payload and check the log.
- `no screenshot appeared`: run `slopvisor_controller_connect`, verify the console's SHARE
  shortcut, and check that FTP is enabled on 2121.

A screenshot is a fresh capture, not a cached frame. Do not call it in a tight
poll loop; wait for the action to settle first.

## Logs and files

- `slopvisor_service_log` is the service's ring buffer; it shows what slopvisor did.
- `slopvisor_kernel_log` is the kernel/system stream from GoldHEN (port 3232). Use it for
  loader failures and crashes. It is a bounded one-shot read; do not poll it.
- `slopvisor_file_list` and `slopvisor_file_download` use FTP. Download app logs/configs directly;
  text comes back inline. Pass `save_to` for binaries.
- `slopvisor_directory_create`, `slopvisor_file_move`, `slopvisor_file_delete` and `slopvisor_directory_remove` manage build staging.
  Destructive calls need `confirm: true`; delete is file-only and rmdir is
  empty-directory-only. The shared path guard denies `/data/acnh`.

## Install and launch

- `slopvisor_package_install` uploads and installs in one call. Pass `launch: true` to launch
  the title returned by the installer, or a title id string for a title already
  installed.
- The upload is SHA-256 verified by the service. A mismatch is an error; do not
  launch anyway.
- `slopvisor_app_wait` is chunked by the host, but it still occupies the service for up
  to 10 seconds at a time. Do not run it and then try to tap in parallel.
- `slopvisor_app_kill` with no title or app id is an error by design.

## Suggested port loop

1. `slopvisor_console_info`, `slopvisor_controller_connect`.
2. `slopvisor_sequence`: install + launch + a short wait + screenshot.
3. Inspect the screenshot.
4. Send only the inputs the screen calls for; screenshot again.
5. On a crash, `slopvisor_service_log` and `slopvisor_app_status`; relaunch.
6. Finish with `slopvisor_app_kill` (or leave the game running if the user asked) and
   `slopvisor_controller_disconnect`.

## Payload updates and reboots

A payload update is not a normal tool call. `slopvisor_payload_reload` without `allow_9090`
is read-only preflight; `allow_9090: true` activates the ELF in memory and must
only be used after the user explicitly approves it.

1. `slopvisor_console_info`; check `build_matches_local` and that `capabilities` contains
   `reload`.
2. `slopvisor_payload_reload` with `allow_9090: false`. Nothing is uploaded and 9090 is not
   contacted. Require `ready: true` and a non-null `last_good`.
3. Ask the user before using `allow_9090: true`. Preflight leaves the console
   untouched; activation briefly has no acceptor on 9103.
4. Read the result, including `activated`, `committed`, `promoted`,
   `rolled_back`, and `manual_recovery_required`. Do not treat HTTP/CLI exit 0
   as the whole story; partial failures return a result and exit 1.
5. If `manual_recovery_required` is true, stop. Reboot or start a known-good
   payload from GoldHEN's payload menu. Never inject a second ELF over a
   candidate that claimed the listener.
6. The first activation of 0.3.0 cannot be a hot reload; use the payload menu
   or a reboot. 0.2.8 cannot complete the 0.3.0 COMMIT/PROMOTE transaction.
7. `RELOAD` keeps the host process at raised credentials. Tell the user a
   reboot is needed for a full credential restore.

Never open a bare connection to 9090. GoldHEN treats an empty connection as a
failed payload. Never wait for 9103 to close during a reload; the descriptor is
handed off and the port stays bound. See `RELOAD.md` and `RUNBOOK.md`.

If `slopvisor_console_info` reports a live/local mismatch but 9103 answers, the console is
running an old in-memory build. Do not trust pad or screenshot results until it
is reloaded or rebooted.

## Safety

- This server has no authentication. Never expose it to the internet.
- Do not uninstall titles or overwrite console files unless the user asked.
- `/data/acnh` is user data and is not part of slopvisor. Do not delete it.
- Treat console paths as absolute (`/data/...`, `/user/data/...`), not host
  paths. The host and console filesystems are different.
