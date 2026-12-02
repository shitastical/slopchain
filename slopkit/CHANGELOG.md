# Changelog

The project did not keep a release log before 0.2.8. Entries below 0.2.8 are
reconstructed from the README, payload comments, and the working tree; they are
deliberately conservative. Dates are the dates of the recorded work, not tag
dates.

> Payload iteration now uses build numbers (`b000NN`). Entries through 0.4.0
> keep their historical version labels because those were the names shipped at
> the time; they are not used for current builds.

## host client — 2026-11-28

**A fixed `PS4_HOST` no longer pins the client to a stale address.** The address is a hint: when a request cannot
connect, the client rediscovers the console on the local /24 and switches to it. Auto-discovery stays the default
(`PS4_HOST` unset or `auto`); `PS4_HOST_STRICT=1` restores the old fail-fast behaviour. This matters for the MCP
server, which used to keep answering `Unreachable: <old address>` after DHCP moved the console.

## b00046 — 2026-11-26

**Recover the listener after a rest-mode resume; `accept()` no longer stays `EPERM`.**

### Payload

- `raise_credentials()` is one-shot: once the original credentials are saved it
  returns early, so the `EPERM` retry in the accept loop was a no-op. The
  service ran for 14.3 hours, the console resumed from rest mode, and from then
  on every `accept()` returned `EPERM` until the payload was restarted.
- Added `reapply_credentials()`, which re-applies the VDA authid and the full
  capability mask to the host process.
- The accept loop re-applies credentials on the first `EPERM`/`EACCES`; on
  repeated failure it closes the stale listener and binds a fresh one under the
  current credentials, and it retries instead of serving nothing.

### Host tools

- `PS4_HOST` now defaults to `auto`; nothing has to be configured after a DHCP
  move. Discovery also accepts GoldHEN's FTP banner as conclusive PS4 evidence,
  so a console whose payload is wedged (9103 accepts, never replies) is still
  found and can be cold-booted through 9090 instead of being invisible.
- A transport failure triggers one re-discovery and a single replay, so a moved
  address is picked up by the next command rather than after the 60 s refresh.
- `PS4_SUBNET` overrides the scanned CIDR for networks without a usable default
  route (and keeps tests off the real LAN).

## b00045 — 2026-11-25

**Make screenshots work on hardware; stop reporting a completed install as failed.**

### Payload

- SHARE is bit `0x1` in the virtual DS4 sample; `0x80000` is R1, which is what
  b00044 and earlier sent. `SHOT` held that wrong bit for 1300 ms, so the
  console never saw a SHARE press at all. It now sends `0x1` for 150 ms: a
  short press is the screenshot shortcut, a long hold records a video clip.
- `map_anon` rejects a non-page-aligned or small positive syscall result. The
  b00044 probe logged `map anon=0x16` (ENOSYS) and handed 22 to libc as a
  mapping address; the arena matrix still worked because the static probe won.
- `bgft_install_from_storage` polls `app.xml` for up to 10 s after the copy
  reaches 100%. BGFT writes the metadata after the copy completes, so b00044
  reported `INSTALL_BGFT_FAILED` for an install that had in fact succeeded.

### Host

- `slopvisor_screenshot` taps SHARE through `PAD TAP` instead of the payload's
  legacy `SHOT`, takes an optional `title_id`, scans
  `photo/NPXS20001/<TITLEID>/<bucket>/<name>.jpg` (depth 4, not 2), watches
  both the app's folder and `NPXS20001` because a frameless app's capture is
  filed under the shell, and lists the parent once so a missing title folder
  cannot stall the FTP scan. Verified on 13.52: 156 KB JPEG in 0.9 s.
- `slopvisor_kernel_log` gains `capture_seconds`: the socket stays open across
  quiet periods, so the lines a dead app leaves behind (`SIGSYS`, `App Crash`,
  coredump path) are still there when the call returns.

### Field

- ACNH00001 installed through BGFT storage: `app.pkg` 348,782,592 B, `app.xml`,
  `app.json`, `app.pbm` and the icon written; the XMB shows the tile.
