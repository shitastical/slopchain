# Security audit

This is a red-team and blue-team audit of the shareable payload and the cloud
control plane. It records what was attacked, what was fixed, what was measured,
and what remains. It does not claim that the payload is impossible to read,
decompile, patch, or rebuild. No ELF that runs on hardware the other person
controls can make that guarantee.

Date: 2026-12-02 UTC. Owner payload: b00055. Shared test build: b00055,
built to an explicit temporary path. The full control build is byte-identical to
the installed owner payload.

## Scope

In scope:

- `payload/build.sh`, `payload/main.c`, `payload/grant.c`, `payload/grant.h`,
  `payload/tweetnacl.c`, and `payload/scrub_shared.py`.
- `cloud/server.py`, `cloud/store.py`, `cloud/link.py`, `cloud/admin.py`, and
  `cloud/grant.py`.
- The shared command surface, the private command surface, the signed grant,
  session creation, heartbeat, revocation, the SSH tunnel, and the MCP surface.
- The tests under `tests/`.

Out of scope:

- The developer's operating system, browser, AI client, SSH client, or local
  malware.
- A compromised VPS, a stolen signing key, or a stolen developer key.
- GoldHEN itself and the PS4 kernel.
- Physical access to the console.
- A complete defense against denial of service on the console or the VPS.

## Assets

1. The private payload source: BGFT install and uninstall, app-id kill, and the
   reload handoff.
2. The MCP tool descriptions, handlers, sequence engine, and install
   orchestration.
3. The Ed25519 grant signing key.
4. Developer keys, MCP session tokens, and the session database.
5. The console, its GoldHEN FTP filesystem, and the owner's network path.
6. Screenshots, logs, and package data that pass through the service.

## Threat model

The main attacker is the recipient of a shared build. That person:

- has the shared ELF and can run `strings`, `readelf`, a disassembler, and a
  debugger on it;
- is on the same LAN as the console and can talk to service and FTP ports
  directly;
- can read and modify their own copy of the ELF;
- may have a valid MCP session while it is active;
- may keep the ELF and any captured grant after access is revoked.

Other attackers are a person who steals an MCP token or developer key, a person
who can read the console filesystem, and a person who finds a copied ELF with no
cloud account.

The console owner is not treated as an attacker who can be stopped. A person
with code execution on the console can patch the payload, attach a debugger, or
replace the binary. The goal is to keep the private toolchain off their machine,
make a copied build useless without the server, and make access revocable. It is
not DRM against the console owner.

## Red-team attempts and results

| Attempt | Result |
|---|---|
| Recover private command names from the shared ELF with `nm`/`readelf` | Failed after the fix. The shared ELF has no symbol table, dynamic table, GOT, or relocations. |
| Recover `BGFT`, `INSTALL`, `KILLID`, `RELOAD`, `ABORT`, or private paths with `strings` | Failed. The shared build has none of those strings. |
| Connect to 9103 with the shared ELF and run commands without a cloud session | Failed without a grant. `ERR CLOUD_GRANT_REQUIRED` is returned before dispatch. |
| Replay an old grant | Exact reuse of the last accepted signature is rejected, including after a payload restart. A different captured grant still works once, until its expiry, at most 60 seconds by default. |
| Patch out the grant check or replace the public key | Works. The console owner controls the ELF. This cannot be prevented in the same process. |
| Reuse the linked kernel credential helpers | Reduced. The shared build now drops the unused helpers, but the `__kernel_init`/kexec/copyin and five ucred functions it needs remain. |
| Traverse out of a console path with `/data/tmp/../../data/acnh/game` | Failed after normalization. The protected prefix check runs after `normpath`. |
| Inject a second command with a newline or carriage return | Failed. The client rejects control characters; the payload rejects them in paths. |
| Use a cloud session with a full developer profile to reach owner tools | Failed. Every cloud session is treated as shared, and the private handlers are hidden and refused before console access. |
| Use a cloud session to kill by app id, write files, read logs, or use a sequence to bypass the same rules | Failed. The tool gate and the console owner-operation guard both reject it. |
| Upload a grant on the LAN and capture it | The link no longer uses FTP for the grant. It sends a signed `GRANT` command over an SSH local forward. |
| Connect to a forwarded FTP or klog port | Failed after the fix. The link opens only the grant-gated service. Direct LAN FTP still exists on the console if the developer is on that network. |
| Plant a symlink at `/user/data/slopvisor` or at a temporary write path | Failed after the data-directory and atomic-write fixes. A non-directory or final symlink now stops the payload. |
| Exhaust cloud sessions or race two session creations onto one tunnel port | Session limit returns 429. Port allocation is serialized with `BEGIN IMMEDIATE`. |
| Send unauthenticated large bodies or slow requests to the cloud server | Body size is capped and auth runs before the body on protected endpoints. Connection-level slowloris limits remain a reverse-proxy responsibility. |
| Make the MCP server return a huge screenshot through a resource read or a sequence | Failed after the image count and byte caps. |
| Break the payload build with a malformed port, build tag, or public key | Rejected before compilation or linking. |

