# Changelog

The project did not keep a release log before 0.2.8. Entries below 0.2.8 are
reconstructed from the README, payload comments, and the working tree; they are
deliberately conservative. Dates are the dates of the recorded work, not tag
dates.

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
- `ps4_reload` MCP tool and `reload --allow-9090` CLI command; `allow_9090` is
  required and must be explicitly approved.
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
