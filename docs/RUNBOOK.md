# Operations runbook

This is the practical checklist for the current release. Architecture and
failure analysis are in [ARCHITECTURE.md](ARCHITECTURE.md) and
[RELOAD.md](RELOAD.md); platform quirks are in
[FIELD-NOTES.md](FIELD-NOTES.md).

## Canonical values

| Item | Value |
|---|---|
| Console | DHCP; last observed `192.168.0.2` (discovery default) |
| Host | `192.168.0.7` |
| Service | TCP 9103 |
| GoldHEN FTP | TCP 2121, anonymous |
| GoldHEN klog | TCP 3232 |
| GoldHEN loader | TCP 9090, raw ELF, no probe |
| Release build | `slopvisor-b00046` |
| Release ELF | `payload/slopvisor-b00046.elf`, 2,389,072 bytes |
| Release SHA-256 | `23dc9a4ac71db63fe8f397a5e3709e43c824fbe6017e867f1010e3d5732139f6` |
| AutoRun entry | `/user/data/payloads/slopvisor.elf = 1` |
| Payload copies | `/data/payloads/slopvisor.elf`, `/user/data/payloads/slopvisor.elf` |

If you update the host package while an MCP client is connected, restart the MCP
server afterwards. Python imports `ps4_slopvisor` once at process start, so a
running server keeps the old command set and parsers even after `git pull`: a
stale server reports the previous build and can reject a newer payload's build
string (this happened with the b000NN switch). Restarting the server does not
touch the console.

## 1. First install

```bash
python3 tools/install.py --host auto --dry-run
python3 tools/install.py --host auto
```

The installer stages and verifies `/data`, checks the AutoRun path (the two
paths are aliases on this console), stages AutoRun only if it is distinct, and
backs up `payloads.ini`, removes any other slopvisor AutoRun entry, and adds the
canonical one. It does not use 9090 and does not touch `/data/acnh`.

Activate once:

- reboot the PS4, or
- start the payload from GoldHEN's Payloader LaunchPad.

A reboot is not needed for later updates once a 0.3.0 build is live. The first
activation of 0.3.0 cannot be a hot reload; 0.2.8 has no COMMIT/PROMOTE.

Verify:

```bash
PS4_HOST=auto python3 -m ps4_slopvisor doctor
```

Expected: six green checks, including `build: live slopvisor-0.3.0 matches
local slopvisor-0.3.0` and `service: slopvisor-0.3.0 pid=<n>`.

## 2. Routine hot update

### 2.1 Preflight (read-only)

```bash
PS4_HOST=auto python3 -m ps4_slopvisor reload
```

This reads the local ELF, pings the console, checks the live `reload`
capability, and verifies a last-good copy whose embedded build matches the live
build. It uploads nothing and never contacts 9090. The result includes `ready`,
`already_live`, `last_good`, `live_build`, `local_build`, and
`allow_9090: false`.

Do not proceed if:

- `ready` is false or `last_good` is null;
- the live build has no `reload` capability (use the payload menu once);
- the local ELF has no build string or is larger than 4 MiB;
- the console is unreachable or FTP is down.

### 2.2 Activate (explicit approval required)

Only after the user explicitly approves sending to port 9090:

```bash
PS4_HOST=auto python3 -m ps4_slopvisor reload --allow-9090
```

What happens:

1. Send `RELOAD`; parse `OK RELOAD <token>`.
2. Poll `reload-state` for matching `token=<token>` and `state=exiting`.
   `aborted`, `failed`, a missing token, or timeout stops before 9090.
3. Wait 0.5 s for `thr_exit`.
4. Send the candidate ELF to 9090 (actual bytes, first contact).
5. Poll 9103 until the candidate build answers (default 20 s).
6. If it never claims the socket, re-inject the verified last-good build.
   If it claims but does not answer, stop and report manual recovery.
