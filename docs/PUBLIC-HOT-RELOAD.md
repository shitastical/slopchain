# Hot-reloading a GoldHEN payload without rebooting the PS4

A practical note for people iterating on PS4 payloads.

GoldHEN's BinLoader on port 9090 injects a raw ELF into an **existing** system
process. It does not create a new process and it does not reboot the console.
That means you can replace the code inside the payload's host process without
restarting the machine — but only if the old payload gets out of the way
cleanly and the replacement can keep serving on the same listening socket.

This write-up describes that handoff. It is deliberately narrow: just the
reload mechanism, no application protocol and no project-specific features.

The descriptor handoff was live-tested on a PS4 running firmware **13.52** with
GoldHEN 2.4b18.10: two replacements, the same host PID and listening descriptor,
no reboot. Treat it as a pattern, not as a promise that every GoldHEN build
behaves identically.

## The problem

A payload that listens on a fixed TCP port normally cannot be replaced by
injecting another ELF:

- The old listener is still bound to the service port. Closing it before
  injection takes the service offline.
- A later injected payload cannot reliably `bind()` that port. In the observed
  GoldHEN host, `bind()` returns `EPERM` because the injected host's authid and
  capability mask are insufficient, not because the port is merely occupied.
  `EADDRINUSE` would be a different error.
- Raising the host process's VDA authid and full capability mask works for the
  **first** generation at boot. Keeping those credentials raised does **not**
  make a later injected generation's `bind()` succeed. One failed attempt still
  reported `errno=1` (`EPERM`) with the old generation's raised credentials
  still in place.
- Closing the old socket before injecting the replacement takes the service
  offline. If the replacement then fails, there is no way back without a
  reboot.

The important observation is that a file descriptor belongs to the **process**,
not to the payload thread that created it. If the old payload thread exits with
the socket still open, the descriptor remains valid. The replacement ELF can
adopt it and continue accepting connections.

## What does not work

These are the dead ends I hit, so you do not have to repeat them:

1. **Close the listener, then `bind()` in the replacement.**
   Fails with `EPERM`, and the service is already offline.

2. **Keep the raised VDA authid and full caps across reloads.**
   The replacement still got `EPERM` on `bind()`.

3. **Use a fixed descriptor number and `dup2()` it.**
   A flat payload generally cannot link `dup2`, `fcntl`, or `getsockopt`
   normally: those calls can introduce PLT entries and dynamic relocations, and
   the loader does not resolve them. Carry the real descriptor number in a
   handoff file instead. No fixed fd assumption is needed.

4. **Wait for the old port to close before injecting.**
   With handoff the listener never closes. Port closure is not evidence that the
   old thread exited.

5. **Probe port 9090 with an empty TCP connection.**
   GoldHEN's BinLoader can treat an empty connection as a failed payload and stop
   listening. Every 9090 contact should be an actual ELF upload.

## The handoff file

The old and new payloads need a small, durable message. A simple key/value text
file is enough:

```text
token=1701069902677 fd=24 port=9103 mode=normal
```

Fields:

| Field | Meaning |
|---|---|
| `token` | Nonzero random or monotonic value identifying this handoff |
| `fd` | The actual listening descriptor number in the host process |
| `port` | Must match the expected service port |
| `mode` | `normal` for a candidate, `rollback` for a recovery handoff |

Write it to a path both generations can reach, using a temp file, `fsync`, close,
then atomic `rename`. A half-written handoff file is worse than no handoff file.

The replacement should also write a **claim** before unlinking the handoff:

```text
token=1701069902677 pid=46 build=my-payload-1.2.3 mode=normal
```

The claim is evidence that the replacement reached `main()` and adopted the
listener. The host can use it to distinguish "never started" from "started but
hung".

## Old payload: hand off and exit the thread

On a validated reload request:

1. Generate a nonzero token and reply with it, so the host can correlate the
   sequence.
2. Stop accepting new connections. Keep the listening fd open.
3. Remove any stale claim or opposite handoff file.
4. Atomically write the handoff file naming the real listening fd, port, and
   mode.
5. Write a state file such as `state=exiting`. This is the host's signal that
   the descriptor is durable and the old thread is about to go away.
6. Close only the accepted client and log descriptors. **Do not close the
   listening socket.**
7. Call `SYS_thr_exit` (FreeBSD 9 syscall 431) to end only this payload thread.
8. If `thr_exit` returns, do not call `exit()` and do not start accepting again.
   Write a failure state, log it, and park. `exit()` would kill the host process
   and can wedge the loader.