- First launch reaches the app, then the user thread dies with signal 12
  (`SIGSYS`) and the shell kills the process (`App Crash ... reason=0xc`), so
  the screen stays black and the app closes without a dialog. Coredump:
  `/user/data/sce_coredumps/ACNH00001_<time>/`.

## b00044 — 2026-11-25

**Ask libc which arena it accepts; make the build survive a reboot.**

### Payload

- b00043's single `sceLibcMspaceCreate("SlopvisorProbe", g_bgft_heap, 1 MiB, 0)`
  returned NULL on hardware while the BGFT binding was correct (`register=1`),
  so `BGFT` refused init with `0x80990011` and the port was blocked.
- `probe_bgft_heap` now resolves create and destroy by NID (`-hn1tcVHq5Q`,
  `W6SiVSiCDtI`) with a name fallback, logs the owning dynlib id and both
  pointers, and tries four arenas: static 1 MiB with flags 0, static 256 KiB,
  static 1 MiB with flags 1, and a fresh anonymous mapping (syscall 477, RW,
  `MAP_PRIVATE|MAP_ANON`) outside the payload image. Each accepted probe arena
  is destroyed at once; only its base and size are kept, because IntInit
  creates its own mspace over that base and would collide with a live name.
- `ensure_bgft` hands the accepted base and size to `sceBgftServiceIntInit`.
  `BGFT` and `ERR BGFT_UNAVAILABLE` replies now end with `arena=<ptr>/<size>`,
  so the next run says which shape won without reading klog.
- The guard is unchanged: no accepted arena means IntInit is not called.
- `map_anon` reads `slopvisor_last_syscall_raw()` because `syscall()` returns
  `int` and would truncate a 64-bit mapping address.

### Host

- `file_download` defaults `max_bytes` to 16 MiB when `save_to` is given and
  1 MiB inline, instead of failing a 1.5 MB system library with "file exceeds
  the 1048576-byte limit". The MCP schema no longer supplies a 1 MiB default
  of its own, and the cap error tells the caller the limit.
- `payload/build.sh` keeps the payload SDK in
  `${XDG_CACHE_HOME:-~/.cache}/slopvisor/ps4-payload-sdk` instead of `/tmp`,
  clones it on demand, and accepts both the upstream `include/` layout (adding
  `include/freebsd-9.3`) and a built `target/include` sysroot. A console reboot
  no longer destroys the toolchain.

### Verification

- 75 pytest tests pass (30 subtests); b00044 is 2,388,992 bytes, SHA-256
  `5a7281e4e5f5ccdc7e0200449b890f3e709995332d760386862c48800f4059e7`, entry
  `0x1000`, zero undefined symbols, zero relocations.

## b00043 — 2026-11-25

**Bind BGFT on the module the loader started; probe the libc arena first.**

### Payload

- b00042 reached `sceBgftServiceIntInit` and died inside libSceLibcInternal
  (`rip=0x8000bb358`, `rax=0x58585858`) even though
  `bgft: sysmodule load 0x8000002a rc=0x00000000` had succeeded. Its log also
  showed `api: loaded /system/common/lib/libSceBgft.sprx`: after the sysmodule
  manager started BGFT, `load_bgft` still called `open_sprx`, and `dlopen` here
  is raw `sys_dynlib_load_prx` (flags 0), which maps a PRX without relocating
  it or resolving its imports. The init pointer came from that second,
  unrelocated copy, so the call ran through a GOT slot still holding loader
  fill.
- `load_bgft` no longer dlopens libSceBgft. When the sysmodule path reports
  success it enumerates dynlib ids with `sys_dynlib_get_list` (syscall 592) and
  binds every export on the id that owns `sceBgftServiceIntInit`,
  `sceBgftServiceDownloadStartTask`,
  `sceBgftServiceIntDownloadRegisterTaskByStorageEx`, or `sceBgftInitialize`.
  `sys_dynlib_dlsym` accepts kernel module ids, the same mechanism
  `load_kernel_helpers` already used. No loaded module means a logged refusal.
- `g_bgft_heap` is aligned to `0x4000` (PS4 page size) instead of 16, because
  libc keeps mspace metadata inside the arena.
