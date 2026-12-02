# Pairing, and why the phone app is optional

> **Current entry point:** use `python3 slopvisor.py setup` (or `pair`) from the
> repository root. On 13.52 `pair` captures the Add Device screen, OCRs the code
> and submits it automatically; on other firmware it prompts for the 8 digits.
> The `autojb.py` snippets below are historical/component-level commands.

The original goal was to pair without the PS4 Second Screen app and without a
PSN login on the phone. The short version:

> **The credential the app presents is already stored, in plaintext, on the
> console.** Once the console is jailbroken, `harvest_credential.py` reads it
> over GoldHEN FTP and writes `credentials.json`. No phone, no app, no PSN
> sign-in on the host.
>
> The console still checks that *a* device is registered. That is one 8-digit
> code shown on the TV, sent with `--pair --pin`; the phone app is only one
> possible client for that step.

The long version, including the experiment that proves the console actually
validates it, is below.

## What the app is doing

The Second Screen app is not a controller protocol client in any special sense.
It is a DDP client that:

1. finds the console on UDP 987 (`SRCH * HTTP/1.1`, sees `host-request-port`),
2. opens the control channel on that TCP port (997 here),
3. completes a `pcco` handshake and sends a 384-byte login packet containing a
   64-hex `account_id`,
4. sends 48-byte key-press frames.

The only thing that requires a human and a Sony account is step 3's credential.
Everything else is already implemented here, which is why the automation can
drive the console once it has that one value.

`capture_credential.py` in this repo is the mirror image of the app's setup
flow: it impersonates a *console* on UDP 987, so when you tap its name in the
app, the app hands over the credential. That is how the first one was obtained.

## The APK (26.10.0): where the value actually comes from

The app was pulled from a phone with ADB (`com.playstation.mobile2ndscreen`,
version 26.10.0, 3,354,036 bytes, sha256
`75ce7e3fa63951395ae152cb264c0dba3a61605dfadbe24776c116b3d9b118c9`) and decoded
with apktool. It does not derive the credential:

- Its only sign-in is Sony account SSO (`ca.*.account.sony.com/api/authn/v3`,
  `.../authz/v3/oauth/token`, `id*.sonyentertainmentnetwork.com`).
- `E0/*` handles the OAuth `id_token`; `G0/i.smali` parses the token JSON and
  reads the `account_id` claim; `b1.smali` sends that value as
  `user-credential:` in the DDP `WAKEUP` packet and in the 384-byte login.

So the value is a PSN account id, fetched after a sign-in. There is no local
computation to reproduce, which is why an invented credential is refused even
with a valid PIN. The reversal also explains why the app requires a PSN login
before it will talk to a console at all.

## The credential logs in without a PIN — while a device is registered

A harvested credential was tested from a device name the console had never
seen, with an empty PIN:

```
ps4-autojb          login= True loggedin= True
autojb-harvest-test login= True loggedin= True
```

So the PIN is not checked on every login. That is not the same as "no
registration": the console still requires that *some* device is registered
for the account, and it does not care what that device calls itself.

Removing the device proves the difference. Delete `credentials.json`, remove
the device under `Settings > Mobile App Connection Settings`, harvest again
(the value is unchanged, sha256 prefix `c45f0614`) and log in:

```
Login Failed; Reason: Device not registered
```

No phone is needed to recover from that, but it is a real check, not a
formality.

## Registering without the phone app

1. On the console: `Settings > Mobile App Connection Settings > Add Device`.
   It displays an 8-digit code.
2. On the host:

```bash
python3 slopvisor.py --host 192.168.0.2 pair --pin 12345678
```

`--pair` harvests the credential over FTP if it does not have one, sends the
PIN in the login packet, and writes `credentials.json` once the console
accepts it. The code comes from the TV, not from the phone; the app would ask
you to type the same digits.

After this one registration, logins need no PIN and the service is
self-sufficient.

## The experiment: is the credential validated?

If the console simply registered a device on first pairing and accepted
whatever credential that device presented afterwards, then any 64-hex string
would work and the app would have been unnecessary all along. It does not.

On a paired console, same device name, same network:

```bash
python3 - <<'PY'
import json
from pyps4_2ndscreen.ps4 import Ps4Legacy
real = json.load(open("credentials.json"))["credential"]
for label, cred in (("dummy", "a"*64), ("real", real)):
    p = Ps4Legacy("192.168.0.2", cred, device_name="ps4-autojb", auto_close=False)
    try:
        p.open(); print(label, p.login(""), p.loggedin)
    except Exception as e:
        print(label, type(e).__name__, e)
    finally:
        p.close()
PY
```

