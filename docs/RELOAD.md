# Hot reload without rebooting

Status: **working and live-tested on 0.2.8**, 2026-11-24. The console went
`0.2.8 -> 0.2.9-test -> 0.2.8` with the same pid and the same listening
descriptor, no reboot, no freeze.

This document records the problem, the rejected designs, the exact protocol,
the host state machine, the invariants, the failure/recovery matrix, and the
live evidence. It is the authoritative reload record.

## 1. What "hot reload" means here

GoldHEN's 9090 BinLoader injects a raw ELF into an **existing** system process.
It does not create a new process and does not restart the console. The old
payload must stop accepting and get out of the way; the new payload must start
listening in the same host process.

The hard part is not sending the ELF. It is that the replacement cannot create
the listening socket again:

- `socket()` may succeed, but `bind()` on 9103 returns `EPERM` in GoldHEN's
  injected host process.
- Raising the authid/caps works for the **first** generation at boot.
- Keeping those credentials raised does **not** make a later injected
  generation's `bind()` succeed. Observed on the failed `0.2.6 -> 0.2.7-test`
  reload: the replacement's `bind` failed with `errno=1` (`EPERM`), and it
  logged `listener: no port available`.

So a close-then-rebind reload is not recoverable by credentials alone. The only
reliable object that survives the thread replacement is the **open listening
socket itself**, because a descriptor belongs to the process, not to the
payload thread.

## 2. Rejected designs

### 2.1 Close the listener, then bind in the replacement

This was the 0.2.5-0.2.7 design. It fails with `EPERM` as above and takes 9103
offline. The host then has no service to talk to and the console needs a reboot
or a manual payload-menu start.

### 2.2 Fixed descriptor 198 plus `dup2`

The idea was to duplicate the listener to a known descriptor and pass that
number. The flat payload cannot link `dup2` (or `fcntl`, or `getsockopt`)
directly: those calls pull in PLT entries and dynamic relocations, and the
loader resolves neither. The build fails on relocations by design. Adding more
runtime shims was more risk than carrying the actual descriptor number in the
marker.

### 2.3 Wait for 9103 to close before sending to 9090

With handoff the listener never closes, so "port closed" is not evidence that
the old thread exited. Waiting for closure would either hang forever or race the
replacement. The host now uses a token-tagged state file instead; see section 4.

### 2.4 Probe 9090 to see whether the loader is alive

GoldHEN's BinLoader treats an empty connection as a failed payload. A health
check can therefore disable the very loader needed for the reload. There is no
probe: the first 9090 contact is the actual ELF send.

## 3. Chosen design: carry the descriptor

### 3.1 Files

| Path | Format |
|---|---|
| `/user/data/slopvisor/handoff` | `token=<u64> fd=<int> port=<int>\n` |
| `/user/data/slopvisor/reload-state` | `token=<u64> state=<state> errno=<int> pid=<int>\n` |

The handoff file is written `O_WRONLY|O_CREAT|O_TRUNC`, mode `0666`. It is
consumed (unlinked) by the replacement after validation. The state file is
written by the old generation just before `thr_exit` and, if the syscall
returns, overwritten with `state=failed`.

`state` is one of:

| State | Meaning |
|---|---|
| `exiting` | Written immediately before `SYS_thr_exit`. The listener is already handed off. |
| `failed` | `SYS_thr_exit` returned; the old thread is still alive. The host must not send to 9090. |

The old generation does not write a `handoff-failed` state today. See residual
risk R1.

### 3.2 Old generation: exact sequence

On `RELOAD`:

1. Compute a nonzero token: `now_ms() ^ (pid << 32)`.
2. Set `g_reload = 1`, `g_quit = 1`, reply `OK RELOAD <token>`.
3. The client thread returns; the accept loop sees `g_quit` and breaks.
4. If `handoff_listener(server, bound_port)` succeeds:
   - write the marker naming the actual `server` descriptor and port;
   - leave the descriptor open;
   - log `listener handed off fd=<n>` and boot-marker `listener-handoff`.
5. Otherwise: unlink any marker, close the descriptor, log `listener stopped`.
6. `pad_disconnect()` removes the virtual pad.
7. Keep credentials raised (do **not** restore them).
8. Write `token=<token> state=exiting errno=0 pid=<pid>`.
9. Close the log fd and call `SYS_thr_exit(0, ...)`.
10. If the syscall returns, write `state=failed errno=<errno>` and boot-marker
    `reload-thread-exit-failed`. The host has already been told not to proceed.

