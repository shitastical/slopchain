# Field notes: PS4 / GoldHEN platform findings

These are the low-level observations that make slopvisor work. They are written
down because most are not in public API docs, and because a future change that
violates one of them will look like a random console freeze.

Confidence labels: **observed** = reproduced on the console or in a build;
**documented** = stated by an SDK/source comment in this repo; **open** = not
proven.

## 1. The payload is a thread, not a process

**Observed.** GoldHEN's 9090 BinLoader and elfldr inject the ELF into an
existing VSH process. `getpid()` is the host's pid. In the live reload test,
`PING` reported pid 46 before and after two payload replacements.

**Documented.** The host differs by launch path: GoldHEN's Payloader runs inside
`ScePartyDaemon`; elfldr runs inside `NPXS21016` (`SceSpZeroConf`). That is why
boot markers are written to both `/data/slopvisor-boot.txt` and
`/user/data/slopvisor-boot.txt`.

**Consequence.** `exit()` or returning from `main` kills the host and wedges the
loader. `QUIT` parks the thread; `RELOAD` uses `SYS_thr_exit` (431). The payload
must not assume it owns the process, its signal handlers, or its credentials.

## 2. Flat ELF loader constraints

**Observed.** The 9090 loader maps the image and jumps to `e_entry`; it resolves
no imports and applies no relocations. The shipped ELF is:

- ELF64 x86-64, `DYN`, entry `0x1000`;
- one `PT_LOAD` with flags `RWE` at vaddr 0;
- no undefined symbols and no `R_X86_64_*` relocations;
- stack inside the image (`payload/start.S` sets `%rsp` to `g_stack_top`);
- 488,240 bytes for the pre-numbering payload (historical label 0.3.1, SHA-256
  `cc4db65b9dd98754a8dff8075562f90770864b4e0dcf30700a177f5310690996`);
- 2,327,528 bytes for b00041 (SHA-256
  `78aef3918f51e955713615dfd5076fec3ae55c12ceac462cc23e30e13f5f853d`);
- 2,328,912 bytes for b00042 (SHA-256
  `1ec5116d9667e5199a25407bc3cb49054fd2ab817ebf7fda41a2e812e8d45786`);
- 2,388,912 bytes for b00043 (SHA-256
  `43344e3038b126f706948fd026d68188e00121af952f77349029f55c22d0d285`);
- 2,388,992 bytes for b00044 (SHA-256
  `5a7281e4e5f5ccdc7e0200449b890f3e709995332d760386862c48800f4059e7`);
- 2,388,992 bytes for b00045 (SHA-256
  `a7b7bbd64dee5e07258e0a1edecf2e4398d1792b66a5d051257eee15f505748d`).

**Build rule.** `payload/build.sh` fails if `readelf` finds an undefined symbol
or any relocation. Do not "fix" this by allowing relocations; the loader will
not apply them.

**Consequence.** Every function the payload calls must be linked from a
prebuilt object or implemented in `mini.c`. Calling a libc function that is not
in the linked set produces a PLT entry and a relocation, and the build stops.
This is why `getsockname`, `dup2`, `fcntl`, and `getsockopt` are not called
directly.

## 3. The libc is a shim, not a libc

**Documented.** The bundled `mini-lnc.o` provides a freestanding POSIX surface
over raw syscalls. `pthread_create()` returns -1; mutex calls are no-ops.
`open/read/write/memcpy/printf` are supplied by `mini.c`, not by Sony's libc.
`dlopen`/`dlsym` come from the SDK's `dlfcn.o`, which itself calls `syscall()`.

**Consequence.** No background threads, no condition variables, no blocking
primitives that depend on a real pthread implementation. All service work is on
the command thread. `PAD RUN` sends at ~60 Hz synchronously for its bounded
duration. This is slower but cannot deadlock or leave a thread sending input
after the service stops.

`syscall()` is variadic and supports six arguments. It records the raw kernel
return and carry flag in `slopvisor_last_syscall_raw()` and
`slopvisor_last_syscall_cf()`; `__error()` supplies `errno`. The raw values are
what made the `EPERM` diagnosis possible.

## 4. FreeBSD 9 syscall numbers used here

**Observed/documented.** The payload targets the PS4's FreeBSD 9 syscall table.