- Before IntInit, `probe_bgft_heap` finds `sceLibcMspaceCreate` by the same id
  scan, creates an arena named `SlopvisorProbe` over the real heap, and
  destroys it. A NULL arena sets `0x80990011` and refuses the init instead of
  faulting; a lookup failure (`-1`) proceeds and lets BGFT call it itself.
- `BGFT` replies with `probe=` (`1` accepted, `0` rejected, `-1` skipped) and
  logs `dynlib: N modules loaded`, every bgft id hit, and
  `bgft: calling init <ptr>` immediately before the call.
- b00043: 2,388,912 bytes, SHA-256
  `43344e3038b126f706948fd026d68188e00121af952f77349029f55c22d0d285`,
  entry `0x1000`, one RWE PT_LOAD, no undefined symbols, no relocations.

### Host

- `Console.bgft()` already exposes `started`, `init` and `register`; the reply
  gained `probe` without changing the tool contract.

## b00042 — 2026-11-24

**Start libSceBgft through the sysmodule manager; make a BGFT failure survivable.**

### Payload

- b00041 still faulted: `sceKernelLoadStartModule` returns `0x80020016`
  (`EINVAL`) for every libSceBgft path on this host, so the fallback mapped the
  PRX and called into it with uninitialized globals (`rip=0x8000bb358` in
  libSceLibcInternal, fault address `0x38`, `rax=0x58585858`).
- `load_bgft` now calls `sceSysmoduleLoadModuleInternal` (`39iV5E1HoCk`) with
  `ORBIS_SYSMODULE_INTERNAL_BGFT` (`0x8000002A`), which maps **and** starts the
  module. `sceKernelLoadStartModule` remains a fallback and its start result is
  checked instead of being ignored.
- Init prefers `sceBgftServiceIntInit` (1 MiB heap), then `sceBgftInitialize` by
  name and NID (`BZ0olR8Da0g`), then `sceBgftServiceInit`. Register, start and
  progress have NID fallbacks (`nd+0DEOC68A`, `HRDHLMA9Y7s`, `5txx+w0HYOs`).
- The payload records whether the module actually started and refuses to
  resolve or call any export otherwise, so a start failure produces an error
  reply instead of a VSH crash.
- New `BGFT` command initializes the service without uninstalling anything or
  registering a task: `OK bgft ready started=… init=… register=…` or
  `ERR BGFT_UNAVAILABLE …`. Exposed as `slopvisor_bgft_probe`.
- b00042: 2,328,912 bytes, SHA-256
  `1ec5116d9667e5199a25407bc3cb49054fd2ab817ebf7fda41a2e812e8d45786`,
  entry `0x1000`, one RWE PT_LOAD, no undefined symbols, no relocations.

### Host

- `Console.bgft()` parses the probe reply into `ready`, `started`, `init` and
  `register`; the tool contract test covers the new tool.

## b00041 — 2026-11-24

**Fix the inverted BGFT readiness guard; first real increment after b00040.**

### Payload

- `cmd_install` rejected every install when `ensure_bgft()` returned success:
  the guard was `ensure_bgft() == 0 && register_storage != NULL`, so a working
  BGFT path produced `ERR INSTALL_BGFT_UNAVAILABLE`. It is now
  `ensure_bgft() == 0 || register_storage == NULL`, which rejects only a failed
  init or a missing storage export.
- b00041: 2,327,528 bytes, SHA-256
  `78aef3918f51e955713615dfd5076fec3ae55c12ceac462cc23e30e13f5f853d`,
  entry `0x1000`, one RWE PT_LOAD, no undefined symbols, no relocations.

## b00040 — 2026-11-24

**BGFT gets a started module; init runs before uninstall; build numbers
start at a declared baseline.**

**BGFT gets a started module; init runs before uninstall; payload builds are
numbered.**

### Payload

- `dlopen` in this payload is only `sys_dynlib_load_prx` (syscall 594) with an
  out module id. It maps `libSceBgft.sprx` but never runs the PRX `module_start`.
  That is why 0.4.0 faulted inside `sceBgftServiceIntInit` with no
  `bgft init rc=` line after a successful map.
