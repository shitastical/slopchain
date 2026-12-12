/*
 * Slopvisor console service.
 *
 * Runs as an elfldr payload on the PS4 and owns one TCP port (9103). One connection carries
 * exactly one command. Every reply is plain text: "OK ...", "ERR NAME 0x...", or one of the
 * WAIT outcomes. See ../docs/PROTOCOL.md for the protocol and the reason for each command.
 *
 * The system libraries are loaded with dlopen/dlsym instead of link-time imports: a missing
 * libSceAppInstUtil (or a firmware without one LncUtil symbol) must leave PING/LOGS/PUT usable
 * instead of stopping the payload before main().
 */
#define _GNU_SOURCE

#include <arpa/inet.h>
#include <ctype.h>
#include <dirent.h>
#include <dlfcn.h>
#include <errno.h>
#include <fcntl.h>
#include <netinet/in.h>
#include <pthread.h>
#include <signal.h>
#include <stdarg.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/time.h>
#include <sys/types.h>
#include <unistd.h>

#include <ps4/klog.h>
#include <ps4/kernel.h>

/* No link-time imports of sceNetInit/sceNetPoolCreate.
 *
 * Neither name is declared by any SDK header, and the SDK's libSceNet stub maps both to
 * the same address (0x4720), so the imports this used to emit were guesses at NIDs that
 * nothing had verified against the console. elfldr kills a payload on the first import it
 * cannot resolve, which means dying before main() and leaving no boot marker at all --
 * exactly the symptom we were chasing. Let socket() report its own errno instead. */

#include "sha256.h"
#if SLOPVISOR_CLOUD
#include "grant.h"
#endif

/* Host-absolute paths, not /data/...
 *
 * elfldr spawns the payload inside NPXS21016 (SceSpZeroConf), a VSH system app. klog shows
 * the child exec `EXEC /system/vsh/app/NPXS21016/eboot.bin`, and in that sandbox /data does
 * not resolve to /user/data, so every write to /data/... failed silently and looked like a
 * loader failure. /user/data is the real mount and is visible to the FTP server too. */
#ifndef SLOPVISOR_DATA
#define SLOPVISOR_DATA "/user/data/slopvisor"
#endif
#ifndef SLOPVISOR_PORT
#define SLOPVISOR_PORT 9103
#endif
#ifndef SLOPVISOR_CRASH_LOG
#define SLOPVISOR_CRASH_LOG "/user/data/ps4-kit/crash.log"
#endif
#ifndef SLOPVISOR_BOOT_TRACE
#define SLOPVISOR_BOOT_TRACE "/user/data/ps4-kit/boot-trace.log"
#endif
#ifndef SLOPVISOR_NX_LOG
#define SLOPVISOR_NX_LOG "/user/data/nx.log"
#endif

#define DATA_DIR SLOPVISOR_DATA
#define SHOT_ROOT "/user/av_contents/photo"
#define SHOT_MAX_BYTES (8 * 1024 * 1024)
#define SHOT_MAX_DEPTH 8
#define LOG_PATH DATA_DIR "/service.log"
#define HEARTBEAT_PATH DATA_DIR "/heartbeat"
#define RELOAD_STATE_PATH DATA_DIR "/reload-state"
#define HANDOFF_PATH DATA_DIR "/handoff"
#define RECOVERY_PATH DATA_DIR "/handoff.recovery"
#define CLAIM_PATH DATA_DIR "/claim"
#define LAST_GOOD_PATH DATA_DIR "/last-good"
#define ACTION_SEQ_PATH DATA_DIR "/action-seq"
#ifndef SLOPVISOR_BUILD_STR
#define SLOPVISOR_BUILD_STR "slopvisor-b00000"
#endif
#ifndef SLOPVISOR_PROFILE_NAME
#define SLOPVISOR_PROFILE_NAME "full"
#endif
#ifndef SLOPVISOR_GRANT_PUBKEY
#define SLOPVISOR_GRANT_PUBKEY ""
#endif
#define BUILD SLOPVISOR_BUILD_STR

/* Two release shapes from one tree. The private build (0) keeps every command
 * and is the default, so the owner's workflow is byte-for-byte the same as
 * before this switch existed. The shared build (1) must never be able to
 * install, uninstall, use BGFT, kill by app id, or hot-reload itself; the
 * dispatch guards are compile-time, so the handlers are unreferenced and drop
 * out of the ELF rather than sitting behind a check that can be patched. */
#ifndef SLOPVISOR_CLOUD
#define SLOPVISOR_CLOUD 0
#endif
#ifndef SLOPVISOR_SEALED
#define SLOPVISOR_SEALED 0
#endif
#if SLOPVISOR_SEALED && !SLOPVISOR_CLOUD
#error "SLOPVISOR_SEALED requires SLOPVISOR_CLOUD"
#endif
#if SLOPVISOR_SEALED
#include "action.h"
#endif

/* The listening socket is carried across a hot reload on the descriptor the old
 * thread already owns. A descriptor belongs to the process, not to the payload
 * thread, so it stays valid after SYS_thr_exit. The replacement adopts it
 * instead of calling bind(), which is the call that fails EPERM in GoldHEN's
 * host process. */
#define SLOPVISOR_SYS_GETSOCKNAME 32

/* SYS_thr_exit is 431 in the SDK's FreeBSD 9 syscall table. The bundled
 * mini-lnc.o has no thr_exit wrapper, so call the syscall directly. A NULL
 * state pointer is valid; the call exits only the current payload thread. */
#define SLOPVISOR_SYS_THR_EXIT 431
extern int syscall(int, ...);
#ifndef RTLD_GLOBAL
#define RTLD_GLOBAL 0x100
#endif
#define LOG_LINES 256
#define LOG_CHARS 448
#define IO_CHUNK 65536
#define TITLE_LEN 9

static uint64_t g_start_ms;
static volatile int g_quit;
static volatile int g_reload;
static int g_reload_mode; /* 0 = normal reload, 1 = rollback handoff */
static unsigned long long g_reload_token;
static unsigned long long g_handoff_token;
static int g_session_role; /* 0 = primary, 1 = candidate, 2 = recovery */
static int g_committed;
static int g_promoted;
static char g_commit_sha[65];
static int g_listener_fd = -1;
static int g_listener_port;
static volatile int g_main_started;
static int g_log_fd = -1;
static char g_log[LOG_LINES][LOG_CHARS];
static int g_log_head, g_log_count;
static pthread_mutex_t g_log_mu = PTHREAD_MUTEX_INITIALIZER;

static pthread_mutex_t g_state_mu = PTHREAD_MUTEX_INITIALIZER;
static char g_title[16];
static int g_app_id;
static int g_launcht_state;
static uint64_t g_launch_ms;
static long long g_crash_size;

static uint64_t now_ms(void) {
    struct timeval tv;
    if (gettimeofday(&tv, NULL) != 0) return 0;
    return (uint64_t)tv.tv_sec * 1000u + (uint64_t)tv.tv_usec / 1000u;
}

#if !SLOPVISOR_CLOUD
/* Written before anything that can hang or crash, so the host can tell a loader
 * failure from a startup failure. GoldHEN's LaunchPad runs the ELF inside
 * ScePartyDaemon, where /data is the writable mount and /user/data may not be;
 * elfldr runs it inside NPXS21016, where /user/data is the real mount. Write
 * both so either host leaves evidence. The shared build does not write this
 * file: it would expose the process id and startup stage to anyone with FTP
 * access, which is exactly the developer-facing surface the shared build keeps
 * minimal. */
static void boot_marker(const char *stage) {
    char buf[128];
    int n = snprintf(buf, sizeof(buf), "%s pid=%d errno=%d\n", stage, (int)getpid(), errno);
    const char *paths[] = {"/data/slopvisor-boot.txt", "/user/data/slopvisor-boot.txt"};
    for (size_t i = 0; i < sizeof(paths) / sizeof(paths[0]); i++) {
        int fd = open(paths[i], O_WRONLY | O_CREAT | O_TRUNC, 0666);
        if (fd >= 0) {
            (void)write(fd, buf, (size_t)n);
            close(fd);
        }
    }
}
#else
#define boot_marker(stage) ((void)0)
#endif

static int write_atomic(const char *path, const char *data, size_t len);

/* Every reload step is observable by the host without guessing from TCP
 * closure. The token makes stale evidence harmless; fd/port make the handoff
 * self-describing; mode tells a replacement whether this is a normal update or
 * an operator-requested rollback. */
static int write_reload_state(const char *state, unsigned long long token, int err,
                              int fd, int port, const char *mode,
                              const char *commit_sha) {
    char buf[384];
    int n = snprintf(buf, sizeof(buf),
                     "token=%llu state=%s errno=%d pid=%d fd=%d port=%d "
                     "mode=%s build=%s commit=%s\n",
                     token, state, err, (int)getpid(), fd, port, mode, BUILD,
                     commit_sha != NULL ? commit_sha : "-");
    if (n <= 0 || (size_t)n >= sizeof(buf)) return -1;
    return write_atomic(RELOAD_STATE_PATH, buf, (size_t)n);
}

/* GoldHEN's PayLoader runs an ELF inside an existing system process
 * (ScePartyDaemon), not a process of its own. That daemon starts with a
 * restricted authid, so socket()/bind() and the system-service imports fail
 * until its credentials are raised. Control4Free uses the same VDA authid and
 * full capability mask from the same host, and restores them on QUIT. RELOAD
 * keeps them raised so the replacement ELF can bind the listener. */
#define SLOPVISOR_AUTHID_VDA 0x3800000000010003ULL

/* The flat payload links no kernel SDK object. The known-good 9090 build
 * answered PING/LOGS without raising credentials, so keep that behaviour as
 * the default. A dynamic/PRX build may set this to 1 and link kernel.c. */
#ifndef SLOPVISOR_RAISE_CREDENTIALS
#define SLOPVISOR_RAISE_CREDENTIALS 0
#endif

#if SLOPVISOR_RAISE_CREDENTIALS
extern int __kernel_init(void);
static pid_t g_host_pid;
static uint64_t g_saved_authid;
static uint8_t g_saved_caps[16];
static int g_creds_saved;

static int restore_credentials(void) {
    if (!g_creds_saved) return 0;
    int failed = 0;
    if (kernel_set_ucred_authid(g_host_pid, g_saved_authid) != 0) {
        boot_marker("creds-restore-authid-failed");
        failed = 1;
    }
    if (kernel_set_ucred_caps(g_host_pid, g_saved_caps) != 0) {
        boot_marker("creds-restore-caps-failed");
        failed = 1;
    }
    if (failed) return -1;
    g_creds_saved = 0;
    boot_marker("creds-restored");
    return 0;
}

static int raise_credentials(void) {
    if (g_creds_saved) return 0;
    if (__kernel_init() != 0) {
        boot_marker("kernel-init-failed");
        return -1;
    }
    g_host_pid = getpid();
    g_saved_authid = kernel_get_ucred_authid(g_host_pid);
    if (g_saved_authid == 0 ||
        kernel_get_ucred_caps(g_host_pid, g_saved_caps) != 0) {
        boot_marker("creds-save-failed");
        return -1;
    }
    g_creds_saved = 1;

    uint8_t caps[16];
    memset(caps, 0xff, sizeof(caps));
    int authid_rc = kernel_set_ucred_authid(g_host_pid, SLOPVISOR_AUTHID_VDA);
    int caps_rc = kernel_set_ucred_caps(g_host_pid, caps);
    if (authid_rc != 0 || caps_rc != 0) {
        boot_marker(authid_rc != 0 ? "creds-set-authid-failed" : "creds-set-caps-failed");
        (void)restore_credentials();
        return -1;
    }
    boot_marker("creds-raised");
    return 0;
}

/* Re-apply the raised credentials to this process. raise_credentials() is a
 * one-shot: after it has saved the original credentials it returns early, so it
 * cannot repair a credential change that happened later. The console restores
 * SceShellCore's authid when it resumes from rest mode; the listener survives
 * that, but accept() then fails EPERM on the still-open socket. Re-applying the
 * VDA authid and the full capability mask is what makes the existing listener
 * usable again. */
static int reapply_credentials(void) {
    if (!g_creds_saved) return raise_credentials();
    uint8_t caps[16];
    memset(caps, 0xff, sizeof(caps));
    if (kernel_set_ucred_authid(g_host_pid, SLOPVISOR_AUTHID_VDA) != 0) {
        boot_marker("creds-reapply-authid-failed");
        return -1;
    }
    if (kernel_set_ucred_caps(g_host_pid, caps) != 0) {
        boot_marker("creds-reapply-caps-failed");
        return -1;
    }
    boot_marker("creds-reapplied");
    return 0;
}
#else
static int restore_credentials(void) { return 0; }
static int raise_credentials(void) { return 0; }
static int reapply_credentials(void) { return 0; }
#endif

#if !SLOPVISOR_CLOUD
static void slog(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
static void slog(const char *fmt, ...) {
    char text[LOG_CHARS];
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(text, sizeof(text), fmt, ap);
    va_end(ap);

    char line[LOG_CHARS];
    snprintf(line, sizeof(line), "[%8llu] %s", (unsigned long long)(now_ms() - g_start_ms), text);

    pthread_mutex_lock(&g_log_mu);
    snprintf(g_log[g_log_head], LOG_CHARS, "%s", line);
    g_log_head = (g_log_head + 1) % LOG_LINES;
    if (g_log_count < LOG_LINES) g_log_count++;
    if (g_log_fd >= 0) {
        size_t n = strlen(line);
        (void)write(g_log_fd, line, n);
        (void)write(g_log_fd, "\n", 1);
    }
    pthread_mutex_unlock(&g_log_mu);
}
#else
/* The shared build has no log reader and does not write a local service log.
 * Keeping the logging strings out of the ELF also keeps pid, port and build
 * details off the console filesystem. */
#define slog(...) ((void)0)
#endif

long slopvisor_last_syscall_raw(void);
int slopvisor_last_syscall_cf(void);

static int mkdir_one(const char *path) {
    errno = 0;
    int rc = mkdir(path, 0777);
    const long raw = slopvisor_last_syscall_raw();
    const int saved_errno = errno;
    if (rc == 0) return 0;

    struct stat st;
    const int is_dir = stat(path, &st) == 0 && (st.st_mode & 0170000) == 0040000;
    slog("mkdir %s rc=%d raw=%ld errno=%d is_dir=%d", path, rc, raw, saved_errno, is_dir);
    if (is_dir) return 0;  /* EEXIST (or a stale errno) still means the directory is usable. */
    errno = saved_errno;
    return -1;
}

static int mkdir_p(const char *path) {
    char tmp[512];
    const size_t len = strlen(path);
    if (len == 0 || len >= sizeof(tmp)) return -1;
    memcpy(tmp, path, len + 1);
    for (char *p = tmp + 1; *p; p++) {
        if (*p != '/') continue;
        *p = 0;
        if (mkdir_one(tmp) != 0) return -1;
        *p = '/';
    }
    if (mkdir_one(tmp) != 0) return -1;
    return 0;
}

static int mkdir_parent(const char *path) {
    char dir[512];
    const size_t len = strlen(path);
    if (len >= sizeof(dir)) return -1;
    memcpy(dir, path, len + 1);
    char *slash = strrchr(dir, '/');
    if (slash == NULL || slash == dir) return 0;
    *slash = 0;
    return mkdir_p(dir);
}

/* Publish one small file with write-to-temp + rename. The previous generation
 * and the replacement must never observe a half-written handoff or state file,
 * even if the host process loses power in the middle of the write. */
static int write_atomic(const char *path, const char *data, size_t len) {
    char tmp[640];
    int n = snprintf(tmp, sizeof(tmp), "%s.tmp.%d", path, (int)getpid());
    if (n <= 0 || (size_t)n >= sizeof(tmp)) return -1;
    (void)mkdir_parent(path);
    int fd = open(tmp, O_WRONLY | O_CREAT | O_EXCL | O_NOFOLLOW, 0600);
    if (fd < 0 && errno == EEXIST) {
        (void)unlink(tmp);
        fd = open(tmp, O_WRONLY | O_CREAT | O_EXCL | O_NOFOLLOW, 0600);
    }
    if (fd < 0) return -1;
    size_t off = 0;
    while (off < len) {
        ssize_t wrote = write(fd, data + off, len - off);
        if (wrote < 0) {
            if (errno == EINTR) continue;
            int saved = errno;
            close(fd);
            unlink(tmp);
            errno = saved;
            return -1;
        }
        if (wrote == 0) {
            close(fd);
            unlink(tmp);
            errno = EIO;
            return -1;
        }
        off += (size_t)wrote;
    }
    /* fsync is best-effort: some console filesystems reject it even though the
     * rename and the data are still durable enough for a reload. */
    (void)fsync(fd);
    if (close(fd) != 0) {
        int saved = errno;
        unlink(tmp);
        errno = saved;
        return -1;
    }
    if (rename(tmp, path) != 0) {
        int saved = errno;
        unlink(tmp);
        errno = saved;
        return -1;
    }
    return 0;
}

static long long file_size(const char *path) {
    struct stat st;
    if (stat(path, &st) != 0) return -1;
    return (long long)st.st_size;
}

static uint64_t file_stamp(const char *path) {
    struct stat st;
    if (stat(path, &st) != 0) return 0;
    return ((uint64_t)st.st_mtime << 32) ^ (uint64_t)st.st_size;
}

static int safe_path(const char *path) {
    if (path[0] != '/') return 0;
    if (strlen(path) > 511) return 0;
    if (strncmp(path, "/data/", 6) != 0 && strncmp(path, "/user/data/", 11) != 0 &&
        strncmp(path, "/tmp/", 5) != 0)
        return 0;
    if (strstr(path, "..") != NULL) return 0;
    for (const char *p = path; *p; p++) {
        unsigned char c = (unsigned char)*p;
        if (c < 0x20 || c == 0x7f) return 0;
    }
    return 1;
}

static int title_ok(const char *title) {
    if (title == NULL || strlen(title) != TITLE_LEN) return 0;
    for (int i = 0; i < TITLE_LEN; i++) {
        if (!isupper((unsigned char)title[i]) && !isdigit((unsigned char)title[i])) return 0;
    }
    return 1;
}

static void install_path(const char *path, char *out, size_t cap) {
    if (strncmp(path, "/data/", 6) == 0)
        snprintf(out, cap, "/user%s", path);
    else
        snprintf(out, cap, "%s", path);
}

/* ---- transport ------------------------------------------------------------------------- */

typedef struct {
    int fd;
    size_t pos, len;
    unsigned char buf[16384];
} reader_t;

static int reader_fill(reader_t *r) {
    for (;;) {
        ssize_t n = recv(r->fd, r->buf, sizeof(r->buf), 0);
        if (n > 0) {
            r->pos = 0;
            r->len = (size_t)n;
            return (int)n;
        }
        if (n == 0) return 0;
        if (errno == EINTR) continue;
        return -1;
    }
}

static int read_line(reader_t *r, char *out, size_t cap) {
    size_t i = 0;
    int overflow = 0;
    for (;;) {
        if (r->pos == r->len) {
            int n = reader_fill(r);
            if (n <= 0) return -1;
        }
        unsigned char c = r->buf[r->pos++];
        if (c == '\n') {
            if (i > 0 && out[i - 1] == '\r') i--;
            out[i] = 0;
            return overflow ? -2 : 0;
        }
        if (i + 1 < cap)
            out[i++] = (char)c;
        else
            overflow = 1;
    }
}

static int read_exact(reader_t *r, void *dst, size_t n) {
    unsigned char *p = (unsigned char *)dst;
    while (n > 0) {
        if (r->pos == r->len) {
            int got = reader_fill(r);
            if (got <= 0) return -1;
        }
        size_t take = r->len - r->pos;
        if (take > n) take = n;
        memcpy(p, r->buf + r->pos, take);
        r->pos += take;
        p += take;
        n -= take;
    }
    return 0;
}

static int send_all(int fd, const void *data, size_t n) {
    const unsigned char *p = (const unsigned char *)data;
    while (n > 0) {
        ssize_t w = send(fd, p, n, 0);
        if (w < 0) {
            if (errno == EINTR) continue;
            return -1;
        }
        if (w == 0) return -1;
        p += (size_t)w;
        n -= (size_t)w;
    }
    return 0;
}

static void reply(int fd, const char *fmt, ...) __attribute__((format(printf, 2, 3)));
static void reply(int fd, const char *fmt, ...) {
    char buf[2048];
    va_list ap;
    va_start(ap, fmt);
    int n = vsnprintf(buf, sizeof(buf), fmt, ap);
    va_end(ap);
    if (n < 0) return;
    if ((size_t)n >= sizeof(buf)) n = (int)sizeof(buf) - 1;
    (void)send_all(fd, buf, (size_t)n);
    (void)send_all(fd, "\n", 1);
    slog("-> %s", buf);
}

static void err_reply(int fd, const char *name, int code) {
    reply(fd, "ERR %s 0x%08x", name, (unsigned)code);
}

static void set_socket_timeout(int fd, int seconds) {
    struct timeval tv;
    tv.tv_sec = seconds;
    tv.tv_usec = 0;
    (void)setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof(tv));
    (void)setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &tv, sizeof(tv));
}