## Blue-team changes

### Shared ELF

`SLOPVISOR_PROFILE=shared` does all of the following:

- builds with `-g0`, function and data sections, and `--gc-sections`;
- compiles out the private command branches, including install, uninstall,
  BGFT, kill by app id, reload, state, commit, promote, abort, and the service
  log reader;
- gives shared `PING` only `OK` and shared `CAPS` only `OK profile=shared`, so
  the build tag, pid, uptime, and command inventory are not reported;
- uses the fixed `slopvisor-shared` label, not the owner build counter;
- compiles out the reload handoff and inherited-listener path;
- compiles out the boot-marker writer, so the shared build does not create
  `/user/data/slopvisor-boot.txt`;
- links the Ed25519 verifier and the embedded public key;
- strips, removes `.dynsym`, `.dynstr`, `.hash`, `.gnu.hash`, `.dynamic`, and
  the GOT sections, then runs the section-aware scrubber;
- refuses to build without a 64-hex `SLOPVISOR_GRANT_PUBKEY`;
- refuses to overwrite `payload/slopvisor.elf`.

### Signed grant

The server creates an Ed25519 key on first start. The private key stays in
`cloud/grant.key` with mode `0600`; the parent directory is created `0700` and
the server refuses broader key permissions. The public key is compiled into the
shared ELF. For each session the server signs:

```
slopvisor-grant-v1
<expires unix seconds>
<session id>
```

The signature covers that exact text. The payload checks the prefix, the
session charset and length, the signature, and the expiry. It reads the grant
from `/user/data/slopvisor/grant` for every command. `PING`, `CAPS`, `QUIT`, and
all shared commands are gated. A command without a valid grant gets
`ERR CLOUD_GRANT_REQUIRED` and the connection closes. The replay check compares
a candidate signature with both the in-memory last signature and the installed
grant file, so an exact re-send is rejected even after a restart.

The link delivers the grant as one compact service command:

```
GRANT <expires> <session id> <signature>
```

It sends that command through a local SSH forward to the VPS loopback service
port, which is bound by the same connection's remote forward to console 9103.
The payload verifies the signature and writes the grant file itself with an
atomic `0600` write. The grant never crosses the developer's LAN in plaintext,
and the link no longer needs FTP credentials for it. `GRANT` is the only
command allowed before the normal grant check; it cannot mint authority, only
store a grant that already verifies.

The default TTL is 60 seconds; `SLOPVISOR_GRANT_TTL` accepts 30 to 3600 seconds.
A session grant is capped to the session's remaining lifetime. The link
requests a new grant on every heartbeat and sends it over the same forward.

### Cloud surface

