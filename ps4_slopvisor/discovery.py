"""Find the PS4 on the local IPv4 /24 without requiring a fixed address.

The console is identified by its service port plus at least one GoldHEN port.
PING is tried first so a healthy service never sees a bare connection, but a
bound-but-unresponsive 0.2 service is still considered a candidate so it can be
repaired.
"""

from __future__ import annotations

import ipaddress
import socket
import threading
import time
from concurrent.futures import ThreadPoolExecutor, as_completed
from dataclasses import dataclass

DEFAULT_SERVICE_PORT = 9103
DEFAULT_FTP_PORT = 2121
DEFAULT_KLOG_PORT = 3232
DEFAULT_PORTS = (DEFAULT_SERVICE_PORT, DEFAULT_FTP_PORT, DEFAULT_KLOG_PORT)

_CACHE_LOCK = threading.Lock()
_CACHE_AT = 0.0
_CACHE_LOCAL: str | None = None
_CACHE_RESULT: "FoundConsole | None" = None
_CACHE_SECONDS = 15.0


@dataclass(frozen=True)
class FoundConsole:
    host: str
    ping: bool
    ftp: bool
    klog: bool

    @property
    def fingerprint(self) -> int:
        return int(self.ping) * 4 + int(self.ftp) + int(self.klog)


def local_ipv4() -> str | None:
    """Return the local address used for the default route, without sending data."""
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    try:
        sock.connect(("8.8.8.8", 80))
        address = str(sock.getsockname()[0])
    except OSError:
        return None
    finally:
        sock.close()
    parsed = ipaddress.ip_address(address)
    if parsed.is_loopback or parsed.is_link_local or parsed.is_unspecified:
        return None
    return address


def candidate_hosts(subnet: str | None = None, local: str | None = None) -> list[str]:
    """Return every other usable address in the local /24."""
    if subnet is None:
        local = local or local_ipv4()
        if local is None:
            return []
        network = ipaddress.ip_network(f"{local}/24", strict=False)
    else:
        network = ipaddress.ip_network(
            subnet if "/" in subnet else f"{subnet}/24", strict=False)
    return [str(address) for address in network.hosts()
            if local is None or str(address) != local]


def _tcp_open(host: str, port: int, timeout: float) -> bool:
    try:
        with socket.create_connection((host, port), timeout):
            return True
    except OSError:
        return False


def _ping(host: str, port: int, timeout: float) -> bool:
    try:
        with socket.create_connection((host, port), timeout) as sock:
            sock.settimeout(timeout)
            sock.sendall(b"PING\n")
            reply = sock.recv(512)
    except OSError:
        return False
    return reply.startswith(b"OK") and b"slopvisor-" in reply


def probe_host(host: str, ports: tuple[int, ...] = DEFAULT_PORTS,
               timeout: float = 0.35) -> FoundConsole | None:
    """Return a console fingerprint, or None when the host does not match."""
    service, ftp_port, klog_port = (tuple(ports) + (0, 0, 0))[:3]
    # PING first: a bare connect makes a healthy payload log ERR BAD_REQUEST.
    ping = _ping(host, service, timeout)
    if not ping and not _tcp_open(host, service, timeout):
        return None
    ftp = bool(ftp_port) and _tcp_open(host, ftp_port, timeout)
    klog = bool(klog_port) and _tcp_open(host, klog_port, timeout)
    if not (ftp or klog):
        return None
    return FoundConsole(host=host, ping=ping, ftp=ftp, klog=klog)


def discover_console(timeout: float = 0.35, use_cache: bool = True,
                     subnet: str | None = None) -> FoundConsole | None:
    """Scan the local /24 and return the best PS4 candidate."""
    global _CACHE_AT, _CACHE_LOCAL, _CACHE_RESULT

    local = local_ipv4()
    now = time.monotonic()
    with _CACHE_LOCK:
        if (use_cache and _CACHE_LOCAL == local and _CACHE_RESULT is not None
                and now - _CACHE_AT < _CACHE_SECONDS):
            return _CACHE_RESULT

    hosts = candidate_hosts(subnet=subnet, local=local)
    if not hosts:
        return None

    found: list[FoundConsole] = []
    with ThreadPoolExecutor(max_workers=min(64, len(hosts))) as pool:
        futures = {pool.submit(probe_host, host, DEFAULT_PORTS, timeout): host
                   for host in hosts}
        for future in as_completed(futures):
            try:
                result = future.result()
            except Exception:
                result = None
            if result is not None:
                found.append(result)

    if not found:
        result = None
    else:
        result = sorted(found, key=lambda item: (-item.fingerprint, item.host))[0]

    with _CACHE_LOCK:
        _CACHE_AT = time.monotonic()
        _CACHE_LOCAL = local
        _CACHE_RESULT = result
    return result


__all__ = ["DEFAULT_PORTS", "FoundConsole", "candidate_hosts",
           "discover_console", "local_ipv4", "probe_host"]