- `load_bgft` now resolves `sceKernelLoadStartModule` from libkernel and calls
  it on `/system/common/lib/libSceBgft.sprx`. If libkernel refuses a second map,
  it probes module ids 1..127 for the export. `dlopen` is only the last fallback.
- Init priority is public `sceBgftInitialize`, then `sceBgftServiceInit`, then
  private `sceBgftServiceIntInit`; the chosen symbol and address are logged.
- `INSTALL` initializes BGFT before `sceAppInstUtilAppUnInstall`, so a failed
  init returns `INSTALL_BGFT_UNAVAILABLE` and leaves the installed title alone.
- BGFT `content_name` is the title id, matching ps4-ipi's working storage form.
- `build.sh` now assembles `start.S`; it previously linked
  `prebuilt/start-lnc.o`, so the source stack edit did nothing. The payload
  stack is 1 MiB.
- Build strings are `slopvisor-b000NN`. `payload/BUILD` holds the last
  successful number; successful builds increment it, write
  `payload/slopvisor-b000NN.elf`, and append number/UTC/SHA-256 to
  `payload/BUILDS.tsv`. b00040 is the declared baseline; b00041 onward is a real
  incrementing count, and the earlier version-labeled payloads are historical
  and are not counted.
- b00040: 2,327,496 bytes, SHA-256
  `8e805eb4ae8f7f1837505d08e3caca3d0bd5fdf43b234ea2cd73a6d9b3883272`,
  entry `0x1000`, one RWE PT_LOAD, no undefined symbols, no relocations.
- The b00028-b00030 artifacts were pre-numbering smoke tests and were moved out
  of the repo; do not use them.

## 0.4.0 — 2026-11-24

**Failed on console at BGFT init; kept for the install-flow design. Use b00041.**

### Payload

- `INSTALL` now registers a BGFT download task from the existing package path
  with `sceBgftServiceIntDownloadRegisterTaskByStorageEx`, starts it, and polls
  progress. It reports success only after `/user/app/<title>/app.xml` exists.
- The parameters match SSPI's working ABI: entitlement type 5, empty package
  type/subtype, `package_size` from the file, option `0x10000`, and the primary
  app slot from `sceAppInstUtilGetPrimaryAppSlot` when available (default 0).
- `CAPS` advertises `bgft`. The direct `sceAppInstUtilAppInstallPkg` call is a
  fallback only when storage registration is not exported; it cannot report a
  metadata-less install as complete.
- Build string is `slopvisor-0.4.0`; release ELF is 1,540,168 bytes, SHA-256
  `5d5d66df070581faa6a3d8da5fea95f6fa769abba6a384396022673e02fd2775`.

## 0.3.1 — 2026-11-24

**Removed `LAUNCHT` thread mode after a host crash; direct LNC only.**

### Payload

- `LAUNCHT` no longer resolves or calls `scePthreadCreate`/`scePthreadJoin`.
  The 0.3.0 thread path crashed the GoldHEN host at `rip=0` immediately after
  the resolved `pthread: create=...` log line; the payload links a
  single-threaded libc.
- The legacy `thread` token is still parsed for wire compatibility and is
  ignored with a log line. Every launch calls LNC on the command thread.
- Build string is `slopvisor-0.3.1`; release ELF is 488,240 bytes, SHA-256
  `cc4db65b9dd98754a8dff8075562f90770864b4e0dcf30700a177f5310690996`.

### Host

- `Console.launch()` always sends `LAUNCH`. The `threaded` argument was removed
  from the MCP schema and the CLI.
- `Console.upload()` now falls back to GoldHEN FTP when 9103 is unreachable and
  verifies the bytes read back from the console by SHA-256. This keeps
  `slopvisor_file_upload` usable to stage a recovery payload while the service
  is down.
- Added a regression test that `launch()` never sends `LAUNCHT`, and a contract
  test that the MCP schema does not advertise a thread mode.

## 0.3.0 — 2026-11-24

**Transactional hot reload with automatic last-good fallback.**

### Payload

- Reload evidence is atomic: handoff markers, claim, state, and `last-good` are
  written to a temp file and renamed. A failed marker/state write now writes
  `state=aborted`, clears the reload flags, and keeps the old listener serving
  instead of exiting into a replacement that would fail `bind()` with `EPERM`.