Code references: `payload/main.c` lines 72-86 (paths/syscalls), 140-153
(state), 1867-1879 (dispatch), 1994-2023 (marker), 2185-2214 (exit path).

### 3.3 Replacement: exact validation

At startup, before credentials and before `socket()`:

1. Open the handoff file read-only. No file -> normal boot.
2. Read at most 160 bytes; parse exactly three fields:
   `token=%llu fd=%d port=%d`.
3. Reject unless `0 <= fd <= 1023` and `port == SLOPVISOR_PORT`.
4. Call `getsockname` through raw syscall 32 (the bundled libc has no wrapper):
   `syscall(32, fd, &addr, &len)`.
5. Accept only if `rc == 0`, `addr.sin_family == AF_INET`,
   `addr.sin_addr == 0.0.0.0`, and `ntohs(addr.sin_port) == SLOPVISOR_PORT`.
6. Unlink the marker, log `listener inherited fd=<n> port=<n> token=<t>`, and
   return the descriptor.
7. `main()` then skips `raise_credentials()`, `socket()`, `bind()`, and
   `listen()`. The socket is already listening. It logs
   `service: inherited listener; credentials left as-is`.

Any failed check deletes the marker and falls back to a normal bind. A payload
started by hand while the service is still running therefore cannot accept on
the same socket twice, and a stale marker cannot authorize an arbitrary
descriptor.

Code references: `payload/main.c` lines 2025-2070 (`inherited_listener`),
2118-2164 (startup ordering).

### 3.4 Why this is safe

- The descriptor is process-scoped. `SYS_thr_exit` ends the payload thread, not
  the host process.
- The replacement never calls `bind()` on the inherited path, so the `EPERM`
  failure mode is removed.
- The marker names the actual descriptor; there is no fixed-number assumption
  and no `dup2` relocation.
- The marker is consumed once. A manual payload start after a successful reload
  sees no marker and takes the normal bind path.
- The old generation keeps credentials raised for the replacement. This is a
  deliberate tradeoff; it is why a reboot is still the only full credential
  restore after a hot reload.
- The host sends to 9090 only after the old thread has produced matching
  `state=exiting` evidence, not merely after the reply.

## 4. Host state machine

`Console.reload()` in `ps4_slopvisor/console.py`:

```
read local ELF, extract build string (must match slopvisor-x.y.z[-tag])
  |
  +-- size > 4 MiB or no build string -> error, no I/O
  |
PING + CAPS
  |
  +-- live build == local build -> no-op, nothing uploaded
  +-- "reload" not in CAPS -> error: use GoldHEN payload menu first
  +-- allow_9090 == false -> preflight result, nothing uploaded, no 9090
  |
upload to /data/payloads/slopvisor.elf
  and /user/data/payloads/slopvisor.elf
  |
download each copy and compare SHA-256
  |
  +-- mismatch -> error; nothing sent to 9090
  |
send RELOAD (10 s timeout), parse "OK RELOAD <token>"
  |
poll reload-state over FTP for <= 6 s
  |
  +-- no matching token -> error; 9090 untouched
  +-- state=failed -> error; 9090 untouched
  +-- state=exiting seen, then still there 0.5 s later -> proceed
  |
sleep 0.5 s (thr_exit is asynchronous)
  |
send ELF to 9090 (first and only contact)
  |
poll 9103 PING until build matches or timeout (default 20 s, max 60)
```

The state poll deliberately reads twice: the first `state=exiting` starts a
0.5 s wait, then reads again. If `thr_exit` returned during that window, the
second read sees `state=failed` and the host aborts without touching 9090.

The host reads both `/user/data/slopvisor/reload-state` and
`/data/slopvisor/reload-state`, because the payload writes under the mount its
host sees.

### 4.1 Timing expectations

- `RELOAD` reply is immediate.
- Handoff marker + state write are milliseconds after the reply.
- `thr_exit` is asynchronous; 0.5 s is the settle window before 9090.
- In the live test the replacement answered `PING` immediately after its own
  start. The host's two 0.5 s waits dominate the command; it completed in about
  a second, far below the 20 s timeout.
- The host's total budget is 6 s for state evidence plus `timeout_seconds` for
  the new build. It does not sleep for the full timeout on success.

## 5. Invariants