/* ---- system APIs ----------------------------------------------------------------------- */

/* Export offsets in the console's libSceSystemService.sprx
 * (331,624 bytes, SHA-256 49f675b6ba31fcc75187d5fd63fcb03b643f79b86ea46c5ae425e2e121ec5688).
 * The module exports the LNC entry points from its libSceLncUtil group, but not
 * by their sceLncUtil* names, so the offsets recover them after the name lookup
 * fails. */
#define SS_LAUNCH_APP_OFFSET 0x4600u
#define LNC_INIT_OFFSET 0x5890u
#define LNC_LAUNCH_OFFSET 0x58b0u
#define LNC_KILL_OFFSET 0x58d0u

typedef struct {
    void *h;
    int (*lnc_initialize)(void);
    int (*get_app_id)(const char *);
    int (*is_launched)(const char *, bool *);
    int (*lnc_kill_app)(int);
    int (*lnc_launch_app)(const char *, const char **, void *);
    int (*big_app_id)(void);
    int (*system_kill_app)(uint32_t, int, int, int);
    int (*system_launch_app)(const char *, const char **, void *);
} sys_api;

typedef struct {
    void *h;
    int (*initialize)(void *);
    int (*initial_user)(int32_t *);
    int (*foreground_user)(int32_t *);
} user_api;

typedef struct {
    void *h;
    int (*initialize)(void);
    int (*get_title)(const char *, char *, int32_t *);
    int (*prepare)(const char *);
    int (*install)(const char *, void *);
    int (*uninstall)(const char *);
    int (*get_slot)(const char *, unsigned int *);
} appinst_api;

/* BGFT installs a package from a path already on the console. The direct
 * sceAppInstUtilAppInstallPkg call moves app.pkg but leaves app.xml/app.json
 * behind on this firmware, so launch fails with 0x8002000c. Storage
 * registration makes BGFT own the preallocate, copy, promote and metadata
 * steps. Layouts match flatz's ps4_stub_lib_maker_v2 and SSPI. */
typedef struct {
    int user_id;
    int entitlement_type;
    const char *id;
    const char *content_url;
    const char *content_ex_url;
    const char *content_name;
    const char *icon_path;
    const char *sku_id;
    unsigned int option;
    const char *playgo_scenario_id;
    const char *release_date;
    const char *package_type;
    const char *package_sub_type;
    unsigned long package_size;
} bgft_download_param;

typedef struct {
    bgft_download_param param;
    unsigned int slot;
} bgft_download_param_ex;

typedef struct {
    void *heap;
    size_t heap_size;
} bgft_init_params;

typedef struct {
    unsigned int bits;
    int error_result;
    unsigned long length;
    unsigned long transferred;
    unsigned long length_total;
    unsigned long transferred_total;
    unsigned int num_index;
    unsigned int num_total;
    unsigned int rest_sec;
    unsigned int rest_sec_total;
    int preparing_percent;
    int local_copy_percent;
} bgft_progress;

_Static_assert(sizeof(bgft_download_param) == 104, "BGFT download parameter ABI");
_Static_assert(sizeof(bgft_download_param_ex) == 112, "BGFT download parameter ex ABI");
_Static_assert(sizeof(bgft_progress) == 64, "BGFT progress ABI");

typedef struct {
    void *h;
    int (*initialize)(bgft_init_params *);
    int (*register_storage)(bgft_download_param_ex *, int *);
    int (*register_task)(bgft_download_param *, int *);
    int (*register_debug)(bgft_download_param *, int *);
    int (*start)(int);
    int (*progress)(int, bgft_progress *);
} bgft_api;

/* sceKernelLoadStartModule maps a PRX and runs its module_start. dlopen in
 * this payload is the raw sys_dynlib_load_prx call, which only maps the
 * image; libSceBgft then faults inside libc because its start never ran. */
typedef int (*load_start_module_fn)(const char *, size_t, const void *, unsigned int,
                                   void *, int *);
static load_start_module_fn g_load_start_module;

typedef int (*sysmodule_load_fn)(unsigned int);
static sysmodule_load_fn g_sysmodule_load;

/* ORBIS_SYSMODULE_INTERNAL_BGFT. The sysmodule manager loads *and starts*
 * libSceBgft; sceKernelLoadStartModule returns EINVAL for it in this host. */
#define SCE_SYSMODULE_INTERNAL_BGFT 0x8000002au
#define SCE_SYSMODULE_ERROR_ALREADY_LOADED 0x805a1002u
#define SCE_KERNEL_ERROR_EEXIST_ 0x80020011u

extern char g_stack_top[];

static sys_api g_sys;
static user_api g_user;
static appinst_api g_app;
static bgft_api g_bgft;
static pthread_mutex_t g_api_mu = PTHREAD_MUTEX_INITIALIZER;
static int g_sys_loaded;
static int g_user_loaded;
static int g_app_loaded;
static int g_bgft_loaded;
static int g_bgft_started;
static int g_bgft_ready;
static int g_bgft_init_rc;
/* libSceLibcInternal's mspace allocator keeps its own metadata inside the
 * arena and expects page-aligned storage; b00042 handed it a 16-byte-aligned
 * buffer. 0x4000 is the PS4 page size. */
static unsigned char g_bgft_heap[1024 * 1024] __attribute__((aligned(0x4000)));
static int g_bgft_heap_probe_rc;
static void *g_bgft_arena_base;
static size_t g_bgft_arena_size;
static int g_bgft_arena_mapped;
static int g_lnc_init_done;
static int g_lnc_init_rc;

static void *open_sprx_mode(const char *name, int flags) {
    const char *dirs[] = {"/system/common/lib/", "/system/priv/lib/", ""};
    char path[256];
    for (size_t i = 0; i < sizeof(dirs) / sizeof(dirs[0]); i++) {
        snprintf(path, sizeof(path), "%s%s", dirs[i], name);
        void *h = dlopen(path, flags);
        if (h != NULL) {
            slog("api: loaded %s", path);
            return h;
        }
    }
    slog("api: cannot load %s: %s", name, dlerror() ? dlerror() : "unknown");
    return NULL;
}

static void *open_sprx(const char *name) {
    return open_sprx_mode(name, RTLD_LAZY);
}

/* libScePad imports libSceMbus symbols, so Mbus must be global first. */
static void *open_sprx_global(const char *name) {
    return open_sprx_mode(name, RTLD_NOW | RTLD_GLOBAL);
}

static void load_fn(void *h, const char *name, void *target, size_t target_size) {
    void *p = dlsym(h, name);
    if (p == NULL) {
        const char *why = dlerror();
        slog("api: missing %s (%s)", name, why != NULL ? why : "no dlerror");
        memset(target, 0, target_size);
        return;
    }
    memcpy(target, &p, target_size);
}

static void *load_nid(void *h, const char *nid, const char *name) {
    (void)dlerror();
    void *p = dlsym(h, nid);
    if (p == NULL) {
        const char *why = dlerror();
        slog("api: NID %s (%s) missing (%s)", nid, name,
             why != NULL ? why : "no dlerror");
    } else {
        slog("api: NID %s (%s) = %p", nid, name, p);
    }
    return p;
}

static void set_fn_addr(void *target, size_t target_size, uintptr_t addr) {
    memset(target, 0, target_size);
    memcpy(target, &addr, target_size);
}

static void load_sys(void) {
    void *sys = open_sprx("libSceSystemService.sprx");
    g_sys.h = sys;
    if (sys == NULL) return;
    load_fn(sys, "sceSystemServiceGetAppIdOfBigApp", &g_sys.big_app_id,
            sizeof(g_sys.big_app_id));
    load_fn(sys, "sceSystemServiceKillApp", &g_sys.system_kill_app,
            sizeof(g_sys.system_kill_app));
    load_fn(sys, "sceSystemServiceLaunchApp", &g_sys.system_launch_app,
            sizeof(g_sys.system_launch_app));

    /* The name lookup for the LNC entry points fails with EPERM because the
     * module exports them only under their NID group. Try the NIDs first; if
     * the kernel does not support NID dlsym here, use the export table offsets
     * recovered from the same module. */
    void *nid_init = load_nid(sys, "f-Q8Nd33FBc", "sceLncUtilInitialize");
    void *nid_launch = load_nid(sys, "+nRJUD-7qCk", "sceLncUtilLaunchApp");
    void *nid_kill = load_nid(sys, "SZ2uH5Abws8", "sceLncUtilKillApp");

    if (g_sys.system_launch_app == NULL) {
        void *p = load_nid(sys, "l4FB3wNa-Ac", "sceSystemServiceLaunchApp");
        if (p != NULL) memcpy(&g_sys.system_launch_app, &p, sizeof(p));
    }

    uintptr_t base = 0;
    if (g_sys.system_launch_app != NULL) {
        base = (uintptr_t)g_sys.system_launch_app - SS_LAUNCH_APP_OFFSET;
        slog("api: SystemService launch=0x%lx base=0x%lx",
             (unsigned long)(uintptr_t)g_sys.system_launch_app, (unsigned long)base);
    }

    if (nid_init != NULL && nid_launch != NULL) {
        memcpy(&g_sys.lnc_initialize, &nid_init, sizeof(nid_init));
        memcpy(&g_sys.lnc_launch_app, &nid_launch, sizeof(nid_launch));
        if (nid_kill != NULL) memcpy(&g_sys.lnc_kill_app, &nid_kill, sizeof(nid_kill));
        slog("lnc: resolved by NID init=%p launch=%p kill=%p", nid_init, nid_launch,
             nid_kill);
        return;
    }

    if (base != 0 && (base & 0xfffu) == 0) {
        set_fn_addr(&g_sys.lnc_initialize, sizeof(g_sys.lnc_initialize),
                    base + LNC_INIT_OFFSET);
        set_fn_addr(&g_sys.lnc_launch_app, sizeof(g_sys.lnc_launch_app),
                    base + LNC_LAUNCH_OFFSET);
        set_fn_addr(&g_sys.lnc_kill_app, sizeof(g_sys.lnc_kill_app),
                    base + LNC_KILL_OFFSET);
        slog("lnc: export-table init=0x%lx launch=0x%lx kill=0x%lx",
             (unsigned long)(base + LNC_INIT_OFFSET),
             (unsigned long)(base + LNC_LAUNCH_OFFSET),
             (unsigned long)(base + LNC_KILL_OFFSET));
    } else {
        slog("lnc: no NID pair and no valid export-table base=0x%lx",
             (unsigned long)base);
    }
}

static void load_user(void) {
    g_user.h = open_sprx("libSceUserService.sprx");
    if (g_user.h == NULL) return;
    load_fn(g_user.h, "sceUserServiceInitialize", &g_user.initialize, sizeof(g_user.initialize));
    load_fn(g_user.h, "sceUserServiceGetInitialUser", &g_user.initial_user,
            sizeof(g_user.initial_user));
    load_fn(g_user.h, "sceUserServiceGetForegroundUser", &g_user.foreground_user,
            sizeof(g_user.foreground_user));
}

static void load_appinst(void) {
    g_app.h = open_sprx("libSceAppInstUtil.sprx");
    if (g_app.h == NULL) return;
    load_fn(g_app.h, "sceAppInstUtilInitialize", &g_app.initialize, sizeof(g_app.initialize));
    load_fn(g_app.h, "sceAppInstUtilGetTitleIdFromPkg", &g_app.get_title, sizeof(g_app.get_title));
    load_fn(g_app.h, "sceAppInstUtilAppPrepareOverwritePkg", &g_app.prepare,
            sizeof(g_app.prepare));
    load_fn(g_app.h, "sceAppInstUtilAppInstallPkg", &g_app.install, sizeof(g_app.install));
    load_fn(g_app.h, "sceAppInstUtilAppUnInstall", &g_app.uninstall, sizeof(g_app.uninstall));
    load_fn(g_app.h, "sceAppInstUtilGetPrimaryAppSlot", &g_app.get_slot,
            sizeof(g_app.get_slot));
}

static void load_kernel_helpers(void) {
    void *k = open_sprx("libkernel.sprx");
    if (k != NULL) {
        load_fn(k, "sceKernelLoadStartModule", &g_load_start_module,
                sizeof(g_load_start_module));
    }
    /* libkernel is already resident, so some firmware refuses to map it a
     * second time. Its export is still reachable by module id; try the small
     * id range instead of giving up and mapping BGFT without a start. */
    if (g_load_start_module == NULL) {
        for (int id = 1; id < 128; id++) {
            void *p = dlsym((void *)(intptr_t)id, "sceKernelLoadStartModule");
            if (p != NULL) {
                memcpy(&g_load_start_module, &p, sizeof(p));
                slog("kernel: load-start-module id=%d ptr=%p", id, p);
                break;
            }
        }
    }
    if (g_load_start_module == NULL) slog("kernel: load-start-module unavailable");
}

static void load_sysmodule_helper(void) {
    void *m = open_sprx("libSceSysmodule.sprx");
    if (m == NULL) return;
    void *p = load_nid(m, "39iV5E1HoCk", "sceSysmoduleLoadModuleInternal");
    if (p == NULL) p = dlsym(m, "sceSysmoduleLoadModuleInternal");
    if (p == NULL) {
        slog("api: sysmodule internal load unavailable");
        return;
    }
    memcpy(&g_sysmodule_load, &p, sizeof(p));
    slog("api: sysmodule load internal=%p", p);
}

/* Raw dlopen in this payload is sys_dynlib_load_prx with flags 0: it maps a
 * PRX but never relocates it, so a second copy of a system library is poison
 * (that is how b00042 faulted inside libc after the sysmodule manager had
 * already started the real one). Bind to the copy the loader started by
 * walking the kernel's dynlib list instead. */
static int loaded_module_list(int *ids, size_t cap, size_t *count) {
    *count = 0;
    int rc = syscall(0x250, ids, cap, count);
    if (rc != 0) {
        slog("dynlib: get_list rc=0x%08x errno=%d", (unsigned)rc, errno);
        return -1;
    }
    if (*count > cap) *count = cap;
    return 0;
}

static int bgft_locate_module(void) {
    static const char *const names[] = {
        "sceBgftServiceIntInit",
        "sceBgftServiceDownloadStartTask",
        "sceBgftServiceIntDownloadRegisterTaskByStorageEx",
        "sceBgftInitialize",
    };
    int ids[256];
    size_t n = 0;
    if (loaded_module_list(ids, 256, &n) != 0) return -1;
    slog("dynlib: %lu modules loaded", (unsigned long)n);
    for (size_t i = 0; i < n; i++) {
        for (size_t k = 0; k < sizeof(names) / sizeof(names[0]); k++) {
            void *p = dlsym((void *)(intptr_t)ids[i], names[k]);
            if (p == NULL) continue;
            slog("dynlib: bgft id=%d %s=%p", ids[i], names[k], p);
            return ids[i];
        }
    }
    slog("dynlib: no loaded module exports bgft symbols");
    return -1;
}

/* Anonymous mapping for arena experiments. syscall() returns int and would
 * truncate a 64-bit address, so read the raw kernel return instead. */
static void *map_anon(size_t len) {
    (void)syscall(477, 0, len, 3 /* RW */, 0x1002 /* PRIVATE|ANON */, -1, 0);
    long raw = slopvisor_last_syscall_raw();
    /* Success is a page-aligned user address; a small positive value is an
     * error code such as 0x16 (ENOSYS) and must never reach libc. */
    if (raw <= 0 || (raw & 0xfff) != 0) return NULL;
    if ((unsigned long)raw > 0x00007ffffffffffful) return NULL;
    return (void *)raw;
}

typedef void *(*mspace_create_fn)(const char *, void *, size_t, int);
typedef int (*mspace_destroy_fn)(void *);

/* IntInit builds a libc mspace over the heap passed to it, and libc rejected
 * the single 1 MiB static arena in b00043. Ask libc what it accepts: try the
 * static buffer, a smaller arena, a non-zero flag word, and an anonymous
 * mapping outside the payload image. The winning base and size are what BGFT
 * gets; every probe arena is destroyed so no name is left registered. */