- The replacement writes `claim` before consuming the handoff, so the host can
  distinguish "never started" from "adopted the listener then hung".
- New commands: `STATE`, `COMMIT <token> <sha256>`, `PROMOTE <token> <sha256>`,
  and `ABORT <token>`. `CAPS` advertises `state,commit,promote,abort`.
- `COMMIT` authorizes disk staging; `PROMOTE` writes `last-good` and clears the
  claim. `ABORT` creates a rollback handoff through `handoff.recovery`.
- A candidate preserves the reload token across the handoff; a normal payload
  start has no token and cannot commit or promote itself.
- The accept loop retries once with raised credentials after `EPERM`/`EACCES`,
  which covers a replacement that inherits a listener from a generation whose
  process credentials were reset.
- `restore_credentials()` now reports failure and leaves the saved flag set for
  a retry instead of silently clearing it.
- Build string is `slopvisor-0.3.0`; release ELF is 490,080 bytes, SHA-256
  `55f94f0563d81e12ce3891311b9a13d500b7ede3c1fb80bf55052d016e2130b8`.

### Host

- `Console.reload()` is now a transaction, not an upload-then-reload sequence:
  1. verify a last-good fallback whose embedded build matches the live build;
  2. activate the candidate in memory only;
  3. wait for the candidate build, require its control capabilities, `COMMIT`;
  4. stage and publish `/data`, verify AutoRun, and only stage AutoRun if it is
     distinct (the two paths are aliases on this console); verify both final
     paths;
  5. `PROMOTE` and optionally read `STATE`.
- No final payload copy is changed before the candidate answers. A candidate
  that never claims the listener is automatically replaced by the verified
  last-good build. A candidate that claims but does not answer is never
  overwritten; the result says manual recovery is required.
- A failed `COMMIT` triggers `ABORT`, waits for the rollback handoff, and sends
  last-good. Failures after activation raise `ReloadError` with the observed
  `result` instead of losing the partial state.
- Preflight reports `last_good` and refuses activation without a verified
  fallback. It still uploads nothing and never contacts 9090.
- CLI prints the partial result and returns 1 on `ReloadError`; MCP returns
  `{error, result}` with `isError=true`.
- Server/package version is 0.3.0.
- MCP tools are namespaced and descriptive: `slopvisor_console_info`,
  `slopvisor_package_install`, `slopvisor_controller_tap`,
  `slopvisor_payload_reload`, and so on. The old `ps4_*` names are gone.

### Verification

- `payload/build.sh`: zero undefined symbols and zero relocations.
- `python3 -m unittest discover -s tests -v`; new tests cover preflight,
  aborted handoff, missing evidence, send failure, automatic fallback, claimed
  but hung candidate, COMMIT failure with ABORT, ABORT failure, install failure,
  alias payload paths, and refused activation without last-good.
- The 0.3.0 transaction has **not** been live-tested on the console yet. The
  first activation must be a reboot or one manual payload-menu start.

### Installer

- `tools/install.py` now publishes and hash-verifies `/data` and the AutoRun
  path, detects when they are aliases, and only stages AutoRun separately when
  it is a distinct old file.

### Documentation

- Rewrote `docs/RELOAD.md` for the atomic transaction, claims, commit/promote/
  abort, host result fields, failure matrix, and residual risks.
- Updated the runbook, protocol, architecture, field notes, README, agent
  guidance, and payload README.

## 0.2.8 — 2026-11-24

**Hot reload works without rebooting.**

### Payload

- `RELOAD` now hands the live listening descriptor to the replacement instead
  of closing it. The marker is
  `token=<u64> fd=<int> port=<int>` at `/user/data/slopvisor/handoff`.
- The replacement validates the descriptor with raw `getsockname` (syscall 32),
  checks `AF_INET` / `0.0.0.0` / port 9103, consumes the marker, and skips
  `raise_credentials()`, `socket()`, `bind()`, and `listen()`.
- `RELOAD` keeps the raised authid/caps for the replacement, removes the pad,
  writes token-tagged `state=exiting`, and calls `SYS_thr_exit` (431). If the
  syscall returns, it writes `state=failed` and does not exit the process.