The cloud handler rejects private tools before it touches a console, enforces a
shared path policy, caps request bodies at 1 MiB, caps JSON-RPC batches, and
rejects a second concurrent call on one session with 429. Session creation is
limited per developer. Revocation removes the session from the in-memory
console map and the per-session lock map, so the next `/mcp` call returns 401.
The link closes the tunnel when its next heartbeat is refused.

`CloudHTTPServer` caps concurrent connections at 128 and reads request bodies
against an absolute deadline, so a client that trickles bytes cannot hold a
session lock indefinitely. Ambiguous framing is rejected: exactly one
`Content-Length` is required and `Transfer-Encoding` is refused. Request logs
replace non-printable characters before writing to the operator terminal.

The cloud MCP surface is narrower than the local owner surface. It hides the
service log, kernel log, file list/download, and file-mutation tools. A cloud
`console_info` call returns reachability and the shared profile only; it never
returns the console host, port, build tag, pid, uptime, or command inventory.
Cloud tool failures are reduced to a generic `console operation failed` text so
host and port values do not leak through exception strings. `initialize`
reports the profile as `shared`, not the owner build tag. A local shared session
uses the same redacted `console_info` and hides the same private tools. The
console layer also refuses owner operations on a cloud session, so hiding a tool
is not the only check.

`cloud/server.py` authenticates before reading a request body on protected
endpoints, rejects non-finite JSON, caps responses, sends security headers, and
evicts revoked session consoles. `cloud/store.py` refuses a symlinked database,
uses mode `0600`, stores only hashes of developer keys and MCP tokens, creates
random session ids, and serializes short port allocation inside
`BEGIN IMMEDIATE`.

### Local files and build inputs

- The data directory is created `0700`. A final-component symlink fails
  `O_NOFOLLOW`, and a non-directory stops the payload instead of redirecting
  grant, log, or reload writes.
- Atomic writes use `O_EXCL | O_NOFOLLOW`, mode `0600`, a temporary name, and
  rename. A stale temporary file is removed once; a planted symlink is never
  followed.
- The grant file is opened with `O_NOFOLLOW`.
- Service log and owner state files are `0600`.
- `payload/build.sh` validates `SLOPVISOR_PORT` as 1-65535 and
  `SLOPVISOR_BUILD_TAG` as 1-32 safe characters.
- `cloud/link.py` writes its session file atomically with mode `0600`, refuses a
  planted symlink, rejects invalid SSH and console fields, and disables HTTP
  redirects.

## Evidence

### Shared ELF, final test build

- Source: this `payload/` tree, `SLOPVISOR_PROFILE=shared`,
  `SLOPVISOR_GRANT_PUBKEY=50a36fd1...b2ccc`, explicit `OUT` in the temporary
  directory.
- Build: b00055. The build counter is not embedded in the shared ELF.
- Size: `1,155,040` bytes.
- SHA-256: `c9bfda470ef633114ae0ed57db827f2355443b80a10f064bea8a8af5170abb21`.
- Sections: `.text` `0x15a87`, `.rodata` `0x15b0`, `.data` `0x10`, `.bss`
  `0x370`, `.stack` `0x100001`. No `.dynsym`, `.dynstr`, `.symtab`, `.dynamic`,
  or `.got`.
- `readelf -sW`: no symbol table.
- `readelf -rW`: no `R_X86_64` relocations.
- `readelf -dW`: no dynamic section.
- Private-string check
  `BGFT|INSTALL|UNINSTALL|KILLID|LAUNCHT|RELOAD|COMMIT|PROMOTE|ABORT|handoff|KERNEL_OFFSET|/data/acnh|slopvisor-b000|main pid|listening on|log fd|service.log|starting pid`
  returns no matches.
- Grant strings are present: `SLOPVISOR-GRANT-V1`, `GRANT %23s %79s %159s`,
  `ERR CLOUD_GRANT_REQUIRED`, `ERR CLOUD_GRANT_INVALID`,
  `ERR CLOUD_GRANT_REPLAY`, `ERR CLOUD_GRANT_WRITE`, and `OK profile=shared`.
  `SHOTINFO %15s` and `SHOTGET %511s` are present as public shared commands.
  The legacy FTP grant helper was removed from `cloud/link.py`; grant delivery
  has one path.