static int probe_bgft_heap(void) {
    if (g_bgft_arena_base != NULL) return 1;

    int ids[256];
    size_t n = 0;
    void *create = NULL;
    void *destroy = NULL;
    int create_id = -1;
    if (loaded_module_list(ids, 256, &n) == 0) {
        for (size_t i = 0; i < n; i++) {
            void *p = dlsym((void *)(intptr_t)ids[i], "-hn1tcVHq5Q");
            if (p == NULL) p = dlsym((void *)(intptr_t)ids[i], "sceLibcMspaceCreate");
            if (p != NULL && create == NULL) {
                create = p;
                create_id = ids[i];
            }
            if (destroy == NULL) {
                destroy = dlsym((void *)(intptr_t)ids[i], "W6SiVSiCDtI");
                if (destroy == NULL)
                    destroy = dlsym((void *)(intptr_t)ids[i], "sceLibcMspaceDestroy");
            }
        }
    }
    if (create == NULL) {
        slog("bgft: libc mspace create not visible; probe skipped");
        return -1;
    }
    slog("bgft: mspace create id=%d ptr=%p destroy=%p", create_id, create, destroy);
    mspace_create_fn create_fn;
    memcpy(&create_fn, &create, sizeof(create_fn));
    mspace_destroy_fn destroy_fn = NULL;
    if (destroy != NULL) memcpy(&destroy_fn, &destroy, sizeof(destroy_fn));

    size_t const heap_size = sizeof(g_bgft_heap);
    void *mapped = map_anon(heap_size);
    slog("bgft: probe map anon=%p size=%lu", mapped, (unsigned long)heap_size);

    struct probe { const char *name; void *base; size_t size; int flags; int mapped; } tries[4];
    int count = 0;
    tries[count++] = (struct probe){"SlopvisorA", g_bgft_heap, heap_size, 0, 0};
    tries[count++] = (struct probe){"SlopvisorB", g_bgft_heap, 256 * 1024, 0, 0};
    tries[count++] = (struct probe){"SlopvisorC", g_bgft_heap, heap_size, 1, 0};
    if (mapped != NULL)
        tries[count++] = (struct probe){"SlopvisorD", mapped, heap_size, 0, 1};
    /* A fresh process can take any address; after an in-place reload the
     * returned mapping may not sit on the arena alignment mspace wants. Hand
     * it an aligned interior of a larger mapping as a final candidate. */
    void *mapped2 = map_anon(heap_size + 0x20000);
    if (mapped2 != NULL) {
        uintptr_t aligned = ((uintptr_t)mapped2 + 0x1ffffULL) & ~(uintptr_t)0x1ffffULL;
        tries[count++] = (struct probe){"SlopvisorE", (void *)aligned, heap_size, 1, 0};
    }

    void *winner = NULL;
    size_t winner_size = 0;
    int winner_mapped = 0;
    for (int i = 0; i < count; i++) {
        void *m = create_fn(tries[i].name, tries[i].base, tries[i].size, tries[i].flags);
        slog("bgft: mspace try %d %s base=%p size=%lu flags=%d -> %p", i, tries[i].name,
             tries[i].base, (unsigned long)tries[i].size, tries[i].flags, m);
        if (m == NULL) continue;
        if (winner == NULL && destroy_fn != NULL) {
            int rc = destroy_fn(m);
            slog("bgft: mspace try %d destroy rc=0x%08x", i, (unsigned)rc);
        } else if (winner == NULL) {
            slog("bgft: mspace try %d kept (no destroy export)", i);
        }
        if (winner == NULL) {
            winner = tries[i].base;
            winner_size = tries[i].size;
            winner_mapped = tries[i].mapped;
        }
    }
    if (winner == NULL) {
        slog("bgft: no arena accepted (tries=%d)", count);
        return 0;
    }
    g_bgft_arena_base = winner;
    g_bgft_arena_size = winner_size;
    g_bgft_arena_mapped = winner_mapped;
    slog("bgft: arena accepted base=%p size=%lu mapped=%d", winner,
         (unsigned long)winner_size, winner_mapped);
    return 1;
}

static void load_bgft(void) {
    /* The sysmodule manager loads *and starts* libSceBgft. In this host
     * sceKernelLoadStartModule returns EINVAL, and a bare dlopen only maps the
     * PRX: calling into a mapped-but-unstarted module faults inside libc
     * (the 0.4.0 and b00041 crashes). Only the sysmodule path runs the start. */
    load_sysmodule_helper();

    int started = 0;
    if (g_sysmodule_load != NULL) {
        int rc = g_sysmodule_load(SCE_SYSMODULE_INTERNAL_BGFT);
        slog("bgft: sysmodule load 0x%x rc=0x%08x", SCE_SYSMODULE_INTERNAL_BGFT,
             (unsigned)rc);
        if (rc == 0 || (unsigned)rc == SCE_SYSMODULE_ERROR_ALREADY_LOADED ||
            (unsigned)rc == SCE_KERNEL_ERROR_EEXIST_)
            started = 1;
    }

    if (!started) {
        load_kernel_helpers();
        if (g_load_start_module != NULL) {
            const char *paths[] = {
                "/system/common/lib/libSceBgft.sprx",
                "/system/priv/lib/libSceBgft.sprx",
                "libSceBgft.sprx",
            };
            for (size_t i = 0; i < sizeof(paths) / sizeof(paths[0]); i++) {
                int res = 0;
                int h = g_load_start_module(paths[i], 0, NULL, 0, NULL, &res);
                slog("bgft: LoadStartModule %s rc=0x%08x start=0x%08x", paths[i],
                     (unsigned)h, (unsigned)res);
                if (h >= 0) {
                    g_bgft.h = (void *)(intptr_t)h;
                    started = 1;
                    break;
                }
                if ((unsigned)h == SCE_SYSMODULE_ERROR_ALREADY_LOADED ||
                    (unsigned)h == SCE_KERNEL_ERROR_EEXIST_) {
                    started = 1;
                    break;
                }
            }
        }
    }

    if (!started) {
        /* A mapped image with no module_start is not callable: its globals
         * still hold loader fill and the first internal call jumps to trash. */
        slog("bgft: mapped only, start failed; refusing to use it");
        return;
    }
    g_bgft_started = 1;

    if (g_bgft.h == NULL) {
        int id = bgft_locate_module();
        if (id < 0) {
            slog("bgft: started but no loaded module exposes its symbols");
            return;
        }
        g_bgft.h = (void *)(intptr_t)id;
        slog("bgft: bound to loaded module id=%d", id);
    }

    /* IntInit is what the internal installer uses and is the entry point that
     * takes the heap; the public name is what normal apps link against. The
     * bare sceBgftServiceInit is a different service entry point and cannot
     * prepare a storage task. */
    void *init = dlsym(g_bgft.h, "sceBgftServiceIntInit");
    const char *init_name = "sceBgftServiceIntInit";
    if (init == NULL) {
        init = dlsym(g_bgft.h, "sceBgftInitialize");
        init_name = "sceBgftInitialize";
    }
    if (init == NULL) {
        init = load_nid(g_bgft.h, "BZ0olR8Da0g", "sceBgftInitialize");
        init_name = "sceBgftInitialize(NID)";
    }
    if (init == NULL) {
        init = dlsym(g_bgft.h, "sceBgftServiceInit");
        init_name = "sceBgftServiceInit";
    }
    if (init != NULL) {
        memcpy(&g_bgft.initialize, &init, sizeof(init));
        slog("bgft: init symbol %s=%p", init_name, init);
    } else {
        slog("bgft: no init symbol");
    }

    load_fn(g_bgft.h, "sceBgftServiceIntDownloadRegisterTaskByStorageEx",
            &g_bgft.register_storage, sizeof(g_bgft.register_storage));
    if (g_bgft.register_storage == NULL)
        load_fn(g_bgft.h, "nd+0DEOC68A", &g_bgft.register_storage,
                sizeof(g_bgft.register_storage));
    load_fn(g_bgft.h, "sceBgftServiceIntDownloadRegisterTask", &g_bgft.register_task,
            sizeof(g_bgft.register_task));
    if (g_bgft.register_task == NULL)
        load_fn(g_bgft.h, "sceBgftServiceDownloadRegisterTask", &g_bgft.register_task,
                sizeof(g_bgft.register_task));
    load_fn(g_bgft.h, "sceBgftServiceIntDebugDownloadRegisterPkg", &g_bgft.register_debug,
            sizeof(g_bgft.register_debug));
    if (g_bgft.register_debug == NULL)
        load_fn(g_bgft.h, "sceBgftServiceDownloadRegisterTaskDebug", &g_bgft.register_debug,
                sizeof(g_bgft.register_debug));
    load_fn(g_bgft.h, "sceBgftServiceDownloadStartTask", &g_bgft.start, sizeof(g_bgft.start));
    if (g_bgft.start == NULL)
        load_fn(g_bgft.h, "sceBgftServiceIntDownloadStartTask", &g_bgft.start,
                sizeof(g_bgft.start));
    if (g_bgft.start == NULL)
        load_fn(g_bgft.h, "HRDHLMA9Y7s", &g_bgft.start, sizeof(g_bgft.start));
    load_fn(g_bgft.h, "sceBgftServiceDownloadGetProgress", &g_bgft.progress,
            sizeof(g_bgft.progress));
    if (g_bgft.progress == NULL)
        load_fn(g_bgft.h, "5txx+w0HYOs", &g_bgft.progress, sizeof(g_bgft.progress));
}

static int ensure_bgft(void) {
    pthread_mutex_lock(&g_api_mu);
    if (!g_bgft_loaded) {
        load_bgft();
        g_bgft_loaded = 1;
    }
    if (!g_bgft_ready && g_bgft_started && g_bgft.initialize != NULL) {
        int probe = probe_bgft_heap();
        g_bgft_heap_probe_rc = probe;
        if (probe == 0) {
            g_bgft_init_rc = 0x80990011;
            slog("bgft: heap probe rejected the arena; refusing init");
        } else {
            bgft_init_params params;
            memset(&params, 0, sizeof(params));
            params.heap = g_bgft_arena_base != NULL ? g_bgft_arena_base : g_bgft_heap;
            params.heap_size = g_bgft_arena_size != 0 ? g_bgft_arena_size
                                                      : sizeof(g_bgft_heap);
            unsigned long sp;
            __asm__ volatile("movq %%rsp, %0" : "=r"(sp));
            slog("bgft: init enter rsp=0x%lx top=0x%lx heap=%p size=%lu", sp,
                 (unsigned long)g_stack_top, params.heap,
                 (unsigned long)params.heap_size);
            slog("bgft: calling init %p", (void *)g_bgft.initialize);
            int rc = g_bgft.initialize(&params);
            g_bgft_init_rc = rc;
            slog("bgft init rc=0x%08x", (unsigned)rc);
            /* 0x80990001 means another caller already initialized the service. */
            if (rc == 0 || (unsigned)rc == 0x80990001u) g_bgft_ready = 1;
        }
    } else if (!g_bgft_ready) {
        slog("bgft: not ready (started=%d init=%p)", g_bgft_started,
             (void *)g_bgft.initialize);
    }
    int ready = g_bgft_ready;
    pthread_mutex_unlock(&g_api_mu);
    return ready;
}

static void ensure_sys(void) {
    pthread_mutex_lock(&g_api_mu);
    if (!g_sys_loaded) {
        load_sys();
        g_sys_loaded = 1;
    }
    pthread_mutex_unlock(&g_api_mu);
}

static void ensure_user(void) {
    pthread_mutex_lock(&g_api_mu);
    if (!g_user_loaded) {
        load_user();
        g_user_loaded = 1;
    }
    pthread_mutex_unlock(&g_api_mu);
}

static void ensure_appinst(void) {
    pthread_mutex_lock(&g_api_mu);
    if (!g_app_loaded) {
        load_appinst();
        g_app_loaded = 1;
    }
    pthread_mutex_unlock(&g_api_mu);
}

static int app_id_of(const char *title) {
    if (g_sys.get_app_id != NULL) {
        int id = g_sys.get_app_id(title);
        if (id > 0) return id;
    }
    if (g_sys.big_app_id != NULL) return g_sys.big_app_id();
    return 0;
}

static int app_is_launched(const char *title, bool *launched) {
    if (g_sys.is_launched == NULL) return -1;
    *launched = false;
    return g_sys.is_launched(title, launched);
}

/* ---- crash detection ------------------------------------------------------------------- */

static int crash_signal(long long baseline) {
    const long long size = file_size(SLOPVISOR_CRASH_LOG);
    if (size < 0 || size == baseline) return -1;

    int fd = open(SLOPVISOR_CRASH_LOG, O_RDONLY);
    if (fd < 0) return 0;
    char buf[8192];
    long long start = size > (long long)sizeof(buf) ? size - (long long)sizeof(buf) : 0;
    if (baseline >= 0 && baseline < start) start = baseline;
    if (start < 0) start = 0;
    if (lseek(fd, (off_t)start, SEEK_SET) < 0) {
        close(fd);
        return 0;
    }
    ssize_t n = read(fd, buf, sizeof(buf) - 1);
    close(fd);
    if (n <= 0) return 0;
    buf[n] = 0;

    int last = 0;
    for (char *p = buf; (p = strstr(p, "signal ")) != NULL; p += 7) {
        int v = atoi(p + 7);
        if (v > 0) last = v;
    }
    return last;
}

static uint64_t progress_stamp(void) {
    return file_stamp(SLOPVISOR_BOOT_TRACE) ^ (file_stamp(SLOPVISOR_NX_LOG) << 1);
}

/* ---- commands -------------------------------------------------------------------------- */

typedef struct {
    uint32_t sz;
    uint32_t user_id;
    uint32_t app_opt;
    uint64_t crash_report;
    uint32_t check_flag;
} lnc_param;

static void cmd_ping(int fd) {
#if SLOPVISOR_CLOUD
    /* The shared build is not a diagnostic endpoint for its own build tag,
     * uptime or pid. The cloud session already knows that it is reachable. */
    reply(fd, "OK");
#else
    reply(fd, "OK %s %llu %d", BUILD, (unsigned long long)(now_ms() - g_start_ms), (int)getpid());
#endif
}

static void cmd_put(int fd, reader_t *r, const char *path, unsigned long long size) {
    if (!safe_path(path)) {
        reply(fd, "ERR BAD_PATH");
        return;
    }
    if (mkdir_parent(path) != 0) {
        err_reply(fd, "MKDIR_FAILED", errno);
        return;
    }

    char tmp[540];
    snprintf(tmp, sizeof(tmp), "%s.part", path);
    int out = open(tmp, O_WRONLY | O_CREAT | O_TRUNC, 0666);
    if (out < 0) {
        err_reply(fd, "OPEN_FAILED", errno);
        return;
    }

    sha256_ctx sha;
    sha256_init(&sha);
    unsigned char buf[IO_CHUNK];
    unsigned long long left = size;
    int failed = 0;
    while (left > 0) {
        size_t want = left > sizeof(buf) ? sizeof(buf) : (size_t)left;
        if (read_exact(r, buf, want) != 0) {
            failed = 1;
            err_reply(fd, "SHORT_UPLOAD", 1);
            break;
        }
        size_t off = 0;
        while (off < want) {
            ssize_t w = write(out, buf + off, want - off);
            if (w < 0) {
                if (errno == EINTR) continue;
                failed = 1;
                err_reply(fd, "WRITE_FAILED", errno);
                break;
            }
            off += (size_t)w;
        }
        if (failed) break;
        sha256_update(&sha, buf, want);
        left -= want;
    }
    (void)fsync(out);
    close(out);
    if (failed) {
        unlink(tmp);
        return;
    }

    if (rename(tmp, path) != 0) {
        unlink(path);
        if (rename(tmp, path) != 0) {
            err_reply(fd, "RENAME_FAILED", errno);
            unlink(tmp);
            return;
        }
    }

    uint8_t digest[32];
    char hex[65];
    sha256_final(&sha, digest);
    sha256_hex(digest, hex);
    slog("put %s (%llu bytes) sha256 %s", path, size, hex);
    reply(fd, "OK %s", hex);
}

static void cmd_logs(int fd, int count) {
    if (count <= 0 || count > LOG_LINES) count = 100;
    pthread_mutex_lock(&g_log_mu);
    int n = g_log_count < count ? g_log_count : count;
    int start = (g_log_head - n + LOG_LINES) % LOG_LINES;
    reply(fd, "OK %d", n);
    for (int i = 0; i < n; i++) {
        int idx = (start + i) % LOG_LINES;
        (void)send_all(fd, g_log[idx], strlen(g_log[idx]));
        (void)send_all(fd, "\n", 1);
    }
    (void)send_all(fd, ".\n", 2);
    pthread_mutex_unlock(&g_log_mu);
}

static int parse_appid_arg(const char *s, int *out) {
    if (s == NULL || out == NULL || *s == 0) return -1;
    int base = 10;
    if (s[0] == '0' && (s[1] == 'x' || s[1] == 'X')) {
        base = 16;
        s += 2;
    }
    if (*s == 0) return -1;
    unsigned long value = 0;
    for (; *s; s++) {
        int digit;
        if (*s >= '0' && *s <= '9') digit = *s - '0';
        else if (base == 16 && *s >= 'a' && *s <= 'f') digit = *s - 'a' + 10;
        else if (base == 16 && *s >= 'A' && *s <= 'F') digit = *s - 'A' + 10;
        else return -1;
        if (value > (0x7ffffffful - (unsigned)digit) / (unsigned)base) return -1;
        value = value * (unsigned)base + (unsigned)digit;
    }
    if (value == 0 || value > 0x7ffffffful) return -1;
    *out = (int)value;
    return 0;
}

static void clear_state(void) {
    pthread_mutex_lock(&g_state_mu);
    g_title[0] = 0;
    g_app_id = 0;
    g_launcht_state = 0;
    g_launch_ms = 0;
    g_crash_size = -1;
    pthread_mutex_unlock(&g_state_mu);
}

static void remember_launch(const char *title, int appid, int launcht) {
    pthread_mutex_lock(&g_state_mu);
    snprintf(g_title, sizeof(g_title), "%s", title);
    g_app_id = appid;
    g_launcht_state = launcht;
    g_launch_ms = now_ms();
    g_crash_size = file_size(SLOPVISOR_CRASH_LOG);
    pthread_mutex_unlock(&g_state_mu);
}

/* Launch as the user at the controller, not the login-screen user.
 *
 * The old order asked GetInitialUser first and only fell back to
 * GetForegroundUser when it returned 0. On this console the initial user
 * lookup can succeed with an ID nobody is signed in as, which is a
 * plausible cause of LAUNCH_FAILED 0x80940001. Try the foreground user
 * first and log every raw return, so the next failure names its step. */
static int32_t resolve_user(void) {
    int32_t user = 0;
    if (g_user.initialize != NULL) {
        int rc = g_user.initialize(NULL);
        slog("user: initialize rc=0x%08x", (unsigned)rc);
    }
    if (g_user.foreground_user != NULL) {
        int rc = g_user.foreground_user(&user);
        slog("user: foreground rc=0x%08x id=0x%08x", (unsigned)rc, (unsigned)user);
        if (rc != 0) user = 0;
    }
    if (user == 0 && g_user.initial_user != NULL) {
        int rc = g_user.initial_user(&user);
        slog("user: initial rc=0x%08x id=0x%08x", (unsigned)rc, (unsigned)user);
        if (rc != 0) user = 0;
    }
    return user;
}

static void cmd_launch(int fd, const char *title) {
    if (!title_ok(title)) {
        reply(fd, "ERR BAD_TITLE");
        return;
    }
    ensure_sys();
    ensure_user();
    if (g_sys.lnc_launch_app == NULL && g_sys.system_launch_app == NULL) {
        reply(fd, "ERR LAUNCH_UNAVAILABLE");
        return;
    }

    int32_t user = resolve_user();

    if (g_sys.lnc_initialize != NULL) {
        if (!g_lnc_init_done) {
            g_lnc_init_done = 1;
            g_lnc_init_rc = g_sys.lnc_initialize();
            slog("lnc: initialize raw rc=0x%08x", (unsigned)g_lnc_init_rc);
        } else {
            slog("lnc: initialize already called rc=0x%08x", (unsigned)g_lnc_init_rc);
        }
    } else {
        slog("lnc: initialize unavailable");
    }

    lnc_param param;
    memset(&param, 0, sizeof(param));
    param.sz = (uint32_t)sizeof(param);
    param.user_id = (uint32_t)user;
    /* SkipLaunchCheck: the shell sets this for its own launches; without it
     * SystemService rejects an installed-from-PKG title with 0x80940005. */
    param.check_flag = 1;
    slog("launch %s param sz=%u user=0x%08x check=%u", title, (unsigned)param.sz,
         (unsigned)param.user_id, (unsigned)param.check_flag);

    int appid = 0;
    int lnc_rc = 0;
    int sys_rc = 0;
    int tried_lnc = 0;
    int tried_sys = 0;
    if (g_sys.lnc_launch_app != NULL) {
        tried_lnc = 1;
        lnc_rc = g_sys.lnc_launch_app(title, NULL, &param);
        slog("launch %s attempt 1 via LNC rc=0x%08x", title, (unsigned)lnc_rc);
        if (lnc_rc > 0) appid = lnc_rc;
    }
    if (appid <= 0 && g_sys.system_launch_app != NULL) {
        tried_sys = 1;
        sys_rc = g_sys.system_launch_app(title, NULL, &param);
        slog("launch %s attempt 2 via SystemService rc=0x%08x", title, (unsigned)sys_rc);
        if (sys_rc >= 0) {
            for (int i = 0; i < 10 && appid <= 0; i++) {
                appid = app_id_of(title);
                if (appid <= 0) usleep(100000);
            }
        }
    }
    /* LncUtil returns the app id; SystemService returns 0 on success. */
    if (appid <= 0 && !(tried_sys && sys_rc >= 0)) {
        int fail_rc = tried_sys ? sys_rc : (tried_lnc ? lnc_rc : -1);
        slog("launch %s failed lnc=0x%08x system=0x%08x", title, (unsigned)lnc_rc,
             (unsigned)sys_rc);
        err_reply(fd, "LAUNCH_FAILED", fail_rc);
        return;
    }
    remember_launch(title, appid, 0);

    slog("launch %s appid=%d user=0x%x", title, appid, (unsigned)user);
    reply(fd, "OK %d", appid);
}

