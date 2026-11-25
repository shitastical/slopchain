# Hot reload without rebooting

Status: **b00042 current**, 2026-11-24. The reload transaction is unchanged from
the 0.3.x design. 0.4.0 and b00041 are not reload sources: both crashed inside
BGFT init before they could serve. b00042 therefore needs one 9090 send (or one
manual payload-menu start); after that, `RELOAD` works normally. The 0.2.8 handoff was
live-tested on the console (`0.2.8 -> 0.2.9-test -> 0.2.8`, same pid and
descriptor, no reboot). The transaction itself is locally built and unit-tested.

This document is the authoritative record of the problem, rejected designs,
on-console protocol, host transaction, invariants, failure/recovery matrix, and
residual risks.

## 1. What "hot reload" means here

GoldHEN's 9090 BinLoader injects a raw ELF into an **existing** system process.
It does not create a process and does not restart the console. The old payload
must stop accepting and get out of the way; the replacement must start listening
in the same host process.

The hard part is not sending the ELF. The replacement cannot create the
listening socket again:

- `socket()` may succeed, but `bind()` on 9103 returns `EPERM` in GoldHEN's
  injected host process.
- Raising the authid/caps works for the **first** generation at boot.
- Keeping those credentials raised does **not** make a later injected
  generation's `bind()` succeed. Observed on the failed `0.2.6 -> 0.2.7-test`
  reload: the replacement's `bind` failed with `errno=1` (`EPERM`).

The only reliable object that survives thread replacement is the **open
listening socket**, because a descriptor belongs to the process, not to the
payload thread.

## 2. Rejected designs

### 2.1 Close the listener, then bind in the replacement

This was the 0.2.5-0.2.7 design. It fails with `EPERM` and takes 9103 offline.
It is not recoverable by credentials alone.

### 2.2 Fixed descriptor 198 plus `dup2`

The flat payload cannot link `dup2`, `fcntl`, or `getsockopt`: those calls pull
in PLT entries and dynamic relocations, and the loader resolves neither. The
build rejects any relocation. Carrying the real descriptor number in the marker
is simpler and has no fixed-number assumption.

### 2.3 Wait for 9103 to close before sending to 9090

With handoff the listener never closes, so port closure is not evidence that the
old thread exited. The host uses token-tagged state files instead.

### 2.4 Probe 9090 with a bare connection

GoldHEN's BinLoader treats an empty connection as a failed payload and can stop
listening. The host never probes it. Every 9090 contact is an actual ELF send.

### 2.5 Inject the candidate, then upload it to disk immediately

0.2.8 uploaded both copies before activation. A bad or hung build could
therefore be the one a reboot would run. 0.3.0 changes the order: activation and
commit happen **in memory first**, and the disk copies are staged and renamed
only after the candidate answers `PING`, accepts `COMMIT`, and advertises its
control commands.

### 2.6 Automatically injection a second ELF after a claimed candidate hangs

A candidate can write its claim and then hang after adopting the listener. A
second injection would replace the only process that owns the listen socket
while it is still live, with no way to tell whether the first one is still
accepting. The host reports manual recovery instead. Automatic fallback is used
only when there is no claim.

## 3. Files and states

All writes are `write-to-temp`, optional `fsync`, close, then atomic `rename`.
This prevents the old generation or the replacement from reading a half-written
marker, claim, state, or last-good file.

| Path | Writer | Format |
|---|---|---|
| `/user/data/slopvisor/handoff` | old generation | `token=<u64> fd=<int> port=<int> mode=<normal\|rollback>` |
| `/user/data/slopvisor/handoff.recovery` | old generation after `ABORT` | same |
| `/user/data/slopvisor/claim` | replacement | `token=<u64> pid=<int> build=<build> mode=<normal\|rollback>` |
| `/user/data/slopvisor/reload-state` | both | `token=<u64> state=<state> errno=<int> pid=<int> fd=<int> port=<int> mode=<mode> build=<build> commit=<sha\|->` |
| `/user/data/slopvisor/last-good` | promoted candidate | `build=<build> sha256=<sha> token=<u64> pid=<int> uptime_ms=<u64>` |