| Call | Number | Notes |
|---|---:|---|
| `accept` | 30 | Normal accept loop |
| `getsockname` | 32 | Used by handoff validation |
| `dup2` | 90 | Rejected for handoff (relocation) |
| `fcntl` | 92 | Rejected for handoff (relocation) |
| `socket` | 97 | Normal boot only |
| `bind` | 104 | Fails `EPERM` in the injected host |
| `setsockopt` | 105 | Socket timeouts / `SO_NOSIGPIPE` |
| `listen` | 106 | Normal boot only |
| `getsockopt` | 118 | Not used; direct call would relocate |
| `shutdown` | 134 | Socket teardown |
| `thr_exit` | 431 | Ends only the payload thread |

`SYS_thr_exit` has no wrapper in the linked mini-libc; the payload calls
`syscall(431, 0, 0, 0, 0, 0, 0)`. A NULL state pointer is valid.

## 5. Credentials and `EPERM`

**Observed.** A freshly injected host starts with a restricted authid. The
payload raises it to VDA authid `0x3800000000010003` with a full `0xff` caps
mask; the same pair is documented in `payload/README.md` as the one
Control4Free/SplashDown use. `__kernel_init()` must run before the credential
writes.

`bind()` without raised credentials fails `EPERM`. The payload logs the full
syscall result (`rc`, raw return, carry flag, errno); the observed failure was
`errno=1` (`EPERM`). This is not `EADDRINUSE`.

**Observed.** Keeping credentials raised across the old thread's exit is not
enough for a replacement to `bind()` again. The failed 0.2.7-test reload ended
with the replacement unable to bind even though the old generation kept
credentials raised; the process still reported `EPERM`. The reliable path is to
inherit the open listener and never call `bind()`.

**Consequence.** `RELOAD` keeps credentials raised for the replacement. `QUIT`
and a failed normal bind restore them. A reboot is the only full credential
restore after a hot reload. A replacement that adopts a listener skips the
kernel credential primitive entirely.

## 6. `/data` and `/user/data` may be aliases

**Documented/observed.** In GoldHEN's injected host, `/data` is the writable
mount; in elfldr's `NPXS21016`, `/user/data` is the real mount and `/data` may
not resolve. The payload writes its log and state under `/user/data/slopvisor`,
and boot markers to both paths.

**Observed on this console.** GoldHEN's FTP presents `/data/payloads` and
`/user/data/payloads` as aliases: a file written under either name is
immediately readable under the other. Staging both `.next` names is therefore
one underlying file; the first rename moves it, and the second rename fails with
a missing source after the final copy has already changed.

**Consequence.** Do not assume a path written by the payload is visible at the
same name in every host. The host's reload-state reader checks both
`/user/data/slopvisor/reload-state` and `/data/slopvisor/reload-state`. Payload
publication checks the AutoRun final after publishing `/data` and only stages
AutoRun again when it is a genuinely distinct old file.

## 7. Port 9103 and the no-fallback rule

**Observed.** The service binds only the compiled port (9103 in the release
build). If it is occupied, the payload logs the bind failure, restores
credentials, and parks. It does not try 9100 or 9101.

**Why.** A silent fallback makes the host talk to a stale or wrong service and
turns a clear failure into a confusing one. The host also never treats port
closure as reload evidence; after handoff the port intentionally stays bound.

## 8. GoldHEN's 9090 BinLoader

**Observed/documented.** GoldHEN accepts one raw ELF per connection. It does not
send a protocol reply. An empty connection is treated as a failed payload, so
never open 9090 just to test it. The first contact in a reload is the actual ELF
send, after the old thread's exit evidence.

**Consequence.** A failed send after the old thread has exited leaves 9103
offline. The host error says so explicitly; recovery is a reboot or a manual
payload-menu start.

## 9. FTP behavior

**Observed.** GoldHEN FTP is unauthenticated by default (anonymous, empty
password) on port 2121. The Python client uses MLSD when available and falls
back to LIST parsing. A `550` can mean "missing" or "not readable"; the
installer checks the parent listing before treating `payloads.ini` as absent.
Every operation opens a fresh connection.

**Consequence.** Uploads are not atomic. The reload path uploads, downloads,
and hashes each copy before sending anything to 9090, so a truncated upload is
caught before activation. The installer backs up `payloads.ini` before editing.

## 10. Kernel log and the virtual pad handle

**Observed.** `scePadVirtualDeviceAddDevice` may return `0x803b0006` and still
succeed. The real device handle is not returned by the API; it appears in
`/dev/klog` as `SCE_MBUS_EVENT_DEVICE_ADDED ... [subType:2]`. The host recovers
that handle by reading GoldHEN's klog stream on 3232.