/* LNC is called on the command thread only. The payload links a single-threaded
 * libc (mini.c). Resolving libkernel_web's real scePthreadCreate and calling it
 * from this process crashed the GoldHEN host at rip=0 in 0.3.0; do not put a
 * thread here again. The legacy `thread` token is accepted but ignored. */
static void cmd_launcht(int fd, const char *title, unsigned check_flag) {
    if (!title_ok(title) || check_flag > 1u) {
        reply(fd, "ERR BAD_REQUEST");
        return;
    }
    ensure_sys();
    ensure_user();
    if (g_sys.lnc_launch_app == NULL) {
        reply(fd, "ERR LAUNCHT_UNAVAILABLE");
        return;
    }

    int32_t user = resolve_user();

    if (g_sys.lnc_initialize != NULL) {
        if (!g_lnc_init_done) {
            g_lnc_init_done = 1;
            g_lnc_init_rc = g_sys.lnc_initialize();
            slog("lnc: initialize raw rc=0x%08x", (unsigned)g_lnc_init_rc);
        } else {
            slog("lnc: initialize already called rc=0x%08x", (unsigned)g_lnc_init_rc);
        }
    } else {
        slog("lnc: initialize unavailable");
    }

    lnc_param param;
    memset(&param, 0, sizeof(param));
    param.sz = (uint32_t)sizeof(param);
    param.user_id = (uint32_t)user;
    param.check_flag = check_flag;
    slog("launcht %s param sz=%u user=0x%08x check=%u", title,
         (unsigned)param.sz, (unsigned)param.user_id, (unsigned)param.check_flag);

    int rc = g_sys.lnc_launch_app(title, NULL, &param);
    slog("launcht %s direct LNC raw rc=0x%08x", title, (unsigned)rc);
    if (rc > 0) remember_launch(title, rc, 1);
    reply(fd, "OK LAUNCHT 0x%08x", (unsigned)rc);
}

static void cmd_kill(int fd, const char *title) {
    if (!title_ok(title)) {
        reply(fd, "ERR BAD_TITLE");
        return;
    }
    ensure_sys();
    int appid = app_id_of(title);
    if (appid <= 0) {
        pthread_mutex_lock(&g_state_mu);
        if (strcmp(g_title, title) == 0) appid = g_app_id;
        pthread_mutex_unlock(&g_state_mu);
    }
    if (appid <= 0) {
        clear_state();
        reply(fd, "OK 0");
        return;
    }

    int rc = -1;
    if (g_sys.lnc_kill_app != NULL) {
        rc = g_sys.lnc_kill_app(appid);
        slog("kill %s appid=%d via LNC rc=0x%08x", title, appid, (unsigned)rc);
    }
    if (rc != 0 && g_sys.system_kill_app != NULL) {
        rc = g_sys.system_kill_app((uint32_t)appid, -1, 0, 0);
        slog("kill %s appid=%d via SystemService rc=0x%08x", title, appid, (unsigned)rc);
    }
    if (rc != 0) {
        slog("kill %s appid=%d failed rc=0x%08x", title, appid, (unsigned)rc);
        err_reply(fd, "KILL_FAILED", rc);
        return;
    }
    clear_state();
    slog("kill %s appid=%d", title, appid);
    reply(fd, "OK %d", appid);
}

static void cmd_killid(int fd, int appid) {
    if (appid <= 0) {
        reply(fd, "ERR BAD_APPID");
        return;
    }
    ensure_sys();
    int rc = -1;
    if (g_sys.lnc_kill_app != NULL) {
        rc = g_sys.lnc_kill_app(appid);
        slog("killid appid=%d via LNC rc=0x%08x", appid, (unsigned)rc);
    }
    if (rc != 0 && g_sys.system_kill_app != NULL) {
        rc = g_sys.system_kill_app((uint32_t)appid, -1, 0, 0);
        slog("killid appid=%d via SystemService rc=0x%08x", appid, (unsigned)rc);
    }
    if (rc != 0) {
        slog("killid appid=%d failed rc=0x%08x", appid, (unsigned)rc);
        err_reply(fd, "KILL_FAILED", rc);
        return;
    }
    clear_state();
    slog("killid appid=%d", appid);
    reply(fd, "OK %d", appid);
}

static void cmd_uninstall(int fd, const char *title) {
    if (!title_ok(title)) {
        reply(fd, "ERR BAD_TITLE");
        return;
    }
    ensure_appinst();
    if (g_app.uninstall == NULL) {
        reply(fd, "ERR UNINSTALL_UNAVAILABLE");
        return;
    }
    if (g_app.initialize != NULL) {
        int init_rc = g_app.initialize();
        slog("appinst init (uninstall) rc=0x%08x", (unsigned)init_rc);
    }
    int rc = g_app.uninstall(title);
    if (rc == 0) {
        slog("uninstall %s", title);
        reply(fd, "OK");
    } else {
        slog("uninstall %s rc=0x%08x", title, (unsigned)rc);
        err_reply(fd, "UNINSTALL_FAILED", rc);
    }
}

static int app_metadata_ready(const char *title) {
    char path[128];
    snprintf(path, sizeof(path), "/user/app/%s/app.xml", title);
    return file_size(path) > 0;
}

static int write_blob(const char *path, const void *data, size_t len);
static int sha256_of_file(const char *path, char hex[65]);

/* BGFT installs only write the title's own app.json; appinst writes app.xml.
 * Neither happens for our packages, so lay both down ourselves as soon as
 * app.pkg exists. app.json must describe the installed package because that is
 * what the system reads back when launching. */
static int write_app_metadata(const char *title) {
    char appdir[128];
    snprintf(appdir, sizeof(appdir), "/user/app/%s", title);
    mkdir(appdir, 0777);
    static const char APP_XML[] =
        "<?xml version=\"1.0\" encoding=\"utf-8\"?>\n"
        "<psproject fmt=\"playgo-status\" version=\"1000\"><chunk_status chunk_count=\"1\">"
        "<chunks language_mask=\"4611686018427387904\"><chunk id=\"0\" locus=\"3\" req_locus=\"3\"/>"
        "</chunks><scenarios><scenario>0</scenario></scenarios></chunk_status></psproject>";
    char p[256];
    snprintf(p, sizeof(p), "%s/app.xml", appdir);
    int xrc = write_blob(p, APP_XML, sizeof(APP_XML) - 1);
    snprintf(p, sizeof(p), "%s/app.pkg", appdir);
    long long pkg_size = file_size(p);
    char hex[65] = {0};
    int hrc = sha256_of_file(p, hex);
    char json[512];
    int jn = 0;
    if (hrc == 0 && pkg_size > 0) {
        for (int i = 0; hex[i]; i++)
            if (hex[i] >= 'a' && hex[i] <= 'f') hex[i] -= 32;
        jn = snprintf(json, sizeof(json),
                      "{\"numberOfSplitFiles\":1,\"packageDigest\":\"%s\",\"pieces\":[{\"fileOffset\":0,\"fileSize\":%lld,\"url\":\"%s/app.pkg\"}]}",
                      hex, pkg_size, appdir);
    }
    int jrc = -1;
    if (jn > 0) {
        snprintf(p, sizeof(p), "%s/app.json", appdir);
        jrc = write_blob(p, json, (size_t)jn);
    }
    slog("metadata: %s xml=%d json=%d pkg=%lld", title, xrc, jrc, pkg_size);
    return app_metadata_ready(title);
}

static int bgft_install_from_storage(const char *ipath, const char *title, int is_app,
                                     int *out_rc, char *err, size_t err_cap) {
    ensure_bgft();
    if (!g_bgft_ready || g_bgft.register_storage == NULL || g_bgft.start == NULL) {
        snprintf(err, err_cap, "bgft unavailable");
        *out_rc = -1;
        return -1;
    }

    ensure_user();
    int32_t user_id = resolve_user();

    /* Storage registration copies the package that is already on the console
     * and writes playgo metadata itself, which is what leaves the BGFT task
     * ShellCore later looks for. It takes the .pkg path directly. */
    long long src_size = file_size(ipath);
    if (src_size <= 0) {
        snprintf(err, err_cap, "pkg stat failed");
        *out_rc = -1;
        return -1;
    }

    bgft_download_param_ex params;
    memset(&params, 0, sizeof(params));
    params.param.user_id = user_id;
    params.param.entitlement_type = 5;
    params.param.id = "";
    params.param.content_url = ipath;
    params.param.content_name = title;
    params.param.icon_path = "";
    params.param.playgo_scenario_id = "0";
    params.param.package_type = "PS4GD";
    params.param.package_sub_type = "";
    params.param.package_size = (unsigned long)src_size;
    /* FORCE_UPDATE so an existing copy is replaced instead of rejected. */
    params.param.option = 0x10008;
    params.slot = 0;
    if (g_app.get_slot != NULL) {
        unsigned int slot = 0;
        int src = g_app.get_slot(title, &slot);
        slog("bgft: primary slot %s rc=0x%08x slot=%u", title, (unsigned)src, slot);
        if (src == 0) params.slot = slot;
        /* 0x80a3000e is APP_SLOT_NOT_FOUND before the first install. */
    }

    int task = -1;
    int rc = g_bgft.register_storage(&params, &task);
    slog("bgft: register %s title=%s app=%d size=%lu user=%d slot=%u task=%d rc=0x%08x",
         ipath, title, is_app, params.param.package_size, (int)user_id, params.slot,
         task, (unsigned)rc);
    if (rc != 0) {
        snprintf(err, err_cap, "register 0x%08x", (unsigned)rc);
        *out_rc = rc;
        return -1;
    }

    rc = g_bgft.start(task);
    slog("bgft: start task=%d rc=0x%08x", task, (unsigned)rc);
    if (rc != 0) {
        snprintf(err, err_cap, "start 0x%08x", (unsigned)rc);
        *out_rc = rc;
        return -1;
    }

    if (g_bgft.progress == NULL) {
        snprintf(err, err_cap, "progress unavailable");
        *out_rc = -1;
        return -1;
    }

    int last_pct = -1;
    for (int i = 0; i < 3600; i++) { /* 900 s at 250 ms */
        usleep(250000);
        bgft_progress p;
        memset(&p, 0, sizeof(p));
        int prc = g_bgft.progress(task, &p);
        if (prc != 0) {
            slog("bgft: progress task=%d rc=0x%08x", task, (unsigned)prc);
            snprintf(err, err_cap, "progress 0x%08x", (unsigned)prc);
            *out_rc = prc;
            return -1;
        }
        if (p.error_result != 0) {
            slog("bgft: task=%d error=0x%08x transferred=%lu/%lu copy=%d", task,
                 (unsigned)p.error_result, p.transferred_total, p.length_total,
                 p.local_copy_percent);
            snprintf(err, err_cap, "task 0x%08x", (unsigned)p.error_result);
            *out_rc = p.error_result;
            return -1;
        }
        if (p.local_copy_percent != last_pct && (p.local_copy_percent % 10) == 0) {
            slog("bgft: task=%d copy=%d%% %lu/%lu", task, p.local_copy_percent,
                 p.transferred_total, p.length_total);
            last_pct = p.local_copy_percent;
        }
        /* The progress fields are unreliable on this firmware (they can read
         * 100%% before any copy), so completion is BGFT's own app.xml. */
        if (app_metadata_ready(title)) {
            slog("bgft: %s complete task=%d copy=%d%%", title, task,
                 p.local_copy_percent);
            *out_rc = 0;
            return 0;
        }
    }

    slog("bgft: %s timed out task=%d", title, task);
    snprintf(err, err_cap, "timeout task %d", task);
    *out_rc = -1;
    return -1;
}

/* Non-destructive readiness probe: loads and initializes BGFT without
 * touching any installed title, so a bad init cannot cost us the app. */
static void cmd_bgft(int fd) {
    int ready = ensure_bgft();
    if (ready) {
        reply(fd, "OK bgft ready started=%d init=0x%08x register=%d probe=%d arena=%p/%lu",
              g_bgft_started, (unsigned)g_bgft_init_rc,
              g_bgft.register_storage != NULL, g_bgft_heap_probe_rc,
              g_bgft_arena_base, (unsigned long)g_bgft_arena_size);
    } else {
        reply(fd, "ERR BGFT_UNAVAILABLE started=%d init=0x%08x register=%d probe=%d arena=%p/%lu",
              g_bgft_started, (unsigned)g_bgft_init_rc,
              g_bgft.register_storage != NULL, g_bgft_heap_probe_rc,
              g_bgft_arena_base, (unsigned long)g_bgft_arena_size);
    }
}

static void cmd_install(int fd, const char *path) {
    if (!safe_path(path)) {
        reply(fd, "ERR BAD_PATH");
        return;
    }
    char ipath[512];
    install_path(path, ipath, sizeof(ipath));
    if (file_size(ipath) <= 0) {
        reply(fd, "ERR NO_PACKAGE");
        return;
    }
    ensure_appinst();
    if (g_app.get_title == NULL) {
        reply(fd, "ERR INSTALL_UNAVAILABLE");
        return;
    }

    if (g_app.initialize != NULL) {
        int rc = g_app.initialize();
        slog("appinst init rc=0x%08x", (unsigned)rc);
    }

    char title[16];
    memset(title, 0, sizeof(title));
    int32_t is_app = 0;
    int rc = -1;
    if (g_app.get_title != NULL) rc = g_app.get_title(ipath, title, &is_app);
    if (rc != 0 && strcmp(ipath, path) != 0) {
        rc = g_app.get_title ? g_app.get_title(path, title, &is_app) : -1;
        if (rc == 0) snprintf(ipath, sizeof(ipath), "%s", path);
    }
    if (rc != 0) {
        slog("pkg title %s failed rc=0x%08x", path, (unsigned)rc);
        err_reply(fd, "INSTALL_BAD_PKG", rc);
        return;
    }
    title[15] = 0;
    if (!title_ok(title)) {
        slog("pkg title is not a title id: %s", title);
        reply(fd, "ERR INSTALL_BAD_TITLE");
        return;
    }

    /* Initialize BGFT before touching the installed title. A failed init used
     * to leave ACNH uninstalled with no way back except another payload. */
    if (ensure_bgft() == 0 || g_bgft.register_storage == NULL) {
        reply(fd, "ERR INSTALL_BGFT_UNAVAILABLE");
        return;
    }

    if (g_app.uninstall != NULL) {
        int urc = g_app.uninstall(title);
        slog("install: uninstall %s rc=0x%08x", title, (unsigned)urc);
    }

    char bgft_err[64];
    bgft_err[0] = 0;
    int brc = -1;
    slog("install: %s title %s via bgft storage", ipath, title);
    if (bgft_install_from_storage(ipath, title, is_app, &brc, bgft_err,
                                  sizeof(bgft_err)) == 0) {
        reply(fd, "OK %s", title);
        return;
    }

    /* Direct install is retained only for firmware without the storage
     * registration export. It is known to leave app.pkg without metadata, so
     * never report it as a complete install. */
    if (g_bgft.register_storage == NULL && g_app.install != NULL) {
        if (g_app.prepare != NULL) {
            int prc = g_app.prepare(ipath);
            slog("install: direct prepare %s rc=0x%08x", ipath, (unsigned)prc);
        }
        slog("install: %s title %s via direct fallback", ipath, title);
        rc = g_app.install(ipath, NULL);
        if (rc == 0 && app_metadata_ready(title)) {
            slog("install: %s complete", title);
            reply(fd, "OK %s", title);
        } else {
            slog("install: direct rc=0x%08x metadata=%d", (unsigned)rc,
                 app_metadata_ready(title));
            err_reply(fd, rc == 0 ? "INSTALL_INCOMPLETE" : "INSTALL_FAILED", rc);
        }
        return;
    }

    slog("install: bgft failed (%s)", bgft_err);
    err_reply(fd, "INSTALL_BGFT_FAILED", brc);
}

static int write_blob(const char *path, const void *data, size_t len) {
    int fd = open(path, O_WRONLY | O_CREAT | O_TRUNC, 0666);
    if (fd < 0) return -1;
    const char *p = data;
    size_t off = 0;
    while (off < len) {
        ssize_t n = write(fd, p + off, len - off);
        if (n <= 0) { close(fd); return -1; }
        off += (size_t)n;
    }
    close(fd);
    return 0;
}

static int sha256_of_file(const char *path, char hex[65]) {
    int fd = open(path, O_RDONLY);
    if (fd < 0) return -1;
    sha256_ctx ctx;
    sha256_init(&ctx);
    unsigned char buf[65536];
    ssize_t n;
    while ((n = read(fd, buf, sizeof(buf))) > 0) sha256_update(&ctx, buf, (size_t)n);
    close(fd);
    if (n < 0) return -1;
    unsigned char digest[32];
    sha256_final(&ctx, digest);
    sha256_hex(digest, hex);
    return 0;
}

/* Direct package install. The BGFT storage path is a download task and never
 * runs appinst, so fake packages stop after the header (524288 bytes) and no
 * app.xml appears. sceAppInstUtilAppInstallPkg does install the title, but on
 * this firmware it leaves the playgo metadata behind, so write app.xml and
 * app.json after a successful install before reporting OK. */
static void cmd_installd(int fd, const char *path) {
    if (!safe_path(path)) {
        reply(fd, "ERR BAD_PATH");
        return;
    }
    char ipath[512];
    install_path(path, ipath, sizeof(ipath));
    if (file_size(ipath) <= 0) {
        reply(fd, "ERR NO_PACKAGE");
        return;
    }
    ensure_appinst();
    if (g_app.get_title == NULL || g_app.install == NULL) {
        reply(fd, "ERR INSTALL_UNAVAILABLE");
        return;
    }
    if (g_app.initialize != NULL) {
        int irc = g_app.initialize();
        slog("installd: appinst init rc=0x%08x", (unsigned)irc);
    }
    char title[16];
    memset(title, 0, sizeof(title));
    int32_t is_app = 0;
    int rc = g_app.get_title(ipath, title, &is_app);
    if (rc != 0) {
        char alt[512];
        snprintf(alt, sizeof(alt), "%s", path);
        rc = g_app.get_title(alt, title, &is_app);
        if (rc == 0) snprintf(ipath, sizeof(ipath), "%s", alt);
    }
    if (rc != 0 || !title_ok(title)) {
        slog("installd: bad pkg %s rc=0x%08x title=%s", path, (unsigned)rc, title);
        err_reply(fd, "INSTALL_BAD_PKG", rc);
        return;
    }
    if (g_app.uninstall != NULL) {
        int urc = g_app.uninstall(title);
        slog("installd: uninstall %s rc=0x%08x", title, (unsigned)urc);
    }
    if (g_app.prepare != NULL) {
        int prc = g_app.prepare(ipath);
        slog("installd: prepare %s rc=0x%08x", ipath, (unsigned)prc);
    }
    rc = g_app.install(ipath, NULL);
    slog("installd: install %s title=%s rc=0x%08x", ipath, title, (unsigned)rc);
    if (rc != 0) {
        err_reply(fd, "INSTALLD_FAILED", rc);
        return;
    }
    if (write_app_metadata(title)) {
        reply(fd, "OK %s", title);
    } else {
        err_reply(fd, "INSTALLD_INCOMPLETE", 0);
    }
}