`/data/payloads` and `/user/data/payloads` are aliases on the console. The
host publishes `/data` first, verifies the AutoRun path, and only stages AutoRun
again if it is a genuinely distinct old file. Staging both `.next` names would
make the second rename fail after the first path was already moved.

`last-good` is evidence, not the fallback bytes. The host chooses the fallback
from the disk copies and verifies that its embedded build string matches the
generation that was serving. The AutoRun copy is preferred because that is what
a reboot would execute.

`state` is one of:

| State | Meaning |
|---|---|
| `ready` | Marker is durable; the old thread is about to end. |
| `exiting` | Written immediately before `SYS_thr_exit`; the listener is handed off. |
| `failed` | `SYS_thr_exit` returned; the old thread is still alive and parked. |
| `aborted` | A marker/state write failed; the old thread cleared the reload and is still serving. |
| `committed` | The replacement accepted `COMMIT` and is authorized for disk staging. |
| `promoted` | Both disk copies verified and `last-good` was updated. |

The old generation's token is the `RELOAD` token. The replacement keeps it as
`g_handoff_token`. `ABORT` creates a new token because it starts a second
handoff, and the host must wait for that new token's `exiting` state.

## 4. Old generation: exact reload sequence

On `RELOAD`:

1. Compute a nonzero token and reply `OK RELOAD <token>`.
2. Set `g_reload_mode=0`, `g_reload=1`, `g_quit=1`.
3. The client thread returns; the accept loop removes the pad.
4. Remove the stale claim and the opposite marker.
5. Atomically write the handoff marker naming the real `server` fd, port, and
   `mode=normal`.
6. Atomically write `state=ready`; then `state=exiting`.
7. If any marker or state write fails:
   - unlink the marker;
   - write `state=aborted` with the errno if possible;
   - clear `g_reload`, `g_quit`, and `g_reload_mode`;
   - log and continue serving on the same listener.
8. Close the log fd and call `SYS_thr_exit(0, ...)`.
9. If `thr_exit` returns, write `state=failed`, boot-marker
   `reload-thread-exit-failed`, and park. Never accept a second stream.

`ABORT <token>` is available on a candidate that has not been promoted. It:

1. Verifies the candidate role and token.
2. Generates a new nonzero token.
3. Sets `g_reload_mode=1`, `g_reload=1`, `g_quit=1`.
4. Replies `OK ABORT <new-token>`.

The candidate then runs the same sequence with `mode=rollback`, writing
`handoff.recovery` and `state=exiting`. A replacement that adopts it has role
`recovery` and always reports `mode=rollback`.

## 5. Replacement: startup and control

At startup, before credentials and before `socket()`:

1. Try `/user/data/slopvisor/handoff`, then `handoff.recovery`.
2. Parse `token`, `fd`, `port`, and optional `mode`. Legacy three-field markers
   are accepted as `normal`.
3. Reject unless `0 <= fd <= 1023`, `port == 9103`, and the mode is known.
4. Call raw `getsockname` (FreeBSD 9 syscall 32; the bundled libc has no
   wrapper) and require `AF_INET`, `0.0.0.0`, port 9103.
5. Write the claim **before** unlinking the marker. If the claim cannot be
   written, leave the marker for the host and fall back to a normal bind
   attempt. This makes the claim proof that the replacement reached `main()`.
6. Unlink both marker paths, set the role, and return the descriptor.
7. Skip `raise_credentials()`, `socket()`, `bind()`, and `listen()`. The socket
   is already listening.
8. On the first `accept()` failure with `EPERM`/`EACCES`, call
   `raise_credentials()` once and retry. A successful retry is logged as
   `accept-creds-raised`. This is a recovery path, not the normal path.

Control commands on the replacement:

| Command | Reply | Effect |
|---|---|---|
| `STATE` | `OK STATE build=... pid=... role=... token=... committed=... promoted=... commit=...` | Read-only transaction state |
| `COMMIT <token> <sha256>` | `OK COMMIT <build> <sha256>` | Validates the candidate token and writes `state=committed`; authorizes disk staging. Idempotent for the same sha. |
| `PROMOTE <token> <sha256>` | `OK PROMOTE <build> <sha256>` | Requires a matching commit; atomically writes `last-good`, writes `state=promoted`, clears the claim, and marks promoted. |
| `ABORT <token>` | `OK ABORT <new-token>` | Only before promotion; starts a rollback handoff. |