GoldHEN serves one klog reader at a time. `KlogClient` connects, drains until
idle or the byte cap, and closes; it never holds the socket open across
commands. AddDevice is latched off after an unaddressable device so retries
cannot pile up orphaned virtual pads.

`capture_seconds` is the exception: the reader keeps the socket open for that
window and ignores idle timeouts. An app crash is logged seconds after the
process dies, so a read that starts before a launch and ends after the exit is
the only way to see `SIGSYS` and the coredump path in one call. The socket
still carries the backlog from before the call, so use the app focus lines to
locate the run being investigated.

**Consequence.** Pad connect is a multi-step, timing-sensitive operation. The
console shows "Who's using this controller?"; the host waits 2.5 s and taps
Cross once by default. With multiple profiles, choose the profile on the
console. A handle does not prove the prompt was accepted.

## 11. Screenshots

**Observed.** SHARE is bit `0x1` in the virtual DS4 sample Control4Free and
Remote Play insert (`0x80000` is R1, `0x100000` the touchpad, `0x10000` PS).
The b00044 payload sent `0x80000` for 1300 ms, so the console saw an R1 hold
and never took a picture. A long SHARE hold is a video clip on this system;
the screenshot gesture is a short press, which the host now sends as a 150 ms
`PAD TAP`.

The system stores captures four levels down, as
`/user/av_contents/photo/NPXS20001/<TITLEID>/<bucket>/<date>.jpg` — not under
`photo/<TITLEID>`. The host used `depth=2`, which stopped at the title folder
and could never see a file. It now scans to depth 4 and, when a title is known,
looks at both that title and `NPXS20001`, because a capture taken while a
frameless app holds the foreground is filed under the shell.

**Consequence.** Tapping SHARE on the XMB produced a 156 KB JPEG in 0.9 s on
13.52. While ACNH held the foreground the tap produced no file until the app
exited, and the file that appeared then showed the XMB; a black, frameless app
cannot be captured this way. The tool reports the folder it watched instead of
claiming a capture exists. It still does not call `sceScreenShotCapture`: the
prototype is undocumented and a wrong guess can take down the host process.

## 12. BGFT and PRX module start

**Observed.** `dlopen` in this payload is `sys_dynlib_load_prx` (syscall 594)
with the module id written through the third argument. It maps a PRX and returns
an id; it does **not** call the PRX `module_start`. The 0.4.0 payload mapped
`libSceBgft.sprx`, resolved every export, and then faulted at `0x38` inside
`sceBgftServiceIntInit` without reaching the `bgft init rc=` log. Normal apps
that link `libSceBgft` get a started module from the loader instead.

**Observed in b00041.** `sceKernelLoadStartModule`, resolved by name, returns
`0x80020016` (`EINVAL`) for every libSceBgft path on this host. The fallback
then mapped the PRX again and called `sceBgftServiceIntInit`, which faulted at
`rip=0x8000bb358` in libSceLibcInternal, fault address `0x38`, `rax=0x58585858`:
the loader fill pattern, i.e. the module's globals were never initialized
because `module_start` never ran.

**Fix in b00042.** Load the module through the sysmodule manager:
`sceSysmoduleLoadModuleInternal` (`39iV5E1HoCk`) with
`ORBIS_SYSMODULE_INTERNAL_BGFT` (`0x8000002A`). That is ps4-ipi's path and it
both maps and starts the PRX. Initialize with `sceBgftServiceIntInit` first
(it takes the 1 MiB heap), then `sceBgftInitialize` (by name, then NID
`BZ0olR8Da0g`), then `sceBgftServiceInit`. Track `g_bgft_started` and refuse to
resolve or call any export when the start did not happen, so a failure is a
clean `ERR` instead of a crash. Initialize BGFT before uninstalling a title.

**Probe.** `BGFT` loads and initializes the service without registering a task,
so readiness can be proven before a 348 MB install risks the app.

**Root cause of the b00042 crash (found in b00043).** The sysmodule manager did
start BGFT (`bgft: sysmodule load 0x8000002a rc=0x00000000`), but `load_bgft()`
then called `open_sprx("libSceBgft.sprx")` anyway, because the sysmodule call
returns no module id. `dlopen` here is raw `sys_dynlib_load_prx` (syscall 594,
flags 0): it maps the PRX without relocating it and without resolving imports.
The payload therefore resolved `sceBgftServiceIntInit` from an **unrelocated
second copy** and called it; the call went through a GOT slot still holding the
loader fill pattern and died inside libSceLibcInternal (`rax=0x58585858`)
before any `bgft init rc=` line. The same mistake explains the 0.4.0 fault.