/* Full BGFT download install from an HTTP URL. This is the path Direct Package
 * Installer and GoldHEN's own package installer use: package_type PS4GD, the
 * URL as content_url, and BGFT performs download, promote and metadata write.
 * Unlike sceAppInstUtilAppInstallPkg it leaves a task behind, which is what
 * ShellCore's sceBgftNotifyGameWillStart needs before it will launch the app. */
static void cmd_installu(int fd, const char *line) {
    char url[512] = {0};
    char title[16] = {0};
    char cid[64] = {0};
    long long size = 0;
    if (sscanf(line, "INSTALLU %511s %15s %63s %lld", url, title, cid, &size) != 4 ||
        size <= 0) {
        reply(fd, "ERR BAD_REQUEST");
        return;
    }
    if (strncmp(url, "http://", 7) != 0 && strncmp(url, "https://", 8) != 0) {
        reply(fd, "ERR BAD_URL");
        return;
    }
    if (!title_ok(title)) {
        reply(fd, "ERR BAD_TITLE");
        return;
    }
    if (ensure_bgft() == 0 || g_bgft.register_storage == NULL || g_bgft.start == NULL) {
        reply(fd, "ERR INSTALLU_BGFT_UNAVAILABLE");
        return;
    }
    ensure_user();
    int32_t user_id = resolve_user();

    ensure_appinst();
    if (g_app.uninstall != NULL) {
        int urc = g_app.uninstall(title);
        slog("installu: uninstall %s rc=0x%08x", title, (unsigned)urc);
    }

    bgft_download_param_ex params;
    memset(&params, 0, sizeof(params));
    params.param.user_id = user_id;
    params.param.entitlement_type = 5;
    params.param.id = cid;
    params.param.content_url = url;
    params.param.content_name = title;
    params.param.icon_path = "";
    params.param.playgo_scenario_id = "0";
    params.param.package_type = "PS4GD";
    params.param.package_sub_type = "";
    params.param.package_size = (unsigned long)size;
    params.param.option = 0x10000; /* BGFT_TASK_OPTION_DISABLE_CDN_QUERY_PARAM */
    params.slot = 0;

    /* The HTTP download path uses the regular register call; ByStorageEx is
     * only for local storage URLs and rejects http:// with an argument error. */
    int task = -1;
    int rc = -1;
    if (g_bgft.register_task != NULL) {
        rc = g_bgft.register_task(&params.param, &task);
        slog("installu: register %s title=%s size=%lld user=%d task=%d rc=0x%08x",
             url, title, size, (int)user_id, task, (unsigned)rc);
    }
    if ((rc != 0 || task < 0) && g_bgft.register_debug != NULL) {
        if (rc == 0x80990088) {
            reply(fd, "ERR INSTALLU_ALREADY_INSTALLED");
            return;
        }
        task = -1;
        rc = g_bgft.register_debug(&params.param, &task);
        slog("installu: debug register task=%d rc=0x%08x", task, (unsigned)rc);
    }
    if (rc != 0 || task < 0) {
        err_reply(fd, "INSTALLU_REGISTER_FAILED", rc);
        return;
    }
    rc = g_bgft.start(task);
    slog("installu: start task=%d rc=0x%08x", task, (unsigned)rc);
    if (rc != 0) {
        err_reply(fd, "INSTALLU_START_FAILED", rc);
        return;
    }
    if (g_bgft.progress == NULL) {
        reply(fd, "ERR INSTALLU_PROGRESS_UNAVAILABLE");
        return;
    }

    int last_pct = -1;
    for (int i = 0; i < 2400; i++) { /* 600 s at 250 ms */
        usleep(250000);
        bgft_progress p;
        memset(&p, 0, sizeof(p));
        int prc = g_bgft.progress(task, &p);
        if (prc != 0) {
            slog("installu: progress task=%d rc=0x%08x", task, (unsigned)prc);
            err_reply(fd, "INSTALLU_PROGRESS_FAILED", prc);
            return;
        }
        if (p.error_result != 0) {
            slog("installu: task=%d error=0x%08x %lu/%lu copy=%d", task,
                 (unsigned)p.error_result, p.transferred_total, p.length_total,
                 p.local_copy_percent);
            err_reply(fd, "INSTALLU_TASK_FAILED", p.error_result);
            return;
        }
        if (p.local_copy_percent != last_pct && (p.local_copy_percent % 10) == 0) {
            slog("installu: task=%d copy=%d%% %lu/%lu", task, p.local_copy_percent,
                 p.transferred_total, p.length_total);
            last_pct = p.local_copy_percent;
        }
        /* Progress values from this service are not trustworthy across
         * firmware builds, so completion is decided by BGFT's own metadata. */
        if (app_metadata_ready(title)) {
            slog("installu: %s complete", title);
            reply(fd, "OK %s", title);
            return;
        }
    }
    slog("installu: %s timed out task=%d", title, task);
    err_reply(fd, "INSTALLU_TIMEOUT", 0);
}

static void cmd_status(int fd, const char *title) {
    if (!title_ok(title)) {
        reply(fd, "ERR BAD_TITLE");
        return;
    }
    ensure_sys();
    bool launched = false;
    int appid = 0;
    int rc = app_is_launched(title, &launched);
    if (rc == 0) {
        appid = app_id_of(title);
    } else if (g_sys.big_app_id != NULL) {
        pthread_mutex_lock(&g_state_mu);
        int expected = g_app_id;
        bool launcht_state = g_launcht_state != 0 && expected > 0 &&
                             strcmp(g_title, title) == 0;
        pthread_mutex_unlock(&g_state_mu);
        int big = g_sys.big_app_id();
        launched = big > 0 && expected > 0 && big == expected;
        if (!launched && launcht_state) {
            launched = true;
            appid = expected;
        } else {
            appid = launched ? big : 0;
        }
    } else {
        err_reply(fd, "STATUS_UNAVAILABLE", rc);
        return;
    }
    if (!launched) {
        reply(fd, "OK STOPPED");
        return;
    }
    pthread_mutex_lock(&g_state_mu);
    uint64_t started = g_launch_ms;
    pthread_mutex_unlock(&g_state_mu);
    reply(fd, "OK RUNNING %d %llu", appid,
          (unsigned long long)(started ? now_ms() - started : 0));
}

static void cmd_wait(int fd, const char *title, int timeout_ms) {
    if (!title_ok(title)) {
        reply(fd, "ERR BAD_TITLE");
        return;
    }
    ensure_sys();
    if (g_sys.is_launched == NULL && g_sys.big_app_id == NULL) {
        reply(fd, "ERR WAIT_UNAVAILABLE");
        return;
    }
    if (timeout_ms < 1000) timeout_ms = 1000;
    if (timeout_ms > 600000) timeout_ms = 600000;

    long long baseline;
    pthread_mutex_lock(&g_state_mu);
    baseline = g_crash_size;
    if (strcmp(g_title, title) != 0) baseline = file_size(SLOPVISOR_CRASH_LOG);
    pthread_mutex_unlock(&g_state_mu);
    if (baseline < 0) baseline = file_size(SLOPVISOR_CRASH_LOG);

    const uint64_t started = now_ms();
    uint64_t last_progress = started;
    uint64_t stamp = progress_stamp();
    bool seen = false;

    for (;;) {
        bool launched = false;
        int rc = app_is_launched(title, &launched);
        if (rc != 0) {
            pthread_mutex_lock(&g_state_mu);
            int expected = g_app_id;
            bool launcht_state = g_launcht_state != 0 && expected > 0 &&
                                 strcmp(g_title, title) == 0;
            pthread_mutex_unlock(&g_state_mu);
            if (g_sys.big_app_id != NULL) {
                int big = g_sys.big_app_id();
                launched = big > 0 && expected > 0 && big == expected;
            }
            if (!launched && launcht_state) launched = true;
            if (!launched && g_sys.big_app_id == NULL) {
                err_reply(fd, "WAIT_UNAVAILABLE", rc);
                return;
            }
        }
        if (launched) seen = true;

        int sig = crash_signal(baseline);
        if (sig >= 0) {
            slog("wait %s: crash signal %d", title, sig);
            reply(fd, "CRASHED %d", sig);
            return;
        }
        if (seen && !launched) {
            slog("wait %s: exited", title);
            reply(fd, "EXITED 0");
            return;
        }

        uint64_t now_stamp = progress_stamp();
        if (now_stamp != stamp) {
            stamp = now_stamp;
            last_progress = now_ms();
        }
        const uint64_t now = now_ms();
        if (seen && now - last_progress > 15000) {
            slog("wait %s: no progress for %llu ms", title,
                 (unsigned long long)(now - last_progress));
            reply(fd, "HANG %llu", (unsigned long long)(now - last_progress));
            return;
        }
        if (now - started >= (uint64_t)timeout_ms) {
            slog("wait %s: timeout", title);
            reply(fd, "TIMEOUT");
            return;
        }
        usleep(200000);
    }
}

/* ---- virtual controller ---------------------------------------------------------------- */

/* Sony's virtual-device API lives in libScePad and is backed by libSceMbus.
 * Mbus must be loaded first and globally, because libScePad resolves its
 * symbols at load time. Input injected here is real system input: it reaches
 * the home screen, system dialogs and games, unlike a game-only plugin. */
typedef struct {
    uint16_t x, y;
    uint8_t finger, pad[3];
} pad_touch;

typedef struct {
    uint8_t fingers, pad1[3];
    uint32_t pad2;
    pad_touch touch[2];
} pad_touch_data;

typedef struct {
    uint32_t buttons;
    uint8_t lx, ly, rx, ry;
    uint8_t l2, r2;
    uint16_t padding;
    float quat[4];
    float accel[3];
    float gyro[3];
    pad_touch_data touch;
    uint8_t connected;
    uint8_t align[3];
    uint64_t timestamp;
    uint8_t ext[16];
    uint8_t count;
    uint8_t unknown[15];
} pad_data;

typedef struct {
    int32_t size;
    int32_t user_id;
    int32_t reserved[6];
} pad_add_param;

_Static_assert(sizeof(pad_data) == 120, "ScePadData must be 120 bytes");

#define PAD_BUTTON_SHARE 0x00000001u
#define PAD_HOLD_MS 150

typedef struct {
    int (*init)(void);
    int (*set_privilege)(int32_t);
    int (*add)(void *, int32_t);
    int (*del)(int32_t);
    int (*insert)(int32_t, const void *);
} pad_api;

typedef struct {
    uint32_t buttons;
    uint8_t lx, ly, rx, ry, l2, r2;
} pad_state;

/* The flat libc has no strtoul, and importing one would leave a relocation in
 * an image the loader does not relocate. Parse the few integer fields here. */
static int parse_u32_text(const char *s, uint32_t *out) {
    if (s == NULL || *s == 0 || out == NULL) return -1;
    int base = 10;
    if (s[0] == '0' && (s[1] == 'x' || s[1] == 'X')) {
        base = 16;
        s += 2;
    }
    if (*s == 0) return -1;
    uint64_t value = 0;
    for (; *s; s++) {
        int digit;
        if (*s >= '0' && *s <= '9') digit = *s - '0';
        else if (base == 16 && *s >= 'a' && *s <= 'f') digit = *s - 'a' + 10;
        else if (base == 16 && *s >= 'A' && *s <= 'F') digit = *s - 'A' + 10;
        else return -1;
        value = value * (uint64_t)base + (uint64_t)digit;
        if (value > 0xffffffffull) return -1;
    }
    *out = (uint32_t)value;
    return 0;
}

/* Klog fields look like "[DeviceId:0x7030d]" or "DeviceId=0x7030d"; parse
 * the hex digits and stop at the closing delimiter. */
static int parse_hex_field(const char *s, uint32_t *out) {
    if (s == NULL || out == NULL) return -1;
    while (*s == ' ' || *s == '\t' || *s == ':' || *s == '=') s++;
    if (s[0] == '0' && (s[1] == 'x' || s[1] == 'X')) s += 2;
    uint64_t value = 0;
    int digits = 0;
    for (;; s++) {
        int digit;
        char c = *s;
        if (c >= '0' && c <= '9') digit = c - '0';
        else if (c >= 'a' && c <= 'f') digit = c - 'a' + 10;
        else if (c >= 'A' && c <= 'F') digit = c - 'A' + 10;
        else break;
        value = (value << 4) | (uint64_t)digit;
        if (value > 0xffffffffull) return -1;
        digits++;
    }
    if (digits == 0) return -1;
    *out = (uint32_t)value;
    return 0;
}

static pad_api g_pad_api;
static int g_pad_loaded;
static int g_pad_handle = -1;
static int g_pad_user = 1;
static pthread_mutex_t g_pad_mu = PTHREAD_MUTEX_INITIALIZER;
static pad_state g_pad_state = {0, 128, 128, 128, 128, 0, 0};
static uint8_t g_pad_count;
static uint64_t g_pad_log_next;
static uint64_t g_pad_last_add_ms;
static int g_pad_add_blocked;

static int pad_load(void) {
    if (g_pad_loaded) return 0;
    /* The service raises credentials at startup. This is idempotent and keeps
     * the listener alive after a pad failure or disconnect. */
    if (raise_credentials() != 0) {
        slog("pad: credentials unavailable");
        return -1;
    }

    /* libScePad is not preloaded in ScePartyDaemon. Use the same absolute
     * /system/common/lib search as every other library here; a bare soname
     * is not sufficient. */
    void *mbus = open_sprx_global("libSceMbus.sprx");
    if (mbus == NULL) {
        slog("pad: libSceMbus unavailable");
        return -1;
    }
    void *pad = open_sprx("libScePad.sprx");
    if (pad == NULL) {
        slog("pad: libScePad unavailable");
        return -1;
    }
    *(void **)(&g_pad_api.init) = dlsym(pad, "scePadInit");
    *(void **)(&g_pad_api.set_privilege) = dlsym(pad, "scePadSetProcessPrivilege");
    *(void **)(&g_pad_api.add) = dlsym(pad, "scePadVirtualDeviceAddDevice");
    *(void **)(&g_pad_api.del) = dlsym(pad, "scePadVirtualDeviceDeleteDevice");
    *(void **)(&g_pad_api.insert) = dlsym(pad, "scePadVirtualDeviceInsertData");
    if (g_pad_api.init == NULL || g_pad_api.set_privilege == NULL ||
        g_pad_api.add == NULL || g_pad_api.del == NULL || g_pad_api.insert == NULL) {
        slog("pad: one or more VDA symbols are missing");
        return -1;
    }
    int rc = g_pad_api.init();
    slog("pad: scePadInit rc=0x%08x", (unsigned)rc);
    if (rc != 0) {
        return -1;
    }
    rc = g_pad_api.set_privilege(1);
    slog("pad: set privilege rc=0x%08x", (unsigned)rc);
    g_pad_loaded = 1;
    return 0;
}

/* AddDevice does not return the handle. The Mbus event that carries it goes to
 * /dev/klog, which is single-reader, so open it *before* adding the device and
 * drain whatever was already queued. A failure here is reported to the caller
 * instead of leaving an unaddressable controller attached. */
static int pad_wait_for_handle(int kfd, unsigned timeout_ms, int *out) {
    char window[2048];
    size_t used = 0;
    int last_read_errno = 0;
    int read_error_logged = 0;
    const uint64_t deadline = now_ms() + timeout_ms;
    while (now_ms() < deadline) {
        char chunk[512];
        errno = 0;
        ssize_t n = read(kfd, chunk, sizeof(chunk));
        if (n < 0) {
            last_read_errno = errno;
            if (last_read_errno == EINTR) continue;
            /* The PS4 klog can report a read error (EBUSY is the common one)
             * while another reader is attached or no record is ready yet. The
             * event is still delivered later, so keep polling until the
             * deadline instead of abandoning the device after one read. */
            if (!read_error_logged) {
                slog("pad: klog read errno=%d raw=%ld cf=%d (retrying)",
                     last_read_errno, slopvisor_last_syscall_raw(),
                     slopvisor_last_syscall_cf());
                read_error_logged = 1;
            }
            if (last_read_errno == EBADF) break;
            n = 0;
        }
        if (n > 0) {
            if (used + (size_t)n >= sizeof(window)) used = 0;
            memcpy(window + used, chunk, (size_t)n);
            used += (size_t)n;
            window[used] = 0;
            /* Parse complete lines only: a partial DeviceId must never be
             * mistaken for the real handle. */
            char *line = strstr(window, "SCE_MBUS_EVENT_DEVICE_ADDED");
            while (line != NULL) {
                char *end = strchr(line, '\n');
                if (end != NULL) {
                    char record[512];
                    size_t len = (size_t)(end - line);
                    if (len >= sizeof(record)) len = sizeof(record) - 1;
                    memcpy(record, line, len);
                    record[len] = 0;
                    char *sub = strstr(record, "[subType:2]");
                    if (sub == NULL) sub = strstr(record, "subType=2");
                    char *id = strstr(record, "DeviceId:");
                    if (sub != NULL && id != NULL && id < sub) {
                        uint32_t handle = 0;
                        if (parse_hex_field(id + 9, &handle) == 0 && handle != 0) {
                            *out = (int)handle;
                            return 0;
                        }
                    }
                    line = strstr(end + 1, "SCE_MBUS_EVENT_DEVICE_ADDED");
                } else {
                    line = strstr(line + 1, "SCE_MBUS_EVENT_DEVICE_ADDED");
                }
            }
        }
        usleep(20000);
    }
    if (used > 0 && strstr(window, "SCE_MBUS_EVENT_DEVICE_ADDED") != NULL) {
        slog("pad: klog event seen but no subType:2 DeviceId (bytes=%u)", (unsigned)used);
    } else {
        slog("pad: klog wait ended bytes=%u last_read_errno=%d",
             (unsigned)used, last_read_errno);
    }
    return -1;
}

/* The flat payload links a deliberately single-threaded libc (mini.c), so all
 * pad injection happens on the command thread. That is the safe design here:
 * there is no shared-state race, no thread that can die silently, and a slow
 * console call cannot starve a keepalive thread. Caller holds g_pad_mu. */
static void pad_send_locked(void) {
    if (g_pad_handle < 0 || g_pad_api.insert == NULL) return;

    pad_data data;
    memset(&data, 0, sizeof(data));
    data.buttons = g_pad_state.buttons;
    data.lx = g_pad_state.lx;
    data.ly = g_pad_state.ly;
    data.rx = g_pad_state.rx;
    data.ry = g_pad_state.ry;
    data.l2 = g_pad_state.l2;
    data.r2 = g_pad_state.r2;
    data.quat[3] = 1.0f;
    data.connected = 1;
    data.timestamp = now_ms() * 1000u;
    data.count = ++g_pad_count;

    int rc = g_pad_api.insert(g_pad_handle, &data);
    if (rc != 0 && now_ms() >= g_pad_log_next) {
        g_pad_log_next = now_ms() + 5000;
        slog("pad: insert failed handle=0x%x rc=0x%08x",
             (unsigned)g_pad_handle, (unsigned)rc);
    }
}