7. Require `COMMIT`; send `COMMIT <token> <sha256>`.
8. Stage and publish `/data/...elf`; verify the AutoRun path and only stage it
   if it is distinct. `/data` and `/user/data` are aliases here.
9. Verify both final paths and send `PROMOTE <token> <sha256>`.

A healthy result:

```json
{
  "ready": true,
  "activated": true,
  "committed": true,
  "promoted": true,
  "rolled_back": false,
  "sent_9090": true,
  "live_build": "slopvisor-b00041",
  "local_build": "slopvisor-b00042",
  "pid": 46,
  "token": "1701069916484",
  "uploaded": ["..."]
}
```

A fallback result has `rolled_back: true`, `activated: false`, and
`rollback_build`. A partial failure is printed as a JSON result followed by an
error and exits 1. Never assume a failed command changed nothing; read the
`result` fields.

### 2.3 Verify after activation

```bash
PS4_HOST=auto python3 -m ps4_slopvisor doctor
PS4_HOST=auto python3 -m ps4_slopvisor logs --lines 40
```

Look for:

```
listener inherited fd=24 port=9103 token=<token> role=candidate
service: inherited listener; credentials left as-is
listening on 0.0.0.0:9103 role=candidate
commit: build=slopvisor-b00042 sha256=<sha> token=<token>
promote: build=slopvisor-b00042 sha256=<sha> token=<token>
```

The handoff and claim files must be absent after promotion. `last-good` must
name the promoted build. The old `reload-state` may remain; the host token-checks
it.

## 3. Recovery

| Observation | Action |
|---|---|
| Preflight `ready=false` / no `last_good` | Repair a payload copy or start 0.3.0 once from the payload menu/reboot |
| Preflight: no `reload` capability | Start 0.3.0 once from GoldHEN's payload menu; no reboot needed |
| `doctor`: live/local mismatch but 9103 works | Preflight, then approved reload |
| `state=aborted` | Old build still serving; fix FTP/storage and retry. 9090 untouched |
| Reload aborts before 9090 | Console still runs the old build; fix FTP/state and retry |
| Old thread exited, 9090 send failed | 9103 is offline; reboot or payload-menu start. Do not upload over the copies |
| Candidate never answers, no claim | Last-good is re-injected automatically; check `rolled_back` |
| Candidate claims but no answer | Manual recovery; do not inject a second ELF. Reboot |
| `COMMIT` fails | Host sends `ABORT` and restores last-good; if that fails, manual recovery |
| Install/`PROMOTE` fails | Candidate may still be live; read `result`, do not reboot until both copies verify |
| `state=failed` | `thr_exit` returned; reboot |
| Boot marker `bind-failed` | Port busy or credentials missing; reboot, then check 9103 |
| No boot marker at all | Loader rejected the ELF; check klog and the ELF's imports |

Recovery is always one of:

1. **Automatic fallback** when no candidate claim exists: the host sends the
   verified last-good ELF and reports `rolled_back: true`.
2. **Manual payload start** from GoldHEN's LaunchPad (no reboot) when 9103 is
   offline but the loader is alive.
3. **Reboot** when the host process is wedged, credentials need restoring, the
   loader is unavailable, or a claimed candidate is hung.

A failed candidate with a claim is deliberately not overwritten. Do not upload
over a possibly live candidate while 9103 accepts but does not answer.

## 4. Evidence collection

```bash
PS4_HOST=auto python3 -m ps4_slopvisor info
PS4_HOST=auto python3 -m ps4_slopvisor logs --lines 200
PS4_HOST=auto python3 -m ps4_slopvisor doctor --json
# kernel log: use the slopvisor_kernel_log MCP tool; the CLI has no klog subcommand
# app crash: launch, then call slopvisor_kernel_log with capture_seconds=45 and grep
# for "fatal signal", "SIGSYS", "App Crash" and "coredump"
```

A capture that starts before the launch and stays open covers the death; a single read after the
app is gone can still see the lines in the backlog, but a second reader may have consumed them.