A normal payload-menu start has no handoff token and reports role `primary`;
`COMMIT`, `PROMOTE`, and `ABORT` refuse it. This prevents a manually started
payload from promoting itself without the host transaction.

## 6. Host transaction

`Console.reload()` in `ps4_slopvisor/console.py`:

```
read local ELF, extract build string (must match slopvisor-x.y.z[-tag])
  |
PING + CAPS
  |
  +-- live build == local build -> no-op
  +-- no "reload" in CAPS -> error: use payload menu once
  |
read last-good from AutoRun, then both copies
verify embedded build == live build, size <= 4 MiB, SHA-256
  |
  +-- none verifies -> preflight ready=false; activation refused
  |
allow_9090 == false -> preflight result, no upload, no 9090
  |
send RELOAD (10 s), parse OK RELOAD <token>
poll reload-state for that token (6 s)
  |
  +-- aborted/failed/missing -> error, 9090 untouched
  +-- exiting -> proceed
  |
sleep 0.5 s for asynchronous thr_exit
  |
send candidate ELF to 9090 (actual bytes, first contact)
  |
poll 9103 for candidate build (default 20 s)
  |
  +-- no answer, claim exists -> manual recovery; do not inject over it
  +-- no answer, no claim, marker exists -> send last-good; report rolled_back
  +-- no answer, no marker -> manual recovery
  |
candidate answers
  |
require "commit" capability, then COMMIT <token> <sha>
  |
  +-- COMMIT fails -> ABORT; wait for new exiting token; send last-good
  |     +-- ABORT/fallback fails -> manual recovery; no disk write
  |
stage and verify /data/...elf.next; rename /data
check AutoRun final; stage and publish it last only if distinct and old
verify both final paths
  |
PROMOTE <token> <sha>
  |
optional STATE; return success
```

The first 9090 contact is always the actual candidate ELF. The fallback send is
also actual ELF bytes, never a probe.

### 6.1 Why AutoRun is renamed last

If `/data` is a distinct file and the AutoRun publish then fails, a reboot still
starts the previous generation from AutoRun. The `/data` copy may be ahead, but
it is not what AutoRun loads. On this console the two paths are aliases, so
there is only one `.next`: the host publishes `/data`, verifies AutoRun, and skips
the second rename when both names already point at the verified file.

### 6.2 Result fields

| Field | Meaning |
|---|---|
| `ready` | Local ELF, live build, reload capability, and last-good are usable |
| `last_good` | `{remote, build, bytes, sha256}` or null |
| `sent_9090` | Whether any actual ELF bytes were sent to 9090 |
| `token` | The `RELOAD` token |
| `activated` | The candidate answered `PING` with the local build |
| `committed` | Candidate accepted `COMMIT` |
| `uploaded` | Both verified final paths; `/data` is published first, AutoRun last |
| `promoted` | Candidate wrote `last-good` and answered `PROMOTE` |
| `rolled_back` | The old generation was re-injected automatically |
| `rollback_build` / `rollback_sha256` | Verified fallback identity |
| `manual_recovery_required` | Do not keep injecting; reboot or use the payload menu |
| `device_state` | Raw `STATE` reply when promotion succeeded |

Partial failures raise `ReloadError`, whose `.result` carries the same fields
observed up to the failure. The CLI prints that result before the error and
returns 1. The MCP tool returns `{error, result}` with `isError=true`.

## 7. Invariants

| ID | Invariant |
|---|---|
| I1 | A successful handoff never closes the listener. |
| I2 | The replacement never calls `bind()` when it adopts a listener. |
| I3 | The marker carries the real descriptor; no fixed fd and no `dup2`. |
| I4 | The marker is unlinked only after a durable claim, and only once. |
| I5 | The payload never calls `exit()` in the host process. |
| I6 | A marker/state write failure produces `aborted` and keeps the old listener serving. |
| I7 | `state=exiting` is written only after a durable marker; if `thr_exit` returns, `state=failed` follows. |
| I8 | No final payload copy is changed before the candidate answers and commits. |
| I9 | `/data` is staged and verified before rename; AutoRun is verified after publish and staged only if it is distinct. |
| I10 | AutoRun is the last final path changed. |
| I11 | A candidate that claims but does not answer is never overwritten by a second ELF. |
| I12 | Credentials stay raised across a reload; reboot is the only full restore. |