If any marker or state write fails before step 7, unlink the marker, clear the
reload flag, and keep serving on the existing listener. A failed reload should
leave you with a working old payload, not a dead port.

## Replacement: adopt the listener before anything else

The replacement must look for the handoff **before** it raises credentials or
creates a socket:

1. Try the normal handoff path, then a recovery path.
2. Parse `token`, `fd`, `port`, and optional `mode`. Reject implausible values:
   descriptor out of range, wrong port, unknown mode.
3. Verify the descriptor really is the expected listening socket. In a flat
   FreeBSD payload, `getsockname` may not have a libc wrapper; call the raw
   syscall (syscall 32 on FreeBSD 9) and check `AF_INET`, `0.0.0.0`, and the
   expected port.
4. Write the claim file **before** unlinking the handoff. If the claim cannot be
   written, leave the handoff for the host and fall back to a normal startup
   attempt.
5. Unlink both handoff paths and mark the adopted role.
6. Skip `raise_credentials()`, `socket()`, `bind()`, and `listen()`.
7. Enter the accept loop on the inherited descriptor.

A minimal shape:

```c
int fd = inherited_listener();
if (fd >= 0) {
    write_claim(token, getpid(), BUILD, mode);
    unlink(handoff_path);
    serve(fd);              /* already listening */
} else {
    raise_credentials();
    fd = socket(AF_INET, SOCK_STREAM, 0);
    bind(fd, ...);
    listen(fd, ...);
    serve(fd);
}
```

If the first `accept()` on an inherited descriptor fails with `EPERM` or
`EACCES`, try raising credentials once and retry. On a normal handoff this
should not be needed; it is a recovery path.

## Host: only inject after exit evidence

A safe host sequence looks like this:

```text
read and verify the candidate ELF
  |
send the reload request to the old payload
  |
wait for token-tagged state "exiting"
  |                         \
  |                          +-- declined/failed/missing -> stop; do not touch 9090
  v
send the actual candidate ELF to 9090
  |
wait for the service port to answer PING with the expected build
  |
only then replace the on-disk copy, if you keep one
```

Do not treat a successful TCP connect as proof that the replacement is healthy.
Wait for the service to answer with the build you sent. Keep the old on-disk
copy until that happens.

If the candidate never claims the listener and its marker is still present, the
host can re-inject a known-good ELF. If no marker exists, stop and recover
manually. If the candidate **claims but does not answer**, do not inject a
second ELF: it may own the listening socket but be hung, and a second injection
would replace the only process that can still serve. Report manual recovery
instead.

The old and new payloads should agree on the token. A payload started manually
outside this handoff has no token and should not treat an ordinary request as a
continuation of the handoff. That prevents a manually started copy from being
mistaken for the replacement the host is waiting for.

## Invariants worth preserving

- A successful handoff never closes the listening socket.
- A replacement that adopts a listener never calls `bind()`.
- The handoff carries the real descriptor number; no fixed fd and no `dup2`.
- The old thread never calls `exit()` in the host process.
- The handoff and claim files are written atomically.
- The old thread writes `exiting` only after the handoff file is durable.
- Do not change the final on-disk payload until the replacement answers.
- A claimed but silent candidate is never overwritten by a second injection.

## Testing it

Record the host PID and the listening descriptor before and after the reload:

```text
before: pid=46 fd=24 build=old
after:  pid=46 fd=24 build=new
```

Then verify:

1. `PING` on the service port answers with the new build.
2. The old thread is gone (no duplicate accept loop).
3. The console did not reboot.
4. A second reload works, including returning to the previous build.
5. A deliberately broken candidate leaves a recovery path.

The first generation that supports reload cannot hot-reload itself into
existence. Install or start that generation once through the normal payload menu
or a reboot; after that, the handoff path is available.

## Caveats

- This keeps the host process and its raised credentials alive. A reboot is
  still the only full credential reset.
- The service still has no authentication. Keep it on a trusted LAN.
- The handoff is not a sandbox. Both generations run with the same privileges in
  the same process.
- A candidate that hangs after adopting the listener requires manual recovery.
  That is intentional; automatic recovery in that state is more dangerous than
  stopping.
- Only the descriptor handoff is proven here. Any host-side checks or rollback
  logic you add on top need their own testing.
- This is not a general process-replacement mechanism. It depends on GoldHEN's
  loader injecting into the same host process and on the listening fd surviving
  the old thread's exit.

The useful part is small: keep the listener open, pass its number to the next
generation, and make the old thread exit without taking the process with it.