- The only `ps4-kit` strings left are `/user/data/ps4-kit/boot-trace.log` and
  `/user/data/ps4-kit/crash.log`. Shared `WAIT` uses them for progress and
  crash detection. They reveal two log paths, not private command code.
- The shared build has no log writer and no boot-marker writer.

### Full ELF, owner control build

- Same source tree and build script, `SLOPVISOR_PROFILE=full`.
- Build: b00055.
- Size: `2,389,352` bytes.
- SHA-256: `4ceb738b970cdaf0bc853a9517edd530119d3cf8d8401607fbe81f93b7437de6`.
- The full build is byte-identical to the installed owner `payload/slopvisor.elf`
  at b00055. It carries DWARF and must not be distributed. The historical
  b00054 artifact and its ledger row are unchanged.

### Grant verification harness

The exact `payload/grant.c`, `payload/tweetnacl.c`, and
`payload/tweetnacl_random.c` were compiled on the host. The harness verifies:

- a grant signed by the test private key is accepted while fresh;
- the same grant is rejected after expiry;
- a changed session id is rejected;
- the compact `expires/session/signature` path used by `GRANT` accepts the same
  signature and rejects the changed session.

### Test suites

`python3 -m unittest discover -s tests -v`

- 130 tests, all passing.
- Cloud suite: 37 tests, including ambiguous HTTP framing, grant-retry replay
  handling, and revocation rechecked after the session lock.
- Payload grant harness: 1 test.
- Includes store lifecycle, key permissions, link input validation, grant
  delivery, SSH forward construction, cloud redaction, cloud private-tool
  refusal, full-profile cloud refusal, path traversal, sequence policy,
  screenshot caps, installer tests, and reload transaction tests.

### Build guards

- Shared build without `SLOPVISOR_GRANT_PUBKEY`: exits 1.
- Shared build with `OUT=payload/slopvisor.elf`: exits 1 and leaves the owner
  ELF unchanged.
- A missing or malformed public key is rejected before link.
- Post-link checks reject any remaining symbol table, dynamic table, or
  relocation in the shared output.
- The shared build requires the SDK's `crt/kernel.c`, compiles it with hidden
  visibility and function/data sections, and fails if `kernel-lnc.o` is used or
  an unused kernel credential, root-directory, jail-directory, VM-protection,
  or QA-flag helper survives.
- Malformed port and build-tag values are rejected before compilation.

## Findings

### 1. Private symbol names were recoverable from the first shared build

Severity: high before the fix.

The first shared ELF kept a dynamic symbol table and names for private helper
functions. `nm` and `readelf` could recover the private command surface even
after the branches were compiled out.

Status: fixed. The final shared build has no symbol table, dynamic table,
relocations, or private command strings. The build fails if any of those checks
fail.

### 2. Direct LAN access bypassed the cloud

Severity: high before the fix.

Anyone on the console's LAN could connect to port 9103 and run the shared
commands without a cloud session. Revoking the developer did not stop that
connection.

Status: reduced, not eliminated. Every shared command now requires a valid
Ed25519 grant. The grant is fresh for 60 seconds and is refreshed only by a live
heartbeat. After revocation, the last grant expires and direct commands fail.
The remaining bypass is patching the check in the ELF, which is finding 4.

### 3. The shared ELF still contains a kernel credential primitive

Severity: high residual, reduced.

The shared payload raises the host process authid and capabilities at startup.
The prebuilt `payload/prebuilt/kernel-lnc.o` is one `.text` section, so
`--gc-sections` could not drop its unused helpers. The shared build now compiles
the SDK's `crt/kernel.c` with function sections, data sections, and hidden
visibility, then links with `--gc-sections`. The build fails if the unused
credential, root-directory, jail-directory, VM-protection, or QA-flag helpers
survive.