static void pad_tick(void) {
    pthread_mutex_lock(&g_pad_mu);
    pad_send_locked();
    pthread_mutex_unlock(&g_pad_mu);
}

/* Hold a mask for a bounded time, sending at ~60 Hz. Runs synchronously: the
 * service is single-threaded, so the duration is clamped and the loop always
 * terminates even if the pad API starts failing. */
static void pad_hold(uint32_t mask, int duration_ms) {
    pthread_mutex_lock(&g_pad_mu);
    uint32_t previous = g_pad_state.buttons;
    g_pad_state.buttons = previous | mask;
    pthread_mutex_unlock(&g_pad_mu);

    const uint64_t deadline = now_ms() + (uint64_t)duration_ms;
    do {
        pad_tick();
        usleep(16000);
    } while (now_ms() < deadline);

    pthread_mutex_lock(&g_pad_mu);
    g_pad_state.buttons = previous;
    pthread_mutex_unlock(&g_pad_mu);
    pad_tick();
}

static void pad_run(int duration_ms) {
    const uint64_t deadline = now_ms() + (uint64_t)duration_ms;
    do {
        pad_tick();
        usleep(16000);
    } while (now_ms() < deadline);
}

/* Caller holds g_pad_mu. */
static int pad_connect_locked(int user) {
    if (g_pad_handle >= 0) return 0;
    if (g_pad_add_blocked) {
        slog("pad: AddDevice latched off after an unaddressable device; reboot required");
        return -1;
    }
    if (pad_load() != 0) return -1;

    /* AddDevice creates a device even when it returns 0x803b0006. A retry a
     * few milliseconds later can leave the first device orphaned, so space
     * attempts out by 2.5 s (the interval used by working PS4 payloads). */
    uint64_t now = now_ms();
    if (g_pad_last_add_ms != 0 && now - g_pad_last_add_ms < 2500) {
        usleep((useconds_t)((2500 - (now - g_pad_last_add_ms)) * 1000));
    }
    g_pad_last_add_ms = now_ms();

    int kfd = open("/dev/klog", O_RDONLY | O_NONBLOCK);
    if (kfd < 0) {
        slog("pad: open /dev/klog failed errno=%d", errno);
        return -1;
    }
    char drain[1024];
    ssize_t backlog = 0;
    ssize_t drained;
    while ((drained = read(kfd, drain, sizeof(drain))) > 0) backlog += drained;
    slog("pad: klog fd=%d backlog=%ld", kfd, (long)backlog);

    pad_add_param param;
    memset(&param, 0, sizeof(param));
    param.size = (int32_t)sizeof(param);
    param.user_id = user;
    for (int i = 0; i < 6; i++) param.reserved[i] = (int32_t)0xdeadbeef;
    int rc = g_pad_api.add(&param, 3);
    slog("pad: add user=%d rc=0x%08x%s", user, (unsigned)rc,
         rc == 0x803b0006 ? " (assignment pending; device may exist)" : "");

    int handle = -1;
    int found = pad_wait_for_handle(kfd, 10000, &handle);
    close(kfd);
    if (found != 0 || handle < 0) {
        /* AddDevice returned a success but gave us no addressable handle. Do
         * not call DeleteDevice with -1; latch AddDevice off until the next
         * reboot so a retry cannot leave more orphaned virtual pads. */
        g_pad_add_blocked = 1;
        slog("pad: no Mbus handle in klog (add rc=0x%08x); AddDevice latched off until restart",
             (unsigned)rc);
        return -1;
    }

    g_pad_handle = handle;
    g_pad_user = user;
    memset(&g_pad_state, 0, sizeof(g_pad_state));
    g_pad_state.lx = g_pad_state.ly = g_pad_state.rx = g_pad_state.ry = 128;
    pad_send_locked();
    slog("pad: connected handle=0x%x user=%d", (unsigned)handle, user);
    return 0;
}

static void pad_disconnect(void) {
    pthread_mutex_lock(&g_pad_mu);
    if (g_pad_handle < 0) {
        pthread_mutex_unlock(&g_pad_mu);
        return;
    }
    int handle = g_pad_handle;
    g_pad_handle = -1;
    pthread_mutex_unlock(&g_pad_mu);

    (void)g_pad_api.del(handle);
    slog("pad: disconnected handle=0x%x", (unsigned)handle);
}

static int pad_ensure(void) {
    pthread_mutex_lock(&g_pad_mu);
    int rc = pad_connect_locked(g_pad_user > 0 ? g_pad_user : 1);
    pthread_mutex_unlock(&g_pad_mu);
    return rc;
}

static void cmd_pad(int fd, const char *line) {
    char sub[16] = {0};
    if (sscanf(line, "PAD %15s", sub) != 1) {
        reply(fd, "ERR BAD_REQUEST");
        return;
    }
    if (strcmp(sub, "CONNECT") == 0) {
        int user = 1;
        (void)sscanf(line, "PAD CONNECT %d", &user);
        if (user < 0 || user > 15) user = 1;
        if (pad_ensure() != 0) {
            reply(fd, "ERR PAD_UNAVAILABLE");
            return;
        }
        pthread_mutex_lock(&g_pad_mu);
        int handle = g_pad_handle;
        pthread_mutex_unlock(&g_pad_mu);
        reply(fd, "OK handle=0x%x user=%d", (unsigned)handle, g_pad_user);
        return;
    }
    if (strcmp(sub, "DISCONNECT") == 0) {
        pad_disconnect();
        reply(fd, "OK");
        return;
    }
    if (strcmp(sub, "STATUS") == 0) {
        pthread_mutex_lock(&g_pad_mu);
        int handle = g_pad_handle;
        uint32_t buttons = g_pad_state.buttons;
        pthread_mutex_unlock(&g_pad_mu);
        reply(fd, "OK handle=0x%x user=%d buttons=0x%08x connected=%d",
              (unsigned)handle, g_pad_user, (unsigned)buttons, handle >= 0);
        return;
    }
    if (strcmp(sub, "NEUTRAL") == 0) {
        pthread_mutex_lock(&g_pad_mu);
        memset(&g_pad_state, 0, sizeof(g_pad_state));
        g_pad_state.lx = g_pad_state.ly = g_pad_state.rx = g_pad_state.ry = 128;
        pthread_mutex_unlock(&g_pad_mu);
        /* No background thread: send one neutral packet so a held button is
         * actually released instead of remaining latched at the console. */
        pad_tick();
        reply(fd, "OK");
        return;
    }
    if (strcmp(sub, "SET") == 0) {
        char mask_text[32];
        int lx, ly, rx, ry, l2, r2;
        if (sscanf(line, "PAD SET %31s %d %d %d %d %d %d", mask_text, &lx, &ly,
                   &rx, &ry, &l2, &r2) != 7) {
            reply(fd, "ERR BAD_REQUEST");
            return;
        }
        uint32_t mask = 0;
        if (parse_u32_text(mask_text, &mask) != 0 ||
            lx < 0 || lx > 255 || ly < 0 || ly > 255 ||
            rx < 0 || rx > 255 || ry < 0 || ry > 255 ||
            l2 < 0 || l2 > 255 || r2 < 0 || r2 > 255) {
            reply(fd, "ERR BAD_ARGUMENT");
            return;
        }
        if (pad_ensure() != 0) {
            reply(fd, "ERR PAD_UNAVAILABLE");
            return;
        }
        pthread_mutex_lock(&g_pad_mu);
        g_pad_state.buttons = (uint32_t)mask;
        g_pad_state.lx = (uint8_t)lx; g_pad_state.ly = (uint8_t)ly;
        g_pad_state.rx = (uint8_t)rx; g_pad_state.ry = (uint8_t)ry;
        g_pad_state.l2 = (uint8_t)l2; g_pad_state.r2 = (uint8_t)r2;
        pthread_mutex_unlock(&g_pad_mu);
        reply(fd, "OK");
        return;
    }
    if (strcmp(sub, "TAP") == 0) {
        char mask_text[32];
        int duration = 150;
        if (sscanf(line, "PAD TAP %31s %d", mask_text, &duration) < 1) {
            reply(fd, "ERR BAD_REQUEST");
            return;
        }
        uint32_t mask = 0;
        if (parse_u32_text(mask_text, &mask) != 0) {
            reply(fd, "ERR BAD_ARGUMENT");
            return;
        }
        if (duration < 20) duration = 20;
        if (duration > 10000) duration = 10000;
        if (pad_ensure() != 0) {
            reply(fd, "ERR PAD_UNAVAILABLE");
            return;
        }
        pad_hold((uint32_t)mask, duration);
        reply(fd, "OK");
        return;
    }
    if (strcmp(sub, "RUN") == 0) {
        int duration = 0;
        if (sscanf(line, "PAD RUN %d", &duration) != 1 || duration < 20 || duration > 60000) {
            reply(fd, "ERR BAD_ARGUMENT");
            return;
        }
        if (pad_ensure() != 0) {
            reply(fd, "ERR PAD_UNAVAILABLE");
            return;
        }
        pad_run(duration);
        reply(fd, "OK");
        return;
    }
    reply(fd, "ERR UNKNOWN_COMMAND 0x1");
}

typedef struct {
    char path[512];
    long long size;
    long long mtime;
} shot_best_t;

/* The flat payload links a tiny libc with open/read/stat but no opendir,
 * realpath or fstat. Use the FreeBSD getdirentries syscall directly and keep
 * every path component check in this file. */
#define SHOT_SYS_GETDIRENTRIES 196

static int shot_name_ok(const char *name) {
    if (name == NULL || name[0] == '\0' || strlen(name) > 255) return 0;
    for (const char *p = name; *p; p++) {
        unsigned char c = (unsigned char)*p;
        if (c < 0x21 || c > 0x7e || c == '/' || c == '\\') return 0;
    }
    return 1;
}

static int shot_ext_is(const char *name, const char *ext) {
    size_t nlen = strlen(name);
    size_t elen = strlen(ext);
    if (nlen < elen) return 0;
    const char *p = name + nlen - elen;
    for (size_t i = 0; i < elen; i++) {
        unsigned char a = (unsigned char)p[i];
        unsigned char b = (unsigned char)ext[i];
        if (a >= 'A' && a <= 'Z') a = (unsigned char)(a + ('a' - 'A'));
        if (b >= 'A' && b <= 'Z') b = (unsigned char)(b + ('a' - 'A'));
        if (a != b) return 0;
    }
    return 1;
}

static int shot_image_name(const char *name) {
    return shot_ext_is(name, ".png") || shot_ext_is(name, ".jpg") ||
           shot_ext_is(name, ".jpeg");
}

static const char *shot_mime(const char *path) {
    return shot_ext_is(path, ".png") ? "image/png" : "image/jpeg";
}

/* Open a path only if every component below SHOT_ROOT is a real directory
 * (never a symlink) and the final component is a regular non-symlink file.
 * Returning an open descriptor closes the race between the checks and use. */
static int shot_open_checked(const char *path, int final_flags) {
    const size_t root_len = strlen(SHOT_ROOT);
    if (path == NULL || strlen(path) >= 512 ||
        strncmp(path, SHOT_ROOT "/", root_len + 1) != 0 ||
        strstr(path, "..") != NULL) return -1;

    char walk[512];
    snprintf(walk, sizeof(walk), "%s", SHOT_ROOT);
    int dir = open(walk, O_RDONLY | O_DIRECTORY | O_NOFOLLOW);
    if (dir < 0) return -1;

    const char *part = path + root_len + 1;
    while (*part) {
        const char *slash = strchr(part, '/');
        size_t len = slash ? (size_t)(slash - part) : strlen(part);
        if (len == 0 || len > 255) {
            close(dir);
            return -1;
        }
        char name[256];
        memcpy(name, part, len);
        name[len] = '\0';
        if (!shot_name_ok(name)) {
            close(dir);
            return -1;
        }
        size_t used = strlen(walk);
        if (used + 1 + len >= sizeof(walk)) {
            close(dir);
            return -1;
        }
        walk[used] = '/';
        memcpy(walk + used + 1, name, len + 1);
        if (slash == NULL) {
            int file = open(walk, final_flags);
            close(dir);
            return file;
        }
        int next = open(walk, O_RDONLY | O_DIRECTORY | O_NOFOLLOW);
        close(dir);
        if (next < 0) return -1;
        dir = next;
        part = slash + 1;
    }
    close(dir);
    return -1;
}

static void shot_scan(const char *dir, const char *title, int depth,
                      shot_best_t *best) {
    if (depth > SHOT_MAX_DEPTH) return;
    int handle = open(dir, O_RDONLY | O_DIRECTORY | O_NOFOLLOW);
    if (handle < 0) return;
    char buffer[8192];
    long base = 0;
    for (;;) {
        int got = (int)syscall(SHOT_SYS_GETDIRENTRIES, handle, buffer,
                               (int)sizeof(buffer), &base);
        if (got <= 0) break;
        int offset = 0;
        while (offset + 8 <= got) {
            struct dirent *entry = (struct dirent *)(void *)(buffer + offset);
            if (entry->d_reclen < 8 || offset + entry->d_reclen > got) break;
            if (entry->d_namlen > 0 &&
                (int)entry->d_namlen + 8 <= entry->d_reclen &&
                shot_name_ok(entry->d_name) &&
                strcmp(entry->d_name, ".") != 0 &&
                strcmp(entry->d_name, "..") != 0) {
                char path[512];
                int n = snprintf(path, sizeof(path), "%s/%s", dir, entry->d_name);
                if (n > 0 && (size_t)n < sizeof(path)) {
                    /* No lstat in the flat libc. Probe with O_NOFOLLOW first so
                     * a symlink is never offered to SHOTGET, then use stat only
                     * for metadata; the bytes are always read from an opened,
                     * checked descriptor. */
                    int probe = open(path, O_RDONLY | O_NOFOLLOW | O_NONBLOCK);
                    if (probe < 0) {
                        offset += entry->d_reclen;
                        continue;
                    }
                    close(probe);
                    struct stat st;
                    if (stat(path, &st) == 0) {
                        if (S_ISDIR(st.st_mode)) {
                            shot_scan(path, title, depth + 1, best);
                        } else if (S_ISREG(st.st_mode) &&
                                   shot_image_name(entry->d_name) &&
                                   st.st_size > 0 && st.st_size <= SHOT_MAX_BYTES &&
                                   (title == NULL || title[0] == '\0' ||
                                    strstr(path, title) != NULL)) {
                            long long mtime = (long long)st.st_mtime;
                            if (best->path[0] == '\0' || mtime > best->mtime ||
                                (mtime == best->mtime && strcmp(path, best->path) > 0)) {
                                snprintf(best->path, sizeof(best->path), "%s", path);
                                best->size = (long long)st.st_size;
                                best->mtime = mtime;
                            }
                        }
                    }
                }
            }
            offset += entry->d_reclen;
        }
    }
    close(handle);
}

/* Return metadata only. The cloud uses this to detect the fresh capture after
 * a SHARE tap, then asks SHOTGET for the bytes. No FTP connection is needed. */
static void cmd_shotinfo(int fd, const char *line) {
    char title[16] = {0};
    if (sscanf(line, "SHOTINFO %15s", title) == 1 && !title_ok(title)) {
        reply(fd, "ERR BAD_REQUEST");
        return;
    }
    shot_best_t best;
    memset(&best, 0, sizeof(best));
    shot_scan(SHOT_ROOT, title, 0, &best);
    if (best.path[0] == '\0') {
        reply(fd, "ERR SHOT_EMPTY");
        return;
    }
    reply(fd, "OK SHOT %lld %lld %s", best.size, best.mtime, best.path);
}

/* Send one image. shot_open_checked walks every component below the photo
 * root without following symlinks, so the service cannot be used as a generic
 * file reader even though it runs with the payload's credentials. */
static void cmd_shotget(int fd, const char *line) {
    char path[512] = {0};
    if (sscanf(line, "SHOTGET %511s", path) != 1) {
        reply(fd, "ERR SHOT_PATH");
        return;
    }
    int file = shot_open_checked(path, O_RDONLY | O_NOFOLLOW | O_NONBLOCK);
    if (file < 0) {
        reply(fd, "ERR SHOT_OPEN");
        return;
    }
    off_t size = lseek(file, 0, SEEK_END);
    if (size <= 0 || size > SHOT_MAX_BYTES ||
        lseek(file, 0, SEEK_SET) < 0) {
        close(file);
        reply(fd, "ERR SHOT_SIZE");
        return;
    }
    char header[128];
    int n = snprintf(header, sizeof(header), "OK SHOT %lld %s\n",
                     (long long)size, shot_mime(path));
    if (n <= 0 || (size_t)n >= sizeof(header) || send_all(fd, header, (size_t)n) != 0) {
        close(file);
        return;
    }
    char chunk[16384];
    long long left = (long long)size;
    while (left > 0) {
        size_t want = left > (long long)sizeof(chunk) ? sizeof(chunk) : (size_t)left;
        ssize_t got = read(file, chunk, want);
        if (got <= 0) break;
        if (send_all(fd, chunk, (size_t)got) != 0) break;
        left -= (long long)got;
    }
    close(file);
}

static void cmd_shot(int fd) {
    if (pad_ensure() != 0) {
        reply(fd, "ERR PAD_UNAVAILABLE");
        return;
    }
    pad_hold(PAD_BUTTON_SHARE, PAD_HOLD_MS);
    usleep(300000);
    slog("shot: share held %d ms", PAD_HOLD_MS);
    reply(fd, "OK SHOT %d", PAD_HOLD_MS);
}

static const char *session_mode(void) {
    if (g_reload_mode || g_session_role == 2) return "rollback";
    if (g_session_role == 1) return "normal";
    return "primary";
}

static const char *session_role(void) {
    if (g_session_role == 1) return "candidate";
    if (g_session_role == 2) return "recovery";
    return "primary";
}

static int sha256_hex_ok(const char *text) {
    if (text == NULL || strlen(text) != 64) return 0;
    for (int i = 0; i < 64; i++) {
        char c = text[i];
        if (!((c >= '0' && c <= '9') || (c >= 'a' && c <= 'f') ||
              (c >= 'A' && c <= 'F')))
            return 0;
    }
    return 1;
}

/* Control-plane commands for the transaction. They are only meaningful on a
 * replacement that adopted the listener, so a manual payload-menu start cannot
 * accidentally promote itself. */
static void cmd_state(int fd) {
    reply(fd, "OK STATE build=%s pid=%d role=%s token=%llu committed=%d promoted=%d commit=%s",
          BUILD, (int)getpid(), session_role(), g_handoff_token, g_committed,
          g_promoted, g_commit_sha[0] ? g_commit_sha : "-");
}

static void cmd_commit(int fd, const char *line) {
    unsigned long long token = 0;
    char sha[65] = {0};
    if (sscanf(line, "COMMIT %llu %64s", &token, sha) != 2 ||
        !sha256_hex_ok(sha)) {
        reply(fd, "ERR BAD_REQUEST");
        return;
    }
    if (g_session_role != 1 || g_handoff_token == 0) {
        reply(fd, "ERR NOT_CANDIDATE");
        return;
    }
    if (token != g_handoff_token) {
        reply(fd, "ERR BAD_TOKEN");
        return;
    }
    if (g_promoted) {
        if (strcmp(g_commit_sha, sha) == 0) {
            reply(fd, "OK COMMIT %s %s", BUILD, sha);
        } else {
            reply(fd, "ERR ALREADY_PROMOTED");
        }
        return;
    }
    if (write_reload_state("committed", g_handoff_token, 0, g_listener_fd,
                           g_listener_port, session_mode(), sha) != 0) {
        err_reply(fd, "COMMIT_STATE_FAILED", errno);
        return;
    }
    snprintf(g_commit_sha, sizeof(g_commit_sha), "%s", sha);
    g_committed = 1;
    slog("commit: build=%s sha256=%s token=%llu", BUILD, sha, g_handoff_token);
    reply(fd, "OK COMMIT %s %s", BUILD, sha);
}