```
dummy: EXC LoginFailed: PS4 Refused Connection
real:  True True
```

So the 32-byte value is a real bearer secret, checked on every login. It is not
a "device id" the console issues; it is an account credential.

## Where it lives

With the console jailbroken, list the user homes over GoldHEN FTP:

```bash
curl -s ftp://192.168.0.2:2121/system_data/priv/home/
```

```
19a619a9
19a619aa
```

Each is a PSN user. Its `config.dat` (8 KiB, fixed-width records, NUL padded)
contains a record with:

| Field | Example (redacted) |
|---|---|
| NP host | `<online-id>@b5.us.np.playstation.net` |
| date of birth | `<yyyy-mm-dd>` |
| **account credential** | **64 lowercase hex chars** |
| email | `<address>` |
| online ID | `<name>` |
| locale | `en-US` |

The credential sits at `offset 4428`, NUL-terminated, immediately after the DOB
field. `harvest_credential.py` anchors on the NUL terminator and the 64-hex
shape, so a layout shift in a firmware update fails loudly (no match) instead of
returning a wrong value.

Only the credential is kept. The rest of the file is PII and is discarded in
memory — it is never written to disk by the harvester.

## What this changes

| Before | After |
|---|---|
| Pair with the phone app, which needs a PSN sign-in | Run one command against a jailbroken console |
| Copy a credential by hand from a capture | `credentials.json` written with mode 600 |
| Re-pair if the file is lost | Re-harvest any time the console is jailed |
| Re-add the device with the phone app | Re-add it with the console's own 8-digit code |
| Credential capture needs root (binds UDP 987) | Harvest needs nothing but FTP |

The harvester is stdlib-only (`ftplib`), so it runs anywhere Python does,
including an Android TV stick running Termux.

## The bootstrap problem (read this)

The dependency is circular **once**:

```
credential ──► automate the jailbreak
jailbreak  ──► read the credential
```

On a console that has never been jailbroken, there is no FTP, so there is
nothing to harvest. The first jailbreak still has to happen one of these ways:

1. **By hand, once.** Open the browser, run the host page, get GoldHEN. From
   then on the host harvests the credential and every later boot is automatic.
2. **With the console's own Add Device code, once**: `--pair --pin <code>`.
   No phone app and no PSN login on a phone; this is the normal path.
3. **With an existing credential** for the same PSN account from another
   console or from `ps4-waker` / Home Assistant.

After that one-time step, the service is self-sufficient: `harvest_credential.py`
can run on a schedule, and losing `credentials.json` is no longer a re-pairing
event.

There is no known way to read `/system_data/priv` without code execution on the
console. Any claim otherwise should be treated as a different exploit, not a
pairing trick.

## Open questions

Honest list of what was **not** established:

- **Is the credential account-scoped or console-scoped?** The file is per-user
  account data and the value is checked on login, which suggests account-scoped
  and portable between consoles signed into the same PSN account. Not tested:
  that needs a second console.
- **Does it rotate?** Unknown. It survived reboots, a GoldHEN reload and
  multiple logins in testing. Re-harvesting is cheap, so rotation is not a
  problem in practice.
- **Is it the same value Remote Play uses?** Not investigated; different
  protocol, same account data directory.
- **Does the app derive it, or fetch it?** Answered by the APK: it fetches it.
  The app signs in to Sony SSO, decodes the ID token and reads its `account_id`
  claim. No local derivation, which is why an invented credential is refused.

If you want the app-side answer anyway, the APK is the place to look: the
credential is either returned by a PSN endpoint or read from the app's own
storage after sign-in. Neither is needed to run this service.

## Reproducing

```bash
# console must be jailbroken (GoldHEN FTP on 2121)
.venv/bin/python slopbreak/harvest_credential.py --host 192.168.0.2 --dry-run
.venv/bin/python slopbreak/harvest_credential.py --host 192.168.0.2
python3 slopvisor.py pair
python3 slopvisor.py pair --pin <code>      # if the device was removed
python3 slopvisor.py status                 # credential=set, jailbreak probe
```

`--dry-run` reports which user directory has a credential and writes nothing.
The credential is never printed; use `--probe` to prove it works.

## Security

`config.dat` is the most sensitive file on the console short of the account
database: it holds the credential plus the account's email, online ID and date
of birth. Treat any copy of it as a secret.

- The harvester never persists it.
- Do not `curl` it to disk "to look at it".
- Do not commit `credentials.json` (already in `.gitignore`).
- The credential is a bearer token for console control, not a PSN password, but
  it is still account-linked — see [docs/security.md](docs/security.md).