The dependency closure that remains is still powerful:

- `__kernel_init` and `kexec`, plus the kexec helpers needed to locate the
  kernel image and resolve copyin/copyout;
- `kernel_copyin`, `kernel_copyout`, and `kernel_get_proc_ucred`;
- `kernel_get_ucred_authid`, `kernel_get_ucred_caps`,
  `kernel_get_ucred_prison`;
- `kernel_set_ucred_authid`, `kernel_set_ucred_caps`.

`kernel_set_ucred_uid`, `kernel_set_ucred_ruid`, `kernel_set_ucred_prison`,
`kernel_set_proc_rootdir`, `kernel_set_proc_jaildir`,
`kernel_set_vmem_protection`, and `kernel_set_qaflags` are no longer in the
shared ELF. A developer who owns the console can still use the retained
credential primitives, and can patch the gate; this does not become safe against
a motivated console owner. It is a smaller reusable surface, not the private
install or reload logic.

Status: reduced and guarded. The prebuilt object remains in the tree for the
full owner build and for older SDK checkouts; the shared build requires the SDK
source and refuses to link the monolithic object.

### 4. A console owner can patch out the grant check

Severity: high residual.

The shared payload is an ELF on hardware the developer controls. They can
replace the embedded public key, patch the grant check, patch the open path, or
run their own payload. None of these can be prevented by code that runs in the
same process.

Status: accepted and stated in the public docs. The gate is a revocation and
copy-control measure, not anti-tamper. The only design that keeps console code
off the developer's machine is a hosted console that they never receive an ELF
for. That trades local latency and single-console capacity for that property.

### 5. The cloud link exposed the whole console filesystem through FTP

Severity: high before the fix; operational residual after it.

The link used to open SSH remote forwards for GoldHEN FTP and klog so cloud
screenshots could use FTP. That made the console's general root-like file
service reachable from the VPS. The link now forwards only the grant-gated
service. Cloud screenshots call `SHOTINFO` and `SHOTGET`; the payload walks only
`/user/av_contents/photo`, rejects `..`, and opens every component below the
photo root with `O_NOFOLLOW` so a symlinked parent or final component cannot
redirect it. It also caps the image at 8 MiB and returns only `image/png` or
`image/jpeg` from the fixed path.

The console's own GoldHEN FTP listener still exists. It is not forwarded by the
cloud link, and a cloud session has no FTP client, but a developer who is
physically on the console's LAN can reach port 2121 directly if it is open.
That is outside the payload's control. Firewall FTP off shared-console networks
or use a hosted console.

Status: fixed for the cloud tunnel. Direct LAN FTP remains an operational
network exposure, not a tunnel or MCP design path.

### 6. The grant is a bearer file with a replay race

Severity: medium residual, reduced.

The grant is signed and delivered over SSH, so a LAN capture no longer exposes
it. Anyone who can read `/user/data/slopvisor/grant` on the console can use it
until it expires. A captured `GRANT` command that differs from the installed
signature can still be sent once by an attacker; the payload remembers the last
accepted signature and also compares the installed grant file, returning
`ERR CLOUD_GRANT_REPLAY` for an exact repeat. A later heartbeat normally gets a
new expiry and signature; if it repeats the exact bytes, the link treats the
replay error as already delivered. This closes the exact re-send loop across a
restart. It does not
stop a race before the legitimate first delivery, and it does not bind the grant
to one console. A captured grant for one shared console can still be used
against another shared console that has the same public key, until expiry.

Status: reduced, not eliminated. Mitigations are the 60 second default TTL, the
`0700` data directory, the `0600` grant file, the durable replay check, the fact that the
grant is useless without network access to the console, and immediate session
revocation. Binding the grant to a console nonce or public key is a future
protocol change; it cannot be completed without a per-console identity that the
server can verify before signing.

### 7. Clock skew affects expiry