Over FTP or `slopvisor_file_download`:

- `/user/data/slopvisor-boot.txt`
- `/data/slopvisor-boot.txt`
- `/user/data/slopvisor/service.log`
- `/user/data/slopvisor/reload-state`
- `/user/data/slopvisor/handoff` and `handoff.recovery` (absent after success)
- `/user/data/slopvisor/claim` (absent after promotion)
- `/user/data/slopvisor/last-good`
- `/data/GoldHEN/payloads.ini` and its backup

What to check:

- Boot marker's `stage` is the last startup milestone.
- `service.log` has the build, pid, port, bind raw/carry/errno, handoff lines.
- `reload-state` token matches the `RELOAD` reply.
- Both payload copies hash to the intended build.
- AutoRun has exactly one slopvisor line.

## 5. Credential hygiene

`RELOAD` deliberately leaves the host process at the VDA authid and full caps
so the replacement can accept. There is no per-thread restore.

- `QUIT` restores the saved credentials and closes the listener.
- A failed normal bind restores them.
- A hot reload does not.
- Reboot when the session is done, or after a small number of reloads, to
  return the host process to its original credentials.
- Never leave the console parked on a test build.

## 6. Do not

- Do not open a bare TCP connection to 9090. GoldHEN treats it as a failed
  payload. The first contact must be the real ELF send.
- Do not wait for 9103 to close during a reload; it stays bound on purpose.
- Do not use 0.2.5 or 0.2.7-test as a reload source. 0.2.5 restores credentials
  too early; 0.2.7-test uses close-then-bind and fails `EPERM`.
- Do not upload a new ELF while a reload is in progress.
- Do not run concurrent pad/install/screenshot commands; the service is
  serialized.
- Do not write `/data/acnh`. The path guard denies it, and it is not ours.
- Do not expose 9103, 2121, 3232, or 9090 to the internet.

## 7. Test-build procedure

The current build is `payload/slopvisor-b00044.elf`; `payload/slopvisor.elf` is
its deployment copy. Its size and SHA-256 are in the canonical table above. It
has not been activated on hardware yet. 0.4.0 and b00041 crashed during first
activation and cannot act as reload sources. b00042 boots and serves reliably
but crashes inside BGFT init, so it is a valid `RELOAD` source as long as
`BGFT` or `INSTALL` has not been run first. b00043 is live and safe on the BGFT
command (it probes and refuses rather than faulting), so it is a normal
`RELOAD` source; b00044 needs one 9090 send, after which `RELOAD` works as
usual. The
build strings in the example JSON above are placeholders for the source and
candidate pair.

Build a disposable payload with `OUT=/tmp/slopvisor-test.elf payload/build.sh`.
The build still consumes the next `payload/BUILD` number on success; copy
`sha256.h` only if you build outside this tree, because the SDK's header shadows
the local one.

Test sequence:

1. Record the current release hash and token-free state.
2. Preflight the candidate ELF.
3. Approve the reload.
4. Confirm `activated`, `committed`, `promoted`, new build, inherited fd, and
   both copies at the candidate hash.
5. Confirm the handoff and claim are gone and `last-good` names the candidate.
6. Reload back to the release ELF only if both builds expose the transaction.
7. Confirm `doctor` 6/6 and both copies at the release hash.
8. Reboot when convenient to restore credentials.

## 8. Change checklist

Before committing a payload or reload change:

- [ ] Build with `SLOPVISOR_PORT=9103`; zero undefined symbols and relocations.
- [ ] `python3 -m unittest discover -s tests -v`
- [ ] `python3 -m compileall -q ps4_slopvisor tests tools`
- [ ] `git diff --check`
- [ ] Update `CHANGELOG.md` and any protocol/architecture statement changed.
- [ ] If the ELF changed, update its size/hash here and in `RELOAD.md`.
- [ ] Live test the reload both directions before calling it verified.
- [ ] Leave the console on the release build and note any reboot requirement.