| ID | Invariant |
|---|---|
| I1 | A successful handoff never closes the listener. |
| I2 | The replacement never calls `bind()` when it adopts a listener. |
| I3 | The marker carries the real descriptor; no fixed fd and no `dup2`. |
| I4 | The marker is unlinked only after validation, and only once. |
| I5 | The payload never calls `exit()` in the host process. |
| I6 | `state=exiting` is written only after a successful handoff. (R1 is the exception.) |
| I7 | The host uploads and hash-verifies both copies before `RELOAD`. |
| I8 | The host never contacts 9090 without matching `state=exiting` evidence. |
| I9 | A failed `thr_exit` produces `state=failed` and no 9090 send. |
| I10 | Credentials stay raised across a reload; reboot is the only full restore. |
| I11 | The replacement validates family, address, and port, not just "some fd". |
| I12 | A stale marker or stale state file cannot match a new token. |

## 6. Failure and recovery matrix

| Symptom | Likely cause | What still works | Recovery |
|---|---|---|---|
| Preflight says no `reload` capability | Live build predates 0.2.5, or 0.2.5/0.2.7-test | 9103 | Start new ELF once from GoldHEN payload menu (no reboot), then reload later |
| Upload hash mismatch | FTP truncated/changed file | Old 9103 | Re-run; nothing was sent to 9090 |
| No matching `state=exiting` | Marker/state write failed, wrong mount, or old thread did not exit | 9103 likely | Reboot or payload menu; do not retry 9090 blindly |
| `state=failed` | `SYS_thr_exit` returned | Host process alive, listener open but no acceptor | Reboot (or manual payload start) |
| 9090 send fails after exit | BinLoader disabled/port busy | 9103 offline | Reboot or start payload from GoldHEN menu |
| New build sent but no PING | New build crashed before accept, or early startup bug | Host process may be alive; marker may remain | Check klog and boot marker; reboot |
| Handoff marker write fails | `/user/data` not writable | Old listener is closed | R1: host may still send; reboot is the safe recovery |
| `getsockname` rejects the fd | Loader closed inherited fds, or marker stale | Nothing at 9103 | Reboot; see environment note E1 |
| Duplicate `main` | Second ELF in the same image | First instance | Normal guard parks the duplicate |
| 9103 accepts but never replies | Listener inherited, no acceptor (new thread died) | TCP handshake only | Reboot |

Environment note E1: descriptor inheritance depends on GoldHEN's loader not
closing the host's descriptors. It worked in the live 0.2.8 test. It has not
been verified across GoldHEN versions or other loaders. If a loader closes
inherited fds, validation fails and the payload falls back to `bind()`, which
reintroduces the `EPERM` failure. Treat this as a hard environmental
dependency.

Residual risk R1: if `write_handoff_marker()` fails, `main()` closes the
listener but `g_reload` is still true, so it still writes `state=exiting` and
calls `thr_exit`. The host will then send to 9090 even though there is no
handoff. The replacement falls back to `bind()` and may fail `EPERM`. A future
build should write a distinct `state=handoff-failed` and refuse to exit. This
path is unlikely (the log directory was already writable) but it is a real
gap.

Residual risk R2: if the replacement consumes the marker and then crashes
before accepting, the listener remains open with no acceptor. There is no
automatic rollback. Reboot is the recovery.

## 7. Live evidence (2026-11-24)

Console: DHCP `192.168.0.4`, host `192.168.0.7`. Release ELF: 484,232 bytes,
SHA-256 `59d76fbce8435061ef179c397f464517aad18c70b4af9e0aa403eb839aa45c03`.
Disposable test ELF: 484,232 bytes, `slopvisor-0.2.9-test`, SHA-256
`564572e625d50ff21100d914d5f3ab391a97e7757a0d79b13fe31fdb5ed30c48`.

Normal 0.2.8 boot (representative; uptimes vary):

```
[2] slopvisor-0.2.8 starting pid=46 port=9103
[2] sha256 selftest: ok
[3] service: credentials raised
[3] listener bound port=9103 fd=24
[5] listening on 0.0.0.0:9103
[5] accept waiting
```

Reload 1, `0.2.8 -> 0.2.9-test` (key lines exactly as observed; uptimes elided):