Severity: low.

The payload compares the grant expiry with the console clock. A console with a
clock far in the past accepts grants longer than 60 seconds. A console with a
clock far in the future rejects every grant.

Status: accepted. The service depends on the console clock being roughly
correct. The link cannot fix the console clock without another privileged path.

### 8. The cloud server is a single point of trust

Severity: high if compromised.

The server holds the grant signing key, the private toolchain, developer keys,
and the console map. A server compromise lets an attacker create sessions and
sign fresh grants. TLS and host hardening are part of deployment, not the
payload.

Status: operational. Use a dedicated VPS, a TLS reverse proxy, a firewall that
allows only 443 and 22, a non-root service user, and an offline backup of the
database and signing key. Keep the signing key `0600`. Rotating the signing key
requires rebuilding and redistributing the shared ELF, because the public key is
compiled in.

### 9. Unauthenticated request handling can be used for resource exhaustion

Severity: medium operational.

`CloudHTTPServer` creates one thread per connection. It enforces a 1 MiB body,
a session lock, auth-before-body on protected endpoints, a global 128-connection
cap, and an absolute 15-second body-read deadline. It rejects duplicate
`Content-Length` headers and any `Transfer-Encoding`. The MCP handler rechecks
the session after acquiring its lock, so a revoke that lands while a request is
queued cannot let that request run. An attacker who can reach
the HTTPS endpoint can still slow-walk request headers, so the reverse proxy
should enforce header timeouts, connection limits, and rate limits.

Status: reduced. The server refuses a non-loopback bind unless
`SLOPVISOR_CLOUD_INSECURE=1` is set, which is for development only.

### 10. Session tokens and link state are local secrets

Severity: medium operational.

The link receives an MCP token and writes a local session file with mode `0600`.
Any process running as the same user can read it. The token is also present in
the link process memory. Revocation is the recovery path if a token leaks.

Status: accepted. Run the link as a dedicated user, do not share the session
file, and revoke the session if the machine is lost.

### 11. A full-profile cloud session still runs a full payload

Severity: high if misconfigured.

The cloud MCP layer hides owner tools for every cloud session, including a
developer whose profile is `full`. But the full payload on port 9103 has no
grant gate. If a full payload is installed on a console the shared developer can
reach, the developer can use the direct service protocol without the cloud.

Status: operational. Never install the full payload for a shared developer.
Use `--profile shared` for every developer key and keep the owner payload on the
owner console only. The cloud gate is not a substitute for the payload profile.

### 12. Shared WAIT leaves two `ps4-kit` log paths

Severity: low.

`WAIT` reads `/user/data/ps4-kit/boot-trace.log` and
`/user/data/ps4-kit/crash.log` for progress and crash detection. Those strings
remain in the shared ELF because the shared `WAIT` command needs them. They
reveal two integration log paths, not install or reload code. Changing them
would break the current progress heuristic.

Status: accepted and documented.

### 13. `GRANT` is an unauthenticated signature-check endpoint

Severity: low.

An attacker who can reach 9103 can send malformed `GRANT` commands and make the
payload run Ed25519 verification. The command cannot store an invalid grant, and
the work is small. An exact replay of the last accepted signature is rejected;
the remaining race is finding 6.

Status: accepted. The service is single-connection and short-lived; a full rate
limit would add state to the shared payload.

### 14. Full-profile `INSTALLU` uses plain HTTP

Severity: medium for the owner path only.

`INSTALLU` downloads a package URL in the full build. If the URL is HTTP, the
package and any redirect chain are not authenticated by TLS. The full build is
owner-only and not part of the shared surface.

Status: accepted for the owner tool. Use an HTTPS package URL with a trusted
certificate when the source supports it.

### 15. A shared SSH account can bind another session's loopback ports

Severity: high operational.