static void cmd_promote(int fd, const char *line) {
    unsigned long long token = 0;
    char sha[65] = {0};
    if (sscanf(line, "PROMOTE %llu %64s", &token, sha) != 2 ||
        !sha256_hex_ok(sha)) {
        reply(fd, "ERR BAD_REQUEST");
        return;
    }
    if (g_session_role != 1 || g_handoff_token == 0) {
        reply(fd, "ERR NOT_CANDIDATE");
        return;
    }
    if (token != g_handoff_token) {
        reply(fd, "ERR BAD_TOKEN");
        return;
    }
    if (!g_committed || strcmp(g_commit_sha, sha) != 0) {
        reply(fd, "ERR NOT_COMMITTED");
        return;
    }
    if (!g_promoted) {
        char buf[256];
        int n = snprintf(buf, sizeof(buf),
                         "build=%s sha256=%s token=%llu pid=%d uptime_ms=%llu\n",
                         BUILD, sha, g_handoff_token, (int)getpid(),
                         (unsigned long long)(now_ms() - g_start_ms));
        if (n <= 0 || (size_t)n >= sizeof(buf) ||
            write_atomic(LAST_GOOD_PATH, buf, (size_t)n) != 0) {
            err_reply(fd, "PROMOTE_STATE_FAILED", errno);
            return;
        }
        if (write_reload_state("promoted", g_handoff_token, 0, g_listener_fd,
                               g_listener_port, session_mode(), sha) != 0) {
            err_reply(fd, "PROMOTE_STATE_FAILED", errno);
            return;
        }
        g_promoted = 1;
        (void)unlink(CLAIM_PATH);
        slog("promote: build=%s sha256=%s token=%llu", BUILD, sha, g_handoff_token);
    }
    reply(fd, "OK PROMOTE %s %s", BUILD, sha);
}

static void cmd_abort(int fd, const char *line) {
    unsigned long long token = 0;
    if (sscanf(line, "ABORT %llu", &token) != 1) {
        reply(fd, "ERR BAD_REQUEST");
        return;
    }
    if (g_session_role != 1 || g_handoff_token == 0) {
        reply(fd, "ERR NOT_CANDIDATE");
        return;
    }
    if (token != g_handoff_token) {
        reply(fd, "ERR BAD_TOKEN");
        return;
    }
    if (g_promoted) {
        reply(fd, "ERR ALREADY_PROMOTED");
        return;
    }
    g_reload_token = now_ms() ^ ((unsigned long long)getpid() << 32) ^
                     0xa5a5a5a5ULL;
    if (g_reload_token == 0) g_reload_token = 1;
    g_reload_mode = 1;
    g_reload = 1;
    g_quit = 1;
    slog("abort requested; recovery token=%llu", g_reload_token);
    reply(fd, "OK ABORT %llu", g_reload_token);
}

/* ---- client ---------------------------------------------------------------------------- */

#if SLOPVISOR_CLOUD
/* The link delivers a short-lived Ed25519 grant over the SSH-tunnelled
 * service port. This command only publishes a grant whose signature already
 * verifies; it cannot mint authority. */
/* A captured GRANT line is useless after the legitimate link has delivered
 * it: the payload remembers the last accepted signature and rejects an exact
 * replay. The check also reads the installed grant file, so a payload restart
 * does not reopen the replay window. This does not stop a race before the
 * first delivery, which is why the grant is short-lived and delivered over
 * the session's SSH forward. */
static char g_last_grant_signature[160];

static int grant_file_signature_matches(const char *signature) {
    char text[512];
    int fd = open(DATA_DIR "/grant", O_RDONLY | O_NOFOLLOW);
    if (fd < 0) return 0;
    ssize_t n = read(fd, text, sizeof(text) - 1);
    close(fd);
    if (n <= 0) return 0;
    text[n] = '\0';

    const char *p = strstr(text, "\nsig=");
    if (p != NULL) p += 5;
    else if (strncmp(text, "sig=", 4) == 0) p = text + 4;
    else return 0;

    size_t len = 0;
    while (p[len] != '\0' && p[len] != '\n' && p[len] != '\r') len++;
    size_t expected = strlen(signature);
    return len == expected && memcmp(p, signature, len) == 0;
}

static void cmd_grant(int fd, const char *line) {
    char expires[24] = {0};
    char session[80] = {0};
    char signature[160] = {0};
    struct timeval tv;
    char text[512];
    int n;

    if (sscanf(line, "GRANT %23s %79s %159s", expires, session, signature) != 3) {
        reply(fd, "ERR BAD_REQUEST");
        return;
    }
    if (gettimeofday(&tv, NULL) != 0 ||
        !grant_verify_parts(expires, session, signature,
                            SLOPVISOR_GRANT_PUBKEY, (long long)tv.tv_sec)) {
        reply(fd, "ERR CLOUD_GRANT_INVALID");
        return;
    }
    if ((g_last_grant_signature[0] != '\0' &&
         strcmp(g_last_grant_signature, signature) == 0) ||
        grant_file_signature_matches(signature)) {
        reply(fd, "ERR CLOUD_GRANT_REPLAY");
        return;
    }
    n = snprintf(text, sizeof(text),
                 "SLOPVISOR-GRANT-V1\nexpires=%s\nsession=%s\nsig=%s\n",
                 expires, session, signature);
    if (n <= 0 || (size_t)n >= sizeof(text) ||
        write_atomic(DATA_DIR "/grant", text, (size_t)n) != 0) {
        reply(fd, "ERR CLOUD_GRANT_WRITE");
        return;
    }
    snprintf(g_last_grant_signature, sizeof(g_last_grant_signature), "%s", signature);
    reply(fd, "OK");
}

static const char *grant_text_field(const char *text, const char *key) {
    size_t key_len = strlen(key);
    const char *p = text;
    while ((p = strstr(p, key)) != NULL) {
        if ((p == text || p[-1] == '\n') &&
            (p[key_len] == '=' || p[key_len] == ':')) {
            return p + key_len + 1;
        }
        p += key_len;
    }
    return NULL;
}

static int parse_u64_text(const char *text, unsigned long long *out) {
    char *end = NULL;
    if (text == NULL || *text < '0' || *text > '9') return -1;
    errno = 0;
    unsigned long long value = strtoull(text, &end, 10);
    if (errno != 0 || end == text) return -1;
    *out = value;
    return 0;
}

/* Read the installed grant once, verify it, and return its session and
 * expiry. Every action uses this so a swapped grant file cannot redirect an
 * action to a different session. */
static int grant_current(char *session_out, size_t session_cap,
                         long long *expires_out) {
    char text[512];
    struct timeval tv;
    const char *session;
    const char *expires;
    unsigned long long expires_value;
    size_t len = 0;
    int fd = open(DATA_DIR "/grant", O_RDONLY | O_NOFOLLOW);
    if (fd < 0) return 0;
    ssize_t n = read(fd, text, sizeof(text) - 1);
    close(fd);
    if (n <= 0) return 0;
    text[n] = '\0';
    if (gettimeofday(&tv, NULL) != 0 ||
        !grant_verify_hex(text, SLOPVISOR_GRANT_PUBKEY, (long long)tv.tv_sec))
        return 0;
    session = grant_text_field(text, "session");
    expires = grant_text_field(text, "expires");
    if (session == NULL || expires == NULL) return 0;
    while (session[len] != '\0' && session[len] != '\n' &&
           session[len] != '\r' && len < 64) len++;
    if (len == 0 || len >= 64) return 0;
    if (parse_u64_text(expires, &expires_value) != 0) return 0;
    if (session_out != NULL && session_cap > len) {
        memcpy(session_out, session, len);
        session_out[len] = '\0';
    }
    if (expires_out != NULL) *expires_out = (long long)expires_value;
    return 1;
}

/* A local process can read the grant for its short lifetime; it cannot forge
 * another one. Direct LAN clients cannot mint one without the signing key. */
static int grant_ok(void) {
    return grant_current(NULL, 0, NULL);
}

#if SLOPVISOR_SEALED
/* The cloud build has no readable command dispatch. It accepts a signed
 * action envelope and executes it at most once. The sequence file is separate
 * from the grant so a payload restart does not reopen an old action. */
static unsigned long long g_action_seq;
static char g_action_session[65];
static int g_action_state_loaded;

static void action_state_load(void) {
    char text[160];
    char *space;
    char *end = NULL;
    int fd;
    ssize_t n;
    if (g_action_state_loaded) return;
    g_action_state_loaded = 1;
    fd = open(ACTION_SEQ_PATH, O_RDONLY | O_NOFOLLOW);
    if (fd < 0) return;
    n = read(fd, text, sizeof(text) - 1);
    close(fd);
    if (n <= 0) return;
    text[n] = '\0';
    space = strchr(text, ' ');
    if (space == NULL) return;
    *space++ = '\0';
    if (strlen(text) == 0 || strlen(text) >= sizeof(g_action_session)) return;
    errno = 0;
    unsigned long long seq = strtoull(space, &end, 10);
    if (errno != 0 || end == space) return;
    snprintf(g_action_session, sizeof(g_action_session), "%s", text);
    g_action_seq = seq;
}

static int action_state_accept(const char *session, unsigned long long seq) {
    action_state_load();
    if (seq == 0) return 0;
    if (strcmp(g_action_session, session) == 0) return seq > g_action_seq;
    return 1;
}

static int action_state_store(const char *session, unsigned long long seq) {
    char text[128];
    int n = snprintf(text, sizeof(text), "%s %llu\n", session, seq);
    if (n <= 0 || (size_t)n >= sizeof(text)) return -1;
    if (write_atomic(ACTION_SEQ_PATH, text, (size_t)n) != 0) return -1;
    snprintf(g_action_session, sizeof(g_action_session), "%s", session);
    g_action_seq = seq;
    return 0;
}

/* Opcodes are intentionally numeric. The cloud codec maps public tools to
 * these values; the console never exposes a readable command name for them. */
#define ACT_PING 0x11
#define ACT_CAPS 0x12
#define ACT_PAD 0x21
#define ACT_SHOTINFO 0x31
#define ACT_SHOTGET 0x32
#define ACT_LAUNCH 0x41
#define ACT_KILL 0x42
#define ACT_STATUS 0x43
#define ACT_WAIT 0x44

static void cmd_action(int fd, const char *line) {
    static unsigned char storage[ACTION_HEADER_BYTES + ACTION_MAX_SESSION +
                                  ACTION_MAX_ARGS + ACTION_SIGNATURE_BYTES];
    char session[65];
    char args[ACTION_MAX_ARGS + 1];
    char built[ACTION_MAX_ARGS + 32];
    char command[16];
    struct timeval tv;
    action_frame frame;
    long long grant_expires = 0;
    const char *encoded = line + 2;

    if (line[0] != 'A' || line[1] != ' ') {
        reply(fd, "ERR BAD_ACTION");
        return;
    }
    if (gettimeofday(&tv, NULL) != 0) {
        reply(fd, "ERR CLOCK");
        return;
    }
    if (action_unseal(encoded, SLOPVISOR_GRANT_PUBKEY, (long long)tv.tv_sec,
                      &frame, storage, sizeof(storage)) != 0) {
        reply(fd, "ERR BAD_ACTION");
        return;
    }
    if (frame.expires > (unsigned long long)tv.tv_sec + 300) {
        reply(fd, "ERR BAD_ACTION");
        return;
    }
    if (!grant_current(session, sizeof(session), &grant_expires) ||
        frame.expires > (unsigned long long)grant_expires ||
        frame.session_len != strlen(session) ||
        memcmp(frame.session, session, frame.session_len) != 0) {
        reply(fd, "ERR CLOUD_GRANT_REQUIRED");
        return;
    }
    (void)grant_expires;
    if (frame.args_len != 0) {
        memcpy(args, frame.args, frame.args_len);
    }
    args[frame.args_len] = '\0';
    if (!action_state_accept(session, frame.sequence)) {
        reply(fd, "ERR ACTION_REPLAY");
        return;
    }
    if (action_state_store(session, frame.sequence) != 0) {
        reply(fd, "ERR ACTION_STATE");
        return;
    }

    switch (frame.opcode) {
    case ACT_PING:
        cmd_ping(fd);
        return;
    case ACT_CAPS:
        reply(fd, "OK profile=" SLOPVISOR_PROFILE_NAME);
        return;
    case ACT_PAD:
        snprintf(built, sizeof(built), "PAD %s", args);
        cmd_pad(fd, built);
        return;
    case ACT_SHOTINFO:
        snprintf(built, sizeof(built), "SHOTINFO %s", args);
        cmd_shotinfo(fd, built);
        return;
    case ACT_SHOTGET:
        snprintf(built, sizeof(built), "SHOTGET %s", args);
        cmd_shotget(fd, built);
        return;
    default:
        break;
    }

    /* The remaining actions carry one title id and, for WAIT, a timeout. */
    if (sscanf(args, "%15s", command) != 1) {
        reply(fd, "ERR BAD_ACTION");
        return;
    }
    switch (frame.opcode) {
    case ACT_LAUNCH:
        cmd_launch(fd, command);
        break;
    case ACT_KILL:
        cmd_kill(fd, command);
        break;
    case ACT_STATUS:
        cmd_status(fd, command);
        break;
    case ACT_WAIT: {
        int timeout_ms = 60000;
        (void)sscanf(args, "%*15s %d", &timeout_ms);
        cmd_wait(fd, command, timeout_ms);
        break;
    }
    default:
        reply(fd, "ERR UNKNOWN_ACTION");
        break;
    }
}
#endif
#endif

static void *client_thread(void *arg) {
    const int fd = (int)(intptr_t)arg;
    set_socket_timeout(fd, 60);

    reader_t reader;
    memset(&reader, 0, sizeof(reader));
    reader.fd = fd;

#if SLOPVISOR_SEALED
    char line[ACTION_MAX_WIRE];
#else
    char line[1024];
#endif
    int got = read_line(&reader, line, sizeof(line));
    if (got != 0) {
        reply(fd, "ERR BAD_REQUEST");
        close(fd);
        return NULL;
    }
    slog("<- %s", line);

    char cmd[32];
    if (sscanf(line, "%31s", cmd) != 1) {
        reply(fd, "ERR BAD_REQUEST");
        close(fd);
        return NULL;
    }

#if SLOPVISOR_CLOUD
    /* GRANT verifies and stores a new signed grant. It is the only command
     * allowed before grant_ok; every other shared command, including PING and
     * CAPS, needs the grant it just installed. */
    if (strcmp(cmd, "GRANT") == 0) {
        cmd_grant(fd, line);
        close(fd);
        return NULL;
    }
#if SLOPVISOR_SEALED
    /* The cloud build has one service verb. A readable command such as PING
     * is not accepted even after a valid grant; the caller must present a
     * signed action frame. */
    if (strcmp(cmd, "A") == 0) {
        cmd_action(fd, line);
    } else {
        reply(fd, "ERR BAD_ACTION");
    }
    close(fd);
    return NULL;
#else
    if (!grant_ok()) {
        reply(fd, "ERR CLOUD_GRANT_REQUIRED");
        close(fd);
        return NULL;
    }
#endif
#endif

#if !SLOPVISOR_SEALED
    if (strcmp(cmd, "PING") == 0) {
        cmd_ping(fd);
    } else if (strcmp(cmd, "CAPS") == 0) {
#if SLOPVISOR_CLOUD
        /* The shared build publishes its profile and nothing else. The cloud
         * session already knows which public tools it issued, and a direct LAN
         * client has no reason to receive the full command inventory. */
        reply(fd, "OK profile=" SLOPVISOR_PROFILE_NAME);
#else
        reply(fd, "OK core,pad,shot,install,installd,installu,launch,wait,logs,put,bgft,reload,state,commit,promote,abort,profile=" SLOPVISOR_PROFILE_NAME);
#endif
    }
#if !SLOPVISOR_CLOUD
    else if (strcmp(cmd, "BGFT") == 0) {
        cmd_bgft(fd);

    }
#endif
    else if (strcmp(cmd, "PAD") == 0) {
        cmd_pad(fd, line);
    } else if (strcmp(cmd, "SHOT") == 0) {
        cmd_shot(fd);
    } else if (strcmp(cmd, "SHOTINFO") == 0) {
        cmd_shotinfo(fd, line);
    } else if (strcmp(cmd, "SHOTGET") == 0) {
        cmd_shotget(fd, line);
    } else if (strcmp(cmd, "QUIT") == 0) {
        /* Stop only this listener. The service runs inside GoldHEN's injected
         * ScePartyDaemon; exit() or returning from main kills that host and
         * wedges the payload loader. The main loop closes the listener and
         * parks instead. */
        g_quit = 1;
        reply(fd, "OK");
    }
#if !SLOPVISOR_CLOUD
    else if (strcmp(cmd, "RELOAD") == 0) {
        /* Unlike QUIT, this asks the payload thread to end after handing the
         * listening socket to the replacement. Credentials stay raised for the
         * replacement ELF, because the next payload cannot re-run the kernel
         * credential primitive reliably in the same host process. The host
         * waits for RELOAD_STATE_PATH to say "exiting" before sending a new ELF
         * to GoldHEN's 9090 loader. */
        g_reload_token = now_ms() ^ ((unsigned long long)getpid() << 32);
        if (g_reload_token == 0) g_reload_token = 1;
        g_reload_mode = 0;
        g_reload = 1;
        g_quit = 1;
        reply(fd, "OK RELOAD %llu", g_reload_token);
    } else if (strcmp(cmd, "STATE") == 0) {
        cmd_state(fd);
    } else if (strcmp(cmd, "COMMIT") == 0) {
        cmd_commit(fd, line);
    } else if (strcmp(cmd, "PROMOTE") == 0) {
        cmd_promote(fd, line);
    } else if (strcmp(cmd, "ABORT") == 0) {
        cmd_abort(fd, line);

    }
#endif
#if !SLOPVISOR_CLOUD
    else if (strcmp(cmd, "LOGS") == 0) {
        int count = 100;
        (void)sscanf(line, "LOGS %d", &count);
        cmd_logs(fd, count);
    }
    else if (strcmp(cmd, "PUT") == 0) {
        char path[512];
        unsigned long long size = 0;
        if (sscanf(line, "PUT %511s %llu", path, &size) != 2) {
            reply(fd, "ERR BAD_REQUEST");
        } else {
            cmd_put(fd, &reader, path, size);
        }

    }
#endif
    else if (strcmp(cmd, "KILL") == 0) {
        char title[16] = {0};
        if (sscanf(line, "KILL %15s", title) != 1)
            reply(fd, "ERR BAD_REQUEST");
        else
            cmd_kill(fd, title);
    }
#if !SLOPVISOR_CLOUD
    else if (strcmp(cmd, "KILLID") == 0) {
        char arg[32] = {0};
        int appid = 0;
        if (sscanf(line, "KILLID %31s", arg) != 1 || parse_appid_arg(arg, &appid) != 0)
            reply(fd, "ERR BAD_APPID");
        else
            cmd_killid(fd, appid);
    } else if (strcmp(cmd, "UNINSTALL") == 0) {
        char title[16] = {0};
        if (sscanf(line, "UNINSTALL %15s", title) != 1)
            reply(fd, "ERR BAD_REQUEST");
        else
            cmd_uninstall(fd, title);
    } else if (strcmp(cmd, "INSTALL") == 0) {
        char path[512] = {0};
        if (sscanf(line, "INSTALL %511s", path) != 1)
            reply(fd, "ERR BAD_REQUEST");
        else
            cmd_install(fd, path);
    } else if (strcmp(cmd, "INSTALLD") == 0) {
        char path[512] = {0};
        if (sscanf(line, "INSTALLD %511s", path) != 1)
            reply(fd, "ERR BAD_REQUEST");
        else
            cmd_installd(fd, path);
    } else if (strcmp(cmd, "INSTALLU") == 0) {
        cmd_installu(fd, line);

    }
#endif
    else if (strcmp(cmd, "LAUNCH") == 0) {
        char title[16] = {0};
        if (sscanf(line, "LAUNCH %15s", title) != 1)
            reply(fd, "ERR BAD_REQUEST");
        else
            cmd_launch(fd, title);
    }
#if !SLOPVISOR_CLOUD
    else if (strcmp(cmd, "LAUNCHT") == 0) {
        char title[16] = {0};
        char mode[8] = {0};
        unsigned check_flag = 0;
        int n = sscanf(line, "LAUNCHT %15s %u %7s", title, &check_flag, mode);
        if (n < 2 || (n == 3 && strcmp(mode, "thread") != 0))
            reply(fd, "ERR BAD_REQUEST");
        else {
            if (n == 3)
                slog("launcht %s: legacy thread token ignored", title);
            cmd_launcht(fd, title, check_flag);
        }

    }
#endif
    else if (strcmp(cmd, "STATUS") == 0) {
        char title[16] = {0};
        if (sscanf(line, "STATUS %15s", title) != 1)
            reply(fd, "ERR BAD_REQUEST");
        else
            cmd_status(fd, title);
    } else if (strcmp(cmd, "WAIT") == 0) {
        char title[16] = {0};
        int timeout_ms = 60000;
        if (sscanf(line, "WAIT %15s %d", title, &timeout_ms) < 1)
            reply(fd, "ERR BAD_REQUEST");
        else
            cmd_wait(fd, title, timeout_ms);
    } else {
        reply(fd, "ERR UNKNOWN_COMMAND 0x1");
    }
#endif /* !SLOPVISOR_SEALED */

    close(fd);
    return NULL;
}