```
[27646] <- RELOAD
[27646] -> OK RELOAD 1701069902677
[27648] listener handed off fd=24
[2] slopvisor-0.2.9-test starting pid=46 port=9103
[2] sha256 selftest: ok
[2] listener inherited fd=24 port=9103 token=1701069902677
[3] service: inherited listener; credentials left as-is
[3] listening on 0.0.0.0:9103
[3] accept waiting
[3] <- PING
[...] -> OK slopvisor-0.2.9-test <uptime_ms> 46
```

The handoff file `/user/data/slopvisor/handoff` was absent after the reload
(consumed). The host returned `activated: true`, `ready: true`,
`sent_9090: true`, `uploaded` both copies at the new SHA-256, `pid: 46`.

Reload 2, `0.2.9-test -> 0.2.8`:

```
[...] <- RELOAD
[...] -> OK RELOAD 1701069916484
[...] listener handed off fd=24
[2] slopvisor-0.2.8 starting pid=46 port=9103
[2] listener inherited fd=24 port=9103 token=1701069916484
[3] service: inherited listener; credentials left as-is
[3] listening on 0.0.0.0:9103
[...] -> OK slopvisor-0.2.8 <uptime_ms> 46
```

After both reloads:

- `doctor`: 6/6 checks green, live and local `slopvisor-0.2.8`, pid 46.
- Both payload copies: 484,232 bytes, SHA-256 `59d76f...45c03`.
- AutoRun: exactly `/user/data/payloads/slopvisor.elf = 1`.
- `PAD STATUS` replied without error (no pad attached at that moment; the
  command path works).
- No freeze, no reboot, no `/data/acnh` writes.

## 8. Reproducing the test

Build a disposable test ELF from the current source without touching the repo:

```bash
rm -rf /tmp/slopvisor-handoff-test
mkdir -p /tmp/slopvisor-handoff-test
cd /path/to/ps4-slopvisor
cp payload/main.c payload/build.sh payload/flat.script payload/sha256.h \
   /tmp/slopvisor-handoff-test/
ln -s "$PWD/payload/prebuilt" /tmp/slopvisor-handoff-test/prebuilt
sed -i 's/slopvisor-0\.2\.8/slopvisor-0.2.9-test/' \
   /tmp/slopvisor-handoff-test/main.c
cd /tmp/slopvisor-handoff-test
OUT=/tmp/slopvisor-handoff-test/slopvisor-test.elf ./build.sh
```

`sha256.h` must be copied too; otherwise the compiler picks up the SDK's
different `sha256.h` and fails. The build must end with zero undefined symbols
and zero relocations (the script checks).

Preflight, then activate with explicit approval:

```bash
PS4_HOST=192.168.0.4 python3 -m ps4_slopvisor reload \
  --payload /tmp/slopvisor-handoff-test/slopvisor-test.elf
PS4_HOST=192.168.0.4 python3 -m ps4_slopvisor reload \
  --payload /tmp/slopvisor-handoff-test/slopvisor-test.elf --allow-9090
```

Verify `info`, the log lines above, and that the handoff file is gone. Reload
back with the release ELF. Do not leave the console on a test build.

## 9. Tests

`tests/test_reload.py` covers the host contract:

- preflight is read-only and never probes 9090;
- a live build without `reload` is rejected before any FTP write;
- a full reload uploads both copies, verifies them, sends `RELOAD`, and waits
  for the new build;
- `state=failed` never touches 9090;
- missing/mismatched exit evidence never touches 9090;
- a 9090 send failure after exit reports the recovery path.

These are host-side fakes. The descriptor handoff itself is only covered by the
live test above; there is no unit-test substitute for the kernel's descriptor
table.

## 10. Rollback status and design gap

There is **no automatic rollback**. A reload overwrites both payload copies
before activation. If the new build is bad, a reboot boots the bad build, not
the last good one.

Manual rollback today:

1. If 9103 answers, upload the known-good ELF over FTP to both copies.
2. Reboot, or start the known-good ELF from GoldHEN's payload menu.
3. Verify `doctor` and the handoff test again.

A future last-known-good design should:

- keep the AutoRun copy (`/user/data/payloads/slopvisor.elf`) at the last good
  build until a candidate proves itself;
- stage the candidate at a non-AutoRun path and send those bytes to 9090;
- keep the handoff marker until the replacement answers `PING`, so a fallback
  can reuse the same descriptor instead of calling `bind()`;
- on timeout, send the last-good ELF to 9090 and verify it answers;
- only then promote the candidate to the AutoRun path.

That design is not implemented. Do not assume a failed reload is reversible
without a reboot or a manual payload start.
