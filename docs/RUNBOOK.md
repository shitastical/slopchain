# Operations runbook

This is the practical checklist for the current release. Architecture and
failure analysis are in [ARCHITECTURE.md](ARCHITECTURE.md) and
[RELOAD.md](RELOAD.md); platform quirks are in
[FIELD-NOTES.md](FIELD-NOTES.md).

## Canonical values

| Item | Value |
|---|---|
| Console | DHCP; last observed `192.168.0.4` |
| Host | `192.168.0.7` |
| Service | TCP 9103 |
| GoldHEN FTP | TCP 2121, anonymous |
| GoldHEN klog | TCP 3232 |
| GoldHEN loader | TCP 9090, raw ELF, no probe |
| Release build | `slopvisor-0.2.8` |
| Release ELF | `payload/slopvisor.elf`, 484,232 bytes |
| Release SHA-256 | `59d76fbce8435061ef179c397f464517aad18c70b4af9e0aa403eb839aa45c03` |
| AutoRun entry | `/user/data/payloads/slopvisor.elf = 1` |
| Payload copies | `/data/payloads/slopvisor.elf`, `/user/data/payloads/slopvisor.elf` |

## 1. First install

```bash
python3 tools/install.py --host auto --dry-run
python3 tools/install.py --host auto
```

The installer uploads `/data/payloads/slopvisor.elf`, downloads it and compares
SHA-256, backs up `payloads.ini`, removes any other slopvisor AutoRun entry, and
adds the canonical one. It does not use 9090 and does not touch `/data/acnh`.

Activate once:

- reboot the PS4, or
- start the payload from GoldHEN's Payloader LaunchPad.

A reboot is not needed for later updates once a 0.2.8+ build is live. The first
activation of any RELOAD-capable build cannot be a hot reload.

Verify:

```bash
PS4_HOST=auto python3 -m ps4_slopvisor doctor
```

Expected: six green checks, including `build: live slopvisor-0.2.8 matches
local slopvisor-0.2.8` and `service: slopvisor-0.2.8 pid=<n>`.

## 2. Routine hot update

### 2.1 Preflight (read-only)

```bash
PS4_HOST=auto python3 -m ps4_slopvisor reload
```

This reads the local ELF, pings the console, checks the live `reload`
capability, and compares builds. It uploads nothing and never contacts 9090.
The result includes `ready`, `already_live`, `live_build`, `local_build`, and
`allow_9090: false`.

Do not proceed if:

- the live build has no `reload` capability (use the payload menu once);
- the local ELF has no build string or is larger than 4 MiB;
- the console is unreachable or FTP is down.

### 2.2 Activate (explicit approval required)

Only after the user explicitly approves sending to port 9090:

```bash
PS4_HOST=auto python3 -m ps4_slopvisor reload --allow-9090
```

What happens:

1. Upload both payload copies over FTP.
2. Download and SHA-256 verify each copy.
3. Send `RELOAD`, parse `OK RELOAD <token>`.
4. Poll `reload-state` for matching `token=<token>` and `state=exiting`.
5. Abort without 9090 if the state is missing, mismatched, or `state=failed`.
6. Wait 0.5 s for `thr_exit`.
7. Send the ELF to 9090 (first and only contact).
8. Poll 9103 `PING` until the new build answers (default 20 s).

A healthy result:

```json
{
  "ready": true,
  "activated": true,
  "sent_9090": true,
  "live_build": "slopvisor-0.2.8",
  "local_build": "slopvisor-0.2.8",
  "pid": 46,
  "token": "1701069916484"
}
```

### 2.3 Verify after activation

```bash
PS4_HOST=auto python3 -m ps4_slopvisor doctor
PS4_HOST=auto python3 -m ps4_slopvisor logs --lines 40
```

Look for:

```
listener inherited fd=24 port=9103 token=<token>
service: inherited listener; credentials left as-is
listening on 0.0.0.0:9103
```

The handoff file `/user/data/slopvisor/handoff` must be absent after a
successful reload. The old `reload-state` may remain (the host token-checks it).

## 3. Recovery

| Observation | Action |
|---|---|
| Preflight: no `reload` capability | Start 0.2.8 once from GoldHEN's payload menu; no reboot needed |
| `doctor`: live/local mismatch but 9103 works | Preflight, then approved reload |
| Reload aborts before 9090 | Console still runs the old build; fix FTP/state and retry |
| Reload says old thread exited but 9090 send failed | 9103 is offline; reboot or payload-menu start |
| New build sent but no PING | Read `slopvisor-boot.txt` and `service.log`; reboot |
| 9103 accepts but no reply | Listener inherited with no acceptor; reboot |
| Boot marker `bind-failed` | Port busy or credentials missing; reboot, then check 9103 |
| `state=failed` | `thr_exit` returned; reboot |
| No boot marker at all | Loader rejected the ELF; check klog and the ELF's imports |

Recovery is always one of:

1. **Manual payload start** from GoldHEN's LaunchPad (no reboot) when 9103 is
   offline but the loader is alive.
2. **Reboot** when the host process is wedged, credentials need restoring, or
   the loader is unavailable.

There is no automatic rollback. If the new build is bad, upload the known-good
ELF over FTP to both copies, then reboot or start it from the payload menu.

## 4. Evidence collection

```bash
PS4_HOST=auto python3 -m ps4_slopvisor info
PS4_HOST=auto python3 -m ps4_slopvisor logs --lines 200
PS4_HOST=auto python3 -m ps4_slopvisor doctor --json
# kernel log: use the ps4_klog MCP tool; the CLI has no klog subcommand
```

Over FTP or `ps4_download`:

- `/user/data/slopvisor-boot.txt`
- `/data/slopvisor-boot.txt`
- `/user/data/slopvisor/service.log`
- `/user/data/slopvisor/reload-state`
- `/user/data/slopvisor/handoff` (must be absent after success)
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

The disposable handoff test build is at
`/tmp/slopvisor-handoff-test/slopvisor-test.elf` (`slopvisor-0.2.9-test`,
SHA-256 `564572e625d50ff21100d914d5f3ab391a97e7757a0d79b13fe31fdb5ed30c48`).
It is only for validating the reload path.

To recreate it, copy `main.c`, `build.sh`, `flat.script`, and `sha256.h` to a
temporary directory, symlink `prebuilt`, change the build string, and run the
build with `OUT=...`. Copying `sha256.h` is required; the SDK's header shadows
the local one and breaks the build.

Test sequence:

1. Record the current release hash and token-free state.
2. Preflight the test ELF.
3. Approve the reload.
4. Confirm new build, same pid, inherited fd, marker consumed.
5. Reload back to the release ELF.
6. Confirm `doctor` 6/6 and both copies at the release hash.
7. Reboot when convenient to restore credentials.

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