- `QUIT` still closes the listener, restores credentials, and parks.
- Boot markers are written to both `/data/slopvisor-boot.txt` and
  `/user/data/slopvisor-boot.txt`; `bind` logs raw syscall return, carry flag,
  and errno.
- The build string is `slopvisor-0.2.8`; the release ELF is 484,232 bytes,
  SHA-256 `59d76fbce8435061ef179c397f464517aad18c70b4af9e0aa403eb839aa45c03`.

### Host

- `Console.reload()` is a read-only preflight by default and requires
  `allow_9090=True` to activate.
- It uploads both payload copies, downloads each, and compares SHA-256 before
  sending `RELOAD`.
- It waits for matching token-tagged `state=exiting` over FTP; a missing token
  or `state=failed` means 9090 is never touched. It no longer waits for 9103 to
  close, because the listener stays bound.
- It waits 0.5 s after exit evidence for asynchronous `thr_exit`, then sends the
  ELF to 9090 as the first and only contact with that port. It never probes
  9090 with a bare connection.
- `PING`/`info`/`doctor` compare the live build with the local ELF and report
  `build_matches_local` / a build warning instead of silently trusting a stale
  in-memory build.
- `slopvisor_payload_reload` MCP tool and `reload --allow-9090` CLI command;
  `allow_9090` is required and must be explicitly approved.
- Pad connect waits 2.5 s for the assignment sheet before one Cross tap, and
  reports that a handle alone does not prove profile acceptance.
- Server/package version is 0.2.8.

### Verification

- Live `0.2.8 -> 0.2.9-test -> 0.2.8` on the console, no reboot:
  - token `1701069902677`, handoff fd 24, inherited fd 24, pid 46;
  - token `1701069916484`, handoff fd 24, inherited fd 24, pid 46;
  - `doctor` 6/6 green after the return to 0.2.8.
- 58 unit tests pass; `compileall` and `git diff --check` pass.
- No console freeze in the failed 0.2.7-test attempt or either successful
  reload. `/data/acnh` was not written.

### Documentation

- Added `docs/ARCHITECTURE.md`, `docs/RELOAD.md`, `docs/FIELD-NOTES.md`,
  `docs/RUNBOOK.md`, and this changelog.
- Updated `README.md`, `docs/PROTOCOL.md`, `payload/README.md`, and
  `docs/AGENTS.md` for the handoff design, exact formats, recovery, and the
  no-rollback caveat.

## 0.2.7-test — experimental, not deployable

- Throwaway test build used to attempt the first hot reload from 0.2.6.
- Still used close-then-rebind; the replacement's `bind()` failed `EPERM`
  (`errno=1`). It cannot reload to a handoff build.
- Kept only as a local artifact; do not use as a reload source.

## 0.2.6 — reconstructed

- Host-side RELOAD orchestration that waited for 9103 to close and then sent the
  new ELF to 9090.
- This is the design the 0.2.7-test attempt exposed as fundamentally unable to
  rebind in GoldHEN's host process.

## 0.2.5 — reconstructed

- Introduced the `RELOAD` command and reload-state evidence.
- Unsafe as a hot-reload source: it restored credentials before the replacement
  started, and the replacement still needed `bind()`.

## 0.2.4 — reconstructed

- Kept polling the kernel log after a read error instead of abandoning the 10 s
  handle wait.
- Latched AddDevice off after an unaddressable device so retries could not leave
  extra orphaned virtual pads.
- Improved pad assignment retry behavior.

## 0.2.3 / 0.2.2 — reconstructed

- Earlier payload iterations kept as local rollback copies
  (`/tmp/slopvisor-0.2.3.elf`, `/tmp/slopvisor-0.2.2-remote.elf`).
- No handoff support.

## 0.2.1 — reconstructed

- Fixed listener startup and added automatic console discovery.
- Last git commit before the 0.2.8 working tree:
  `0e1dcd3 Fix 0.2.1 listener startup and add automatic console discovery`.

## 0.1.0 — reconstructed

- Initial payload, installer, MCP server, virtual pad, screenshots, FTP, and
  application control.
- Payload and installer backup remain on the console.