**Fix in b00043.** Never dlopen a library the loader may already own. When the
sysmodule path reports success, enumerate dynlib ids with
`sys_dynlib_get_list` (syscall 592: `int *list, size_t max, size_t *actual`)
and dlsym each id for `sceBgftServiceIntInit`,
`sceBgftServiceDownloadStartTask`,
`sceBgftServiceIntDownloadRegisterTaskByStorageEx`, and `sceBgftInitialize`;
bind every later export on that id. `sys_dynlib_dlsym` accepts kernel module
ids, which `load_kernel_helpers()` already relies on. If no loaded module
exports BGFT, log and refuse: an unrelocated copy is never a fallback.

**Arena probe.** `sceBgftServiceIntInit` first builds a libc mspace over the
heap it is handed. b00043 probed that exact call once and hardware rejected the
single 1 MiB static arena: `probe create(0x340000, 1048576)=0x0` with
`register=1`, so the binding was sound and the arena was not. b00044 resolves
create/destroy by NID, logs the owning dynlib id and both pointers, and tests
four shapes in one run: static 1 MiB flags 0, static 256 KiB flags 0, static
1 MiB flags 1, and an anonymous `mmap` outside the image. Every accepted arena
is destroyed immediately; only base and size are kept for IntInit, because
IntInit creates its own mspace over that base. A NULL result is still a logged
`0x80990011` refusal, not a fault. `BGFT` reports `probe=` (`1` accepted,
`0` rejected, `-1` create not visible) and `arena=<base>/<size>`.

**Build trap.** The old `build.sh` linked `prebuilt/start-lnc.o`; editing
`start.S` changed nothing. b00041 assembles `start.S` and the stack is 1 MiB.

## 13. Discovery

**Observed.** The console is DHCP. `discover_console()` scans the local IPv4
`/24` and identifies a candidate by `PING` plus FTP (2121) or klog (3232).
`PING` is tried first so a healthy service never sees a bare connection; a
bound-but-unresponsive service is still a candidate so it can be repaired.
Results are cached briefly (15 s in discovery, 60 s re-scan in the long-lived
MCP process).

## 14. Environment and unknowns

- Firmware target: 13.52. GoldHEN 2.4b18.10+ is required for ELF AutoRun.
- A rest-mode resume restores SceShellCore's authid. An already-bound listener
  then fails `accept()` with `EPERM` forever; re-applying the VDA authid fixes
  it (b00046), and the payload rebuilds a stale listener if that is not enough.
- `EPERM` behavior and descriptor inheritance are specific to the observed
  GoldHEN/host combination. They have not been tested across GoldHEN versions,
  other loaders, or other firmware.
- It is not proven that every loader preserves the host's open descriptors
  across injection. The live 0.2.8 handoff test proves it for this setup;
  0.3.0 adds claims and commit/promote but has not yet been live-tested.
- There is no authentication on 9103 or FTP. Treat the LAN as trusted.
- The service handles one command at a time. Long `PAD RUN`/`WAIT` calls block
  other commands by design.
- No arbitrary shell, kernel debugger, framebuffer, audio, or video access.
- Automatic rollback is limited to candidates that never claim the listener;
  a claimed but hung candidate is deliberately not overwritten. See
  `RELOAD.md` section 8.

## 14. How to collect evidence next time

1. Read `/user/data/slopvisor-boot.txt` and `/data/slopvisor-boot.txt`; the last
   stage tells you how far startup got.
2. Read the tail of `/user/data/slopvisor/service.log`; it has the build, pid,
   port, `bind` result (`rc`, raw, carry flag, errno), handoff lines, and every
   command.
3. Read `/user/data/slopvisor/reload-state`; the token must match the `RELOAD`
   reply and the state must reach `promoted` for success.
4. Check `handoff` and `handoff.recovery`; after success both are gone. Check
   `claim`; after promotion it is gone, and `last-good` names the new build.
5. Read GoldHEN klog on 3232 for loader errors and VDA handle lines.
6. On the host, `doctor --json` distinguishes a live/local build mismatch from a
   dead service.