## 8. Failure and recovery matrix

| Observation | State | Action |
|---|---|---|
| Preflight `ready=false` | No last-good or no reload capability | Fix disk copy or start 0.3.0 once from the payload menu/reboot |
| `state=aborted` | Old generation still serving | Fix storage/permissions and retry; no 9090 was touched |
| `state=failed` | Old thread still parked | Reboot or payload-menu start |
| No state token | Old generation did not publish evidence | 9090 untouched; reboot or payload menu |
| 9090 send fails | Old thread exited; marker may remain | Reboot; do not upload over the live copies |
| Candidate never answers; claim absent | No acceptor owns the socket | Last-good is re-injected automatically if marker exists |
| Candidate never answers; claim present | Candidate may own the socket but be hung | Manual recovery; no second ELF |
| Candidate answers, `COMMIT` fails | Candidate live but uncommitted | Host sends `ABORT`, waits for its recovery handoff, then re-injects last-good |
| Candidate commits, disk install fails | Candidate live and committed; final copies unchanged or partial | Do not reboot until both copies verify; retry or abort manually |
| `PROMOTE` fails | Both copies verified, `last-good` not updated | Candidate is still valid; retry or reboot into the verified copy |
| `/data` renamed, AutoRun rename fails | AutoRun still previous | Reboot remains on previous; repair FTP and re-stage |

Manual recovery is always one of:

1. Start a known-good payload from GoldHEN's payload menu when 9103 is offline.
2. Reboot when the host process is wedged, credentials need restoring, the
   loader is unavailable, or a claimed candidate is hung.

## 9. Live evidence

Prior release, 0.2.8 (descriptor handoff only):

```
[27646] <- RELOAD
[27646] -> OK RELOAD 1701069902677
[27648] listener handed off fd=24
[2] slopvisor-0.2.9-test starting pid=46 port=9103
[2] listener inherited fd=24 port=9103 token=1701069902677
[3] service: inherited listener; credentials left as-is
```

The second reload returned to 0.2.8 with token `1701069916484`, same pid 46,
same fd 24. `doctor` was 6/6 green. No freeze was observed.

0.3.0 local verification for this build:

- payload ELF 490,080 bytes;
- SHA-256 `55f94f0563d81e12ce3891311b9a13d500b7ede3c1fb80bf55052d016e2130b8`;
- no undefined symbols and no relocations;
- 13 reload-contract tests plus the full unit suite (see the release checks);
- no live console contact in this build step.

Do not describe 0.3.0 as live-tested until it has actually served a reload on
the console.

## 10. Build and test

```bash
./payload/build.sh
python3 -m unittest discover -s tests -v
python3 -m compileall -q ps4_slopvisor tests tools
git diff --check
```

The build uses `PS4_PAYLOAD_SDK` (default
`${XDG_CACHE_HOME:-~/.cache}/slopvisor/ps4-payload-sdk`, cloned on demand) and
`clang-18`. It must report zero
undefined symbols and zero relocations.

## 11. Residual risks

- **Claimed candidate hangs.** The host cannot safely replace it. Manual
  recovery is required; this is deliberate.
- **`COMMIT` state write failure.** The host aborts and falls back. If `ABORT`
  itself fails, the candidate remains live but uncommitted; the result says
  manual recovery.
- **Power loss during staging.** A `.next` file may remain; `/data` is renamed
  first and AutoRun is only changed if it is distinct. Clean up `.next`
  manually if needed.
- **FTP RNTO overwrite semantics.** The `/data` copy is renamed over an existing
  file. GoldHEN's FTP server uses `rename(2)` over an existing destination
  (verified on this console); if it ever refuses, installation stops before
  AutoRun is touched and reports the partial state.
- **First 0.3.0 activation.** 0.2.8 cannot issue `COMMIT`/`PROMOTE`; the first
  activation must be a reboot or manual payload-menu start.
- **Credentials stay raised after reload.** Reboot when the session is done.
- **9090 send is not atomic.** A failed `sendall` can have delivered a partial
  stream. The host does not automatically retry a failed candidate send.
