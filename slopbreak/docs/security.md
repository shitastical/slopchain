# Security

This service holds a credential that can control a console, and it listens on
the LAN. Both are worth being explicit about.

## What the credential is

A 64-character hex string sent as `account_id` in the login packet. It is a
bearer token for the console's second-screen control service:

- It is **not** the PSN password and cannot be used to sign in to PSN.
- It **is** enough to press buttons, launch titles and put the console in
  standby from the LAN, with no PIN, once the credential is known **and a
  device is registered**. Removing the device in settings revokes login until
  a new PIN registers one.
- It is per-account, not per-device: every second-screen client for that
  account presents the same value, though each client must be registered once.

The console accepts it over a channel that is obfuscated, not TLS. Anyone who
can capture LAN traffic between the host and the console during login can read
it.

## Storage

| Item | Where | Protection |
|---|---|---|
| `credentials.json` | next to `config.toml` | `chmod 600`, gitignored |
| `config.toml` | same | gitignored (it may contain the credential) |
| credential in memory | process | plain string, as the library requires |
| `config.dat` on the console | `/system_data/priv/home/<uid>/` | not ours to protect; contains PII |

The console-side source is the worst of these: `config.dat` holds the
credential **and** the account's email, online ID and date of birth in
plaintext. `harvest_credential.py` reads it into memory, extracts the one
64-hex field and drops the buffer. Do not `curl` that file to disk, do not
include it in a bug report, and do not back it up.

`--pair` applies mode 600 to the credential file. The service unit also uses
`UMask=0077` to restrict newly created files by default. Neither measure repairs
permissions on existing files. It never prints the credential; `--probe`
prints `credential=set`, not the value. Do not paste it into an issue, a chat, or
a screenshot.

## Logging leak (known issue)

`pyps4-2ndscreen` logs every packet at `DEBUG`:

```
DEBUG TX: 384 b'800100001e000000...3865323434...'
```

That frame contains the credential as ASCII hex. Running with `-v` therefore
writes a usable token into your log, your journal, and anything that ships logs
off the box.

**Mitigations, in order of preference:**

1. Run at `INFO` in production. `slopbreak/autojb.py` defaults to `INFO`. The
   harvesting path does not log the credential at all.
2. Keep any verbose capture local and private. Removing `TX:` lines alone is
   not a guarantee that the remaining log contains no credentials or personal data.
   Prefer a short, manually reviewed diagnostic summary over sharing raw logs.
3. If a verbose log has already left the machine, treat the credential as
   exposed and remove the registered device. Re-pairing does not rotate the
   account credential.

The fix belongs in the library (redact the login frame), not in this
orchestrator; the code here is kept byte-identical to what was verified, and
patching a dependency after the fact would invalidate the proof.

## Threat model

| Attacker | Capability | Mitigation |
|---|---|---|
| Someone on the same LAN | can press buttons if they have the credential | keep it off shared machines; segment IoT Wi-Fi |
| Someone who can sniff LAN traffic | can capture the credential during login | wired or trusted Wi-Fi; do not pair on public Wi-Fi |
| Someone with the console | can remove paired devices, change the PIN | physical access is game over anyway |
| Internet attacker | exposure depends on routing, forwarding and firewall rules | do not forward bridge or console services |
| Malicious page in `host/` | the console runs it as the exploit | only serve pages you trust; keep `host/` out of git |

The host page is the sharpest edge: it is arbitrary code executed on the
console with kernel privileges after the chain succeeds. The bundled host tree
is intentionally tracked so it can be audited, but treat it like a binary: pin
its version, review any vendor update, and do not let anything else write to it.

## Exposure

The host HTTP listener (TCP 8000 by default) serves `host/` and a read-only
`/status` JSON without authentication. The console-side full-profile service
also listens on TCP 9103 without authentication or TLS (see
[service protocol](../../slopkit/docs/PROTOCOL.md)); the two listeners are
separate trust boundaries. Other enabled console services need their own
access controls. Restrict both host and console to a trusted, isolated network;
do not expose them through port forwarding or public interfaces.

For the host HTTP listener:

- bind it to the LAN interface only (`host_page.bind = "192.168.0.7"`),
- or turn serving off (`host_page.serve = false`) and point
  `host_page.exploit_url` at another host.

`/status` exposes the console IP and whether it is jailbroken. That is minor,
but it is still reconnaissance; do not expose the port to the internet.

## Linux service isolation

The supplied systemd unit denies privilege escalation through exec, makes
kernel tunables, kernel modules and control groups unavailable for modification
through the unit's sandbox, and sets a private creation mask (`0077`). These
are defense-in-depth controls, not a substitute for a dedicated unprivileged
service account or network isolation. The system unit still runs as root
unless an administrator configures `User=`. Existing files and explicit mode
changes are not covered by the creation mask. Review ownership and access to
the installation directory and local run data before deployment.

## Console-side hygiene

- Block updates at the DNS or router level. A console that updates is a console
  that no longer runs this.
- Turn off `Stay Connected to the Internet` in rest mode.
- Do not sign in to PSN on a jailbroken console if you care about the account.
- Keep a copy of the working `host/` bundle offline. If the online host
  disappears, the cached page will 404 and the automation will silently stop
  working.

## If the credential leaks

1. On the console: `Settings > Mobile App Connection Settings` → remove the
   device.
2. Re-register only if you want this host back: Add Device → `--pair --pin`.
   The credential itself does not change.
3. Update `credentials.json` on every host that uses it.

Removal was tested: after deleting the device, the unchanged credential is
refused with `Device not registered`. So removal is a real revoke for this
credential; getting back in needs the PIN shown on the console, which a remote
attacker does not have. The experiments are in [../PAIRING.md](../PAIRING.md).