static void park_forever(void) {
    for (;;) sleep(60);
}

static int sha_selftest(void) {
    sha256_ctx ctx;
    uint8_t digest[32];
    char hex[65];
    sha256_init(&ctx);
    sha256_update(&ctx, "abc", 3);
    sha256_final(&ctx, digest);
    sha256_hex(digest, hex);
    return strcmp(hex, "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad") == 0;
}

/* The 9090 loader injects into an already-running ScePartyDaemon. The previous
 * service's listener can survive in that process, so binding the requested
 * port may be refused. Fail and park in that case; silently binding 9100 or
 * 9101 would make the host talk to the wrong service. Log the raw syscall
 * return plus the carry flag: without both, the refusal cannot be told apart
 * from an ordinary EADDRINUSE. */
static int bind_one(int fd, int port) {
    struct sockaddr_in addr;
    memset(&addr, 0, sizeof(addr));
    addr.sin_family = AF_INET;
    addr.sin_addr.s_addr = htonl(INADDR_ANY);
    addr.sin_port = htons((uint16_t)port);

    errno = 0;
    int rc = bind(fd, (struct sockaddr *)&addr, sizeof(addr));
    const long raw = slopvisor_last_syscall_raw();
    const int cf = slopvisor_last_syscall_cf();
    const int saved_errno = errno;
    if (rc != 0)
        slog("bind port=%d rc=%d raw=%ld cf=%d errno=%d", port, rc, raw, cf, saved_errno);
    return rc;
}

#if !SLOPVISOR_CLOUD
/* Record the handoff before the thread exits. The marker is the authorization
 * for adopting the descriptor it names: a payload loaded by hand while this
 * service is still accepting must not inherit the same socket and accept
 * twice. A separate recovery marker is used only for an operator-requested
 * rollback, so a normal candidate and a fallback generation are distinguishable
 * in the log and in the host result. */
static int write_handoff_marker(const char *path, int fd, int port,
                                const char *mode, unsigned long long token) {
    char buf[160];
    int n = snprintf(buf, sizeof(buf), "token=%llu fd=%d port=%d mode=%s\n",
                     token, fd, port, mode);
    if (n <= 0 || (size_t)n >= sizeof(buf)) return -1;
    return write_atomic(path, buf, (size_t)n);
}

/* The claim is written before the handoff marker is consumed. It is the host's
 * proof that a candidate reached main() and adopted the descriptor, which is
 * different from a candidate that never started. The host must not inject a
 * fallback over a candidate that has claimed the socket. */
static int write_claim(unsigned long long token, const char *mode) {
    char buf[192];
    int n = snprintf(buf, sizeof(buf),
                     "token=%llu pid=%d build=%s mode=%s\n",
                     token, (int)getpid(), BUILD, mode);
    if (n <= 0 || (size_t)n >= sizeof(buf)) return -1;
    return write_atomic(CLAIM_PATH, buf, (size_t)n);
}

/* Try one marker path. Returns the descriptor on success, -1 otherwise. A
 * malformed marker is deleted; a valid marker is deleted only after the claim
 * is durable, so the host can still recover if this generation dies first. */
static int try_inherited_marker(const char *path, int *bound_port) {
    int marker = open(path, O_RDONLY);
    if (marker < 0) return -1;
    char buf[256];
    ssize_t got = read(marker, buf, sizeof(buf) - 1);
    close(marker);
    if (got <= 0) {
        (void)unlink(path);
        return -1;
    }
    buf[got] = '\0';

    unsigned long long token = 0;
    int marked_fd = -1;
    int marked_port = -1;
    char mode_text[16] = {0};
    int fields = sscanf(buf, "token=%llu fd=%d port=%d mode=%15s", &token,
                        &marked_fd, &marked_port, mode_text);
    if (fields < 3 || marked_fd < 0 || marked_fd > 1023 ||
        marked_port != SLOPVISOR_PORT) {
        slog("handoff: unusable marker %s (%s)", path, buf);
        (void)unlink(path);
        return -1;
    }
    int mode = 0; /* normal */
    if (fields >= 4 && strcmp(mode_text, "rollback") == 0) {
        mode = 1;
    } else if (fields >= 4 && strcmp(mode_text, "normal") != 0) {
        slog("handoff: unknown mode %s", mode_text);
        (void)unlink(path);
        return -1;
    }

    /* The bundled libc has no getsockname wrapper; call the FreeBSD 9 syscall
     * directly. A local IPv4 listener on 0.0.0.0:9103 is the only thing the
     * previous generation could have left at that descriptor. */
    struct sockaddr_in addr;
    socklen_t addr_len = sizeof(addr);
    memset(&addr, 0, sizeof(addr));
    const int rc = syscall(SLOPVISOR_SYS_GETSOCKNAME, (long)marked_fd,
                           (long)&addr, (long)&addr_len);
    const int saved = errno;
    if (rc != 0 || addr.sin_family != AF_INET ||
        addr.sin_addr.s_addr != htonl(INADDR_ANY) ||
        ntohs(addr.sin_port) != (uint16_t)SLOPVISOR_PORT) {
        slog("handoff: fd %d unusable rc=%d errno=%d", marked_fd, rc, saved);
        (void)unlink(path);
        errno = saved;
        return -1;
    }

    if (write_claim(token, mode ? "rollback" : "normal") != 0) {
        slog("handoff: claim write failed errno=%d; leaving marker for recovery",
             errno);
        return -1;
    }

    (void)unlink(HANDOFF_PATH);
    (void)unlink(RECOVERY_PATH);
    g_handoff_token = token;
    g_session_role = mode ? 2 : 1;
    *bound_port = marked_port;
    slog("listener inherited fd=%d port=%d token=%llu role=%s", marked_fd,
         *bound_port, token, session_role());
    boot_marker(mode ? "listener-inherited-rollback" : "listener-inherited");
    return marked_fd;
}

/* Adopt the socket a previous payload generation handed off. The normal marker
 * is tried first, then the rollback marker. Any failed check is read-only; the
 * caller falls back to a normal bind attempt. */
static int inherited_listener(int *bound_port) {
    int fd = try_inherited_marker(HANDOFF_PATH, bound_port);
    if (fd >= 0) return fd;
    return try_inherited_marker(RECOVERY_PATH, bound_port);
}

#endif /* !SLOPVISOR_CLOUD */

static int open_listener(int *bound_port) {
    const int port = SLOPVISOR_PORT;
    int fd = socket(AF_INET, SOCK_STREAM, 0);
    if (fd < 0) {
        const long raw = slopvisor_last_syscall_raw();
        const int cf = slopvisor_last_syscall_cf();
        const int saved_errno = errno;
        slog("socket rc=-1 raw=%ld cf=%d errno=%d", raw, cf, saved_errno);
        return -1;
    }
    if (bind_one(fd, port) == 0) {
        *bound_port = port;
        slog("listener bound port=%d fd=%d", port, fd);
        return fd;
    }
    close(fd);
    return -1;
}

#if !SLOPVISOR_CLOUD
/* Publish the listener and end only this payload thread. Returns 1 when the
 * handoff could not be prepared, so main() can clear the reload flags and keep
 * serving. Returns 2 only if SYS_thr_exit unexpectedly returned; the listener
 * is already published, so the caller must park rather than accept a second
 * stream on it. On success this function does not return. */
static int reload_exit(int server, int port) {
    const char *marker_path = g_reload_mode ? RECOVERY_PATH : HANDOFF_PATH;
    const char *other_path = g_reload_mode ? HANDOFF_PATH : RECOVERY_PATH;
    const char *mode = g_reload_mode ? "rollback" : "normal";

    pad_disconnect();
    (void)unlink(CLAIM_PATH);
    (void)unlink(other_path);

    if (write_handoff_marker(marker_path, server, port, mode, g_reload_token) != 0) {
        const int saved = errno;
        slog("handoff: marker write failed errno=%d; keeping listener", saved);
        (void)unlink(marker_path);
        (void)write_reload_state("aborted", g_reload_token, saved, server, port,
                                 mode, g_commit_sha);
        boot_marker("handoff-marker-failed");
        errno = saved;
        return 1;
    }

    if (write_reload_state("ready", g_reload_token, 0, server, port, mode,
                           g_commit_sha) != 0) {
        const int saved = errno;
        slog("handoff: ready state failed errno=%d; keeping listener", saved);
        (void)unlink(marker_path);
        (void)write_reload_state("aborted", g_reload_token, saved, server, port,
                                 mode, g_commit_sha);
        boot_marker("handoff-state-failed");
        errno = saved;
        return 1;
    }

    if (write_reload_state("exiting", g_reload_token, 0, server, port, mode,
                           g_commit_sha) != 0) {
        const int saved = errno;
        slog("handoff: exiting state failed errno=%d; keeping listener", saved);
        (void)unlink(marker_path);
        (void)write_reload_state("aborted", g_reload_token, saved, server, port,
                                 mode, g_commit_sha);
        boot_marker("handoff-exit-state-failed");
        errno = saved;
        return 1;
    }

    slog("listener handed off fd=%d mode=%s token=%llu", server, mode,
         g_reload_token);
    boot_marker(g_reload_mode ? "listener-handoff-rollback" : "listener-handoff");
    boot_marker("creds-kept-for-reload");
    if (g_log_fd >= 0) {
        close(g_log_fd);
        g_log_fd = -1;
    }
    errno = 0;
    (void)syscall(SLOPVISOR_SYS_THR_EXIT, (long)0, (long)0, (long)0,
                  (long)0, (long)0, (long)0);
    const int saved_errno = errno;
    (void)write_reload_state("failed", g_reload_token, saved_errno, server, port,
                             mode, g_commit_sha);
    boot_marker("reload-thread-exit-failed");
    return 2;
}
#endif /* !SLOPVISOR_CLOUD */

int main(void) {
    if (__sync_lock_test_and_set(&g_main_started, 1)) {
        boot_marker("duplicate-main");
        park_forever();
    }
    g_start_ms = now_ms();
    boot_marker("entry");
    signal(SIGPIPE, SIG_IGN);
    boot_marker("main");
#if !SLOPVISOR_CLOUD
    klog_printf("slopvisor: main pid=%d\n", (int)getpid());
#endif

    int data_ok = 0;
    if (mkdir_p(DATA_DIR) == 0) {
        /* O_NOFOLLOW makes a final-component symlink fail instead of letting
         * the local user redirect grant, log, and reload writes. */
        int dirfd = open(DATA_DIR, O_RDONLY | O_DIRECTORY | O_NOFOLLOW);
        if (dirfd >= 0) {
            close(dirfd);
            if (chmod(DATA_DIR, 0700) == 0) data_ok = 1;
        }
    }
    if (!data_ok) {
#if !SLOPVISOR_CLOUD
        klog_perror("slopvisor: data directory is not a real directory");
#endif
        boot_marker("data-dir-failed");
        park_forever();
    }
#if !SLOPVISOR_CLOUD
    g_log_fd = open(LOG_PATH, O_WRONLY | O_CREAT | O_APPEND, 0600);
    (void)chmod(LOG_PATH, 0600);
    klog_printf("slopvisor: log fd=%d dir=%s\n", g_log_fd, DATA_DIR);
    slog("%s starting pid=%d port=%d", BUILD, (int)getpid(), SLOPVISOR_PORT);
    slog("sha256 selftest: %s", sha_selftest() ? "ok" : "FAILED");
#else
    (void)sha_selftest();
#endif
    boot_marker("dir");

    int bound_port = 0;
#if SLOPVISOR_CLOUD
    /* The shared build has no reload path and never adopts a handed-off
     * listener. It always creates its own listener. */
    int server = -1;
    const int inherited = 0;
#else
    /* A hot reload leaves its listening socket open for this generation; adopt
     * it before touching credentials, because bind() is what fails EPERM here. */
    int server = inherited_listener(&bound_port);
    const int inherited = server >= 0;
#endif

    /* AutoRun/elfldr starts us in a VSH process whose original authid may not
     * be allowed to accept() on the listener. Raise the service credentials
     * once, before accepting. QUIT restores them; RELOAD deliberately leaves
     * them raised for the replacement ELF, so a reboot is the only full
     * credential restore after a hot reload. An inherited listener already
     * carries the credentials of the generation that created it, so do not run
     * the kernel primitive again just to accept on it. */
#if SLOPVISOR_CLOUD
    if (raise_credentials() != 0) {
        boot_marker("service-creds-failed");
        slog("service: credentials unavailable; accept may fail");
    } else {
        boot_marker("service-creds-raised");
        slog("service: credentials raised");
    }
#else
    if (inherited) {
        boot_marker("service-creds-inherited");
        slog("service: inherited listener; credentials left as-is");
    } else if (raise_credentials() != 0) {
        boot_marker("service-creds-failed");
        slog("service: credentials unavailable; accept may fail");
    } else {
        boot_marker("service-creds-raised");
        slog("service: credentials raised");
    }
#endif

    /* The system SPRXs are loaded on first use, after the socket is listening.
     * A missing or hanging service library must not take PING/LOGS/PUT down. */

    if (!inherited) {
        server = open_listener(&bound_port);
        if (server < 0) {
#if !SLOPVISOR_CLOUD
            klog_perror("slopvisor: listener");
            slog("listener: no port available (%d, %d, %d)", SLOPVISOR_PORT, 9100, 9101);
#endif
            boot_marker("bind-failed");
            (void)restore_credentials();
            park_forever();
        }
    }
    g_listener_fd = server;
    g_listener_port = bound_port;
#if !SLOPVISOR_CLOUD
    klog_printf("slopvisor: socket=%d port=%d\n", server, bound_port);
#endif
    boot_marker(inherited ? "bind-inherited" : "bind");
    int one = 1;
    if (!inherited && listen(server, 16) != 0) {
#if !SLOPVISOR_CLOUD
        klog_perror("slopvisor: listen");
        slog("listen: %s", strerror(errno));
#endif
        boot_marker("listen-failed");
        close(server);
        (void)restore_credentials();
        park_forever();
    }
#if !SLOPVISOR_CLOUD
    klog_printf("slopvisor: listening on 0.0.0.0:%d\n", bound_port);
#endif
    boot_marker("listening");
    slog("listening on 0.0.0.0:%d role=%s", bound_port, session_role());
    slog("accept waiting");

    int perm_failures = 0;
    for (;;) {
        /* A lost listener is rebuilt below; skip accept() until it exists. */
        if (server < 0) {
            (void)reapply_credentials();
            int new_port = 0;
            int new_fd = open_listener(&new_port);
            if (new_fd >= 0 && listen(new_fd, 16) == 0) {
                server = new_fd;
                bound_port = new_port;
                g_listener_fd = new_fd;
                g_listener_port = new_port;
                perm_failures = 0;
                boot_marker("accept-listener-rebuilt");
                slog("listener rebuilt port=%d fd=%d", new_port, new_fd);
            } else {
                if (new_fd >= 0) close(new_fd);
                slog("listener rebuild failed: %s", strerror(errno));
                sleep(1);
                continue;
            }
        }

        struct sockaddr_in peer;
        socklen_t peer_len = sizeof(peer);
        int fd = accept(server, (struct sockaddr *)&peer, &peer_len);
        if (fd < 0) {
            if (errno == EINTR) continue;
            if (errno == EPERM || errno == EACCES) {
                perm_failures++;
                /* First failure: the credentials were probably reset by a
                 * rest-mode resume. Re-apply them to the existing listener. */
                if (perm_failures == 1) {
                    slog("accept: errno=%d; re-applying credentials", errno);
                    if (reapply_credentials() == 0) continue;
                }
                /* Repeated failure: the listener itself is stale. Drop it and
                 * let the top of the loop bind a fresh one under the current
                 * credentials. */
                if (perm_failures >= 2) {
                    slog("accept: errno=%d after %d failures; rebuilding listener",
                         errno, perm_failures);
                    close(server);
                    g_listener_fd = -1;
                    server = -1;
                    continue;
                }
            }
            slog("accept: %s", strerror(errno));
            sleep(1);
            continue;
        }
        perm_failures = 0;
        (void)setsockopt(fd, SOL_SOCKET, 0x1022 /* SO_NOSIGPIPE */, &one, sizeof(one));
        (void)client_thread((void *)(intptr_t)fd);
        if (!g_quit) continue;
#if SLOPVISOR_CLOUD
        break;
#else
        if (!g_reload) break;

        int reload_rc = reload_exit(server, bound_port);
        if (reload_rc == 2) park_forever();
        /* R1: a marker or state write failed. Nothing was handed off and the
         * listener is still open; cancel the reload and keep serving instead of
         * exiting into a replacement that would have to bind() and fail EPERM. */
        g_reload = 0;
        g_quit = 0;
        g_reload_mode = 0;
        slog("reload aborted; listener still serving fd=%d", server);
#endif
    }

    /* QUIT: close the listener so a later payload-menu start can bind normally,
     * remove the pad, restore credentials when this generation saved them, and
     * park. Never call exit() in GoldHEN's host process. */
#if !SLOPVISOR_CLOUD
    (void)unlink(HANDOFF_PATH);
    (void)unlink(RECOVERY_PATH);
    (void)unlink(CLAIM_PATH);
#endif
    close(server);
    slog("listener stopped");
    boot_marker("stopped");
    pad_disconnect();
    (void)restore_credentials();
    park_forever();
}