The link binds remote loopback ports through SSH. `GatewayPorts no` keeps them
on the VPS loopback interface, but it does not isolate one developer from
another when every developer uses the same SSH account. A developer with shell
access to that account can bind a port before another link does and receive
that session's cloud traffic, including a fresh grant. The control plane cannot
distinguish the SSH users behind a tunnel.

Status: deployment control. Use a distinct SSH account per developer and add
only that developer's key; on OpenSSH versions that support it, use
`PermitListen="127.0.0.1:*"` to constrain the remote forward. Do not give
multiple shared developers one SSH login. A shared account remains a full
compromise of every link on it.

### 16. Shared paths and logs are still observable on the console

Severity: medium residual.

The payload runs with raised credentials. A local process with enough privilege
can read the grant, inspect the process, or attach a debugger. The `0700` data
directory blocks ordinary users, not root or the console owner.

Status: accepted. This is the same trust boundary as finding 4.

## Residual risk summary

| Risk | Can the shared build stop it? |
|---|---|
| Reading the shared ELF | No. The file can always be disassembled. |
| Seeing the private install, BGFT, app-id kill, and reload code | Yes, it is not in the shared build. |
| Using the shared build without the server | No, unless the grant check is patched. |
| Patching the grant check | No. The console owner controls the machine. |
| Reusing kernel credential helpers | No. A reduced kexec/copyin/ucred closure remains linked. |
| Rebuilding pad, screenshot, and launch | No. Those are public features. |
| Keeping access after revocation | Not after the current 60 second grant expires, unless the payload is patched. |
| Replaying a captured grant | Not the exact last signature, including after a restart; a different captured grant can be used once until it expires. |
| Reading or deleting console files through the cloud tunnel | No. Only the grant-gated service is forwarded. Direct LAN FTP is still a console-side exposure. |
| Recovering the installer or hot reload | Not from the shared ELF. |
| Preventing a determined console owner from extracting the payload | No. |

## Deployment checklist

- Build shared payloads with the production grant public key, never the test key
  in this audit.
- Never distribute the full profile or the owner `payload/slopvisor.elf`.
- Put the control plane behind TLS and a reverse proxy with connection limits,
  header timeouts, body limits, and rate limits.
- Firewall the VPS to 443 and 22 only. Restrict SSH users and key options.
- Use a distinct SSH account per developer. A shared SSH login lets one
  developer bind another session's loopback tunnel port.
- Set `GatewayPorts no`. Allow only the remote service forward the link needs,
  and allow local forwarding only to the VPS loopback service port used for
  grant delivery.
- Run the cloud service as a dedicated non-root user.
- Keep `cloud/grant.key` and the database `0600`; keep an offline backup.
- Do not forward FTP or klog in the cloud link. If a shared developer is on the
  console's LAN, block GoldHEN FTP (2121) there or treat it as full console
  access; the MCP file-tool policy does not protect that path.
- Revoke developer keys and sessions immediately when a machine is lost.
- Rotate the grant key and rebuild the shared ELF if the signing key is exposed.

## Conclusion

The shared build no longer exposes the private command surface in its symbol
table or strings, and it does not contain the installer, BGFT, app-id kill, or
reload code. The cloud plane keeps the MCP tools and orchestration on the
server. The signed grant is delivered over SSH, and a copied ELF fails without a
live session or a patched check.

The remaining risks are real. A console owner can patch the gate, the shared
ELF still contains a reduced kernel credential primitive, a captured but
different grant is valid once for up to 60 seconds, clock skew can stretch that
window, and a developer on the console's LAN can still reach GoldHEN FTP if it
is enabled. The cloud tunnel itself no longer carries FTP or klog. Therefore
this build can support revocation and reduce casual reverse engineering, but it
cannot support a claim that nobody can recreate, decompile, or reverse engineer
the application.

If the requirement is that the developer never has the console code at all, use
a hosted console. The developer connects to a console the owner operates and
never receives an ELF or a network path to the console. That is the only model
that removes the code and the FTP path from their machine, and it changes the
latency and capacity assumptions.
