/*
 * Freestanding runtime for the slopvisor payload.
 *
 * GoldHEN's 9090 ELF loader maps the image and jumps to the entry point; it does
 * not resolve imports. The SDK's libc.a is only a shim over libSceLibcInternal and
 * leaves open/read/write/memcpy/printf undefined, so nothing links unless every
 * symbol comes from somewhere we control. This file supplies the POSIX surface the
 * service uses straight from the PS4 syscall table (FreeBSD 9 numbers), plus the
 * small amount of libc main.c needs. dlopen/dlsym still come from libc.a, which is
 * fine: its dlfcn.o is implemented on top of syscall(), which is defined here.
 */

#include <stdarg.h>
#include <stddef.h>
#include <stdint.h>
#include <stdbool.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>
#include <errno.h>
#include <signal.h>
#include <pthread.h>
#include <sys/time.h>
#include <sys/stat.h>
#include <sys/socket.h>
#include <sys/types.h>
#include <time.h>

static int g_errno;
static long g_last_syscall_raw;
static int g_last_syscall_cf;

int *__error(void) { return &g_errno; }

/* The wrapper returns -1 and puts the errno in g_errno. Keep the kernel's raw
 * return too, so a failing mkdir can show whether the kernel said EPERM or EEXIST. */
long slopvisor_last_syscall_raw(void) { return g_last_syscall_raw; }
int slopvisor_last_syscall_cf(void) { return g_last_syscall_cf; }

static long chk(long r) {
    if (r < 0 && r > -4096) { g_errno = (int)-r; return -1; }
    return r;
}

static inline long __sys6(long n, long a, long b, long c, long d, long e, long f) {
    register long r10 __asm__("r10") = d;
    register long r8 __asm__("r8") = e;
    register long r9 __asm__("r9") = f;
    long ret;
    unsigned char cf;
    __asm__ volatile("syscall; setc %1"
                     : "=a"(ret), "=q"(cf)
                     : "a"(n), "D"(a), "S"(b), "d"(c), "r"(r10), "r"(r8), "r"(r9)
                     : "rcx", "r11", "memory");
    g_last_syscall_raw = ret;
    g_last_syscall_cf = cf ? 1 : 0;
    if (cf) { g_errno = (int)ret; return -1; }
    return ret;
}

/* libc.a's dlfcn.o reaches the dynlib syscalls through syscall(); it is the only
 * libc member we link, so the variadic shim lives here now. */
/* GoldHEN's klog helpers live in the SDK crt1 runtime, which is not linked:
 * the service logs through its own LOGS command and boot_marker(). */
int klog_printf(const char *fmt, ...) { (void)fmt; return 0; }
void klog_perror(const char *msg) { (void)msg; }

int syscall(int n, ...) {
    va_list ap;
    long a, b, c, d, e, f;
    va_start(ap, n);
    a = va_arg(ap, long); b = va_arg(ap, long); c = va_arg(ap, long);
    d = va_arg(ap, long); e = va_arg(ap, long); f = va_arg(ap, long);
    va_end(ap);
    return (int)chk(__sys6(n, a, b, c, d, e, f));
}

/* ---------------- memory and string ---------------- */

void *memcpy(void *dst, const void *src, size_t n) {
    unsigned char *d = dst; const unsigned char *s = src;
    while (n--) *d++ = *s++;
    return dst;
}

void *memmove(void *dst, const void *src, size_t n) {
    unsigned char *d = dst; const unsigned char *s = src;
    if (d < s) { while (n--) *d++ = *s++; }
    else { d += n; s += n; while (n--) *--d = *--s; }
    return dst;
}

void *memset(void *dst, int c, size_t n) {
    unsigned char *d = dst;
    while (n--) *d++ = (unsigned char)c;
    return dst;
}

int memcmp(const void *a, const void *b, size_t n) {
    const unsigned char *x = a, *y = b;
    while (n--) { if (*x != *y) return *x - *y; x++; y++; }
    return 0;
}

/* clang can lower memcmp() to bcmp() in optimized builds. */
int bcmp(const void *a, const void *b, size_t n) { return memcmp(a, b, n); }

void *memchr(const void *p, int c, size_t n) {
    const unsigned char *s = p;
    while (n--) { if (*s == (unsigned char)c) return (void *)s; s++; }
    return NULL;
}

size_t strlen(const char *s) { const char *p = s; while (*p) p++; return (size_t)(p - s); }

char *strcpy(char *d, const char *s) { char *r = d; while ((*d++ = *s++)) {} return r; }

char *strncpy(char *d, const char *s, size_t n) {
    char *r = d;
    while (n && *s) { *d++ = *s++; n--; }
    while (n--) *d++ = 0;
    return r;
}

char *strcat(char *d, const char *s) {
    char *r = d; while (*d) d++; while ((*d++ = *s++)) {} return r;
}

int strcmp(const char *a, const char *b) {
    while (*a && *a == *b) { a++; b++; }
    return (unsigned char)*a - (unsigned char)*b;
}

int strncmp(const char *a, const char *b, size_t n) {
    while (n && *a && *a == *b) { a++; b++; n--; }
    if (!n) return 0;
    return (unsigned char)*a - (unsigned char)*b;
}

char *strchr(const char *s, int c) {
    for (;; s++) { if (*s == (char)c) return (char *)s; if (!*s) return NULL; }
}

char *strrchr(const char *s, int c) {
    const char *last = NULL;
    for (;; s++) { if (*s == (char)c) last = s; if (!*s) return (char *)last; }
}

char *strstr(const char *h, const char *n) {
    size_t nl = strlen(n);
    if (!nl) return (char *)h;
    for (; *h; h++) if (!strncmp(h, n, nl)) return (char *)h;
    return NULL;
}

int isupper(int c) { return c >= 'A' && c <= 'Z'; }
int islower(int c) { return c >= 'a' && c <= 'z'; }
int isdigit(int c) { return c >= '0' && c <= '9'; }
int isspace(int c) { return c == ' ' || (c >= '\t' && c <= '\r'); }
int isalpha(int c) { return isupper(c) || islower(c); }
int toupper(int c) { return islower(c) ? c - 32 : c; }
int tolower(int c) { return isupper(c) ? c + 32 : c; }

int atoi(const char *s) {
    while (isspace((unsigned char)*s)) s++;
    int sign = 1;
    if (*s == '-' || *s == '+') { if (*s == '-') sign = -1; s++; }
    long v = 0;
    while (isdigit((unsigned char)*s)) v = v * 10 + (*s++ - '0');
    return (int)(sign * v);
}

unsigned long long strtoull(const char *s, char **end, int base) {
    while (isspace((unsigned char)*s)) s++;
    if (base == 0) {
        base = 10;
        if (s[0] == '0' && (s[1] == 'x' || s[1] == 'X')) { base = 16; s += 2; }
        else if (s[0] == '0') base = 8;
    } else if (base == 16 && s[0] == '0' && (s[1] == 'x' || s[1] == 'X')) {
        s += 2;
    }
    unsigned long long v = 0;
    for (;;) {
        int c = (unsigned char)*s, d;
        if (c >= '0' && c <= '9') d = c - '0';
        else if (c >= 'a' && c <= 'f') d = c - 'a' + 10;
        else if (c >= 'A' && c <= 'F') d = c - 'A' + 10;
        else break;
        if (d >= base) break;
        v = v * (unsigned)base + (unsigned)d;
        s++;
    }
    if (end) *end = (char *)s;
    return v;
}

long strtol(const char *s, char **end, int base) {
    while (isspace((unsigned char)*s)) s++;
    int neg = 0;
    if (*s == '-' || *s == '+') { neg = *s == '-'; s++; }
    unsigned long long v = strtoull(s, end, base);
    return neg ? -(long)v : (long)v;
}

int strcoll(const char *a, const char *b) { return strcmp(a, b); }
size_t strxfrm(char *d, const char *s, size_t n) {
    size_t l = strlen(s);
    if (n) { size_t c = l < n - 1 ? l : n - 1; memcpy(d, s, c); d[c] = 0; }
    return l;
}

/* ---------------- errno strings ---------------- */

char *strerror(int e) {
    static char buf[32];
    snprintf(buf, sizeof(buf), "errno %d", e);
    return buf;
}

int strerror_r(int e, char *buf, size_t len) {
    snprintf(buf, len, "errno %d", e);
    return 0;
}

/* ---------------- formatted output ---------------- */

struct sink { char *buf; size_t cap; size_t len; };

static void s_put(struct sink *s, char c) {
    if (s->cap && s->len + 1 < s->cap) s->buf[s->len] = c;
    s->len++;
}

static void s_pad(struct sink *s, char c, int n) { while (n-- > 0) s_put(s, c); }

static int utoa(char *out, unsigned long long v, unsigned base, int upper) {
    const char *digits = upper ? "0123456789ABCDEF" : "0123456789abcdef";
    char tmp[24];
    int n = 0;
    if (!v) tmp[n++] = '0';
    while (v) { tmp[n++] = digits[v % base]; v /= base; }
    for (int i = 0; i < n; i++) out[i] = tmp[n - 1 - i];
    return n;
}

int vsnprintf(char *buf, size_t size, const char *fmt, va_list ap) {
    struct sink s = { buf, size, 0 };
    for (const char *f = fmt; *f; f++) {
        if (*f != '%') { s_put(&s, *f); continue; }
        f++;
        int left = 0, zero = 0, plus = 0, space = 0, alt = 0;
        for (;; f++) {
            if (*f == '-') left = 1;
            else if (*f == '0') zero = 1;
            else if (*f == '+') plus = 1;
            else if (*f == ' ') space = 1;
            else if (*f == '#') alt = 1;
            else break;
        }
        int width = 0;
        if (*f == '*') { width = va_arg(ap, int); f++; }
        else while (isdigit((unsigned char)*f)) width = width * 10 + (*f++ - '0');
        int prec = -1;
        if (*f == '.') {
            f++;
            prec = 0;
            if (*f == '*') { prec = va_arg(ap, int); f++; }
            else while (isdigit((unsigned char)*f)) prec = prec * 10 + (*f++ - '0');
        }
        int len = 0; /* 0 int, 1 long, 2 long long, 3 size_t */
        for (;; f++) {
            if (*f == 'l') { len = (len == 1) ? 2 : 1; }
            else if (*f == 'h') { /* promoted to int */ }
            else if (*f == 'z' || *f == 't' || *f == 'j') len = 3;
            else break;
        }
        char conv = *f;
        char tmp[32];
        const char *str = NULL;
        int n = 0, is_num = 0;
        switch (conv) {
        case '%': s_put(&s, '%'); continue;
        case 'c': tmp[0] = (char)va_arg(ap, int); str = tmp; n = 1; break;
        case 's':
            str = va_arg(ap, const char *);
            if (!str) str = "(null)";
            n = (int)strlen(str);
            if (prec >= 0 && n > prec) n = prec;
            break;
        case 'd': case 'i': {
            long long v;
            if (len == 2 || len == 3) v = va_arg(ap, long long);
            else if (len == 1) v = va_arg(ap, long);
            else v = va_arg(ap, int);
            unsigned long long uv;
            int neg = v < 0;
            if (neg) uv = (unsigned long long)(-(v + 1)) + 1; else uv = (unsigned long long)v;
            n = utoa(tmp, uv, 10, 0);
            is_num = 1;
            if (neg) { if (prec >= 0 || !zero) { /* sign emitted below */ } }
            {
                char body[32];
                int bn = n;
                memcpy(body, tmp, (size_t)bn);
                int sign = neg ? '-' : (plus ? '+' : (space ? ' ' : 0));
                int digits = bn;
                int zeros = prec > digits ? prec - digits : 0;
                int total = digits + zeros + (sign ? 1 : 0);
                int pad = width > total ? width - total : 0;
                if (!left && !(zero && prec < 0)) s_pad(&s, ' ', pad);
                if (sign) s_put(&s, (char)sign);
                if (!left && zero && prec < 0) s_pad(&s, '0', pad);
                s_pad(&s, '0', zeros);
                for (int k = 0; k < bn; k++) s_put(&s, body[k]);
                if (left) s_pad(&s, ' ', pad);
            }
            continue;
        }
        case 'u': case 'o': case 'x': case 'X': case 'p': {
            unsigned long long v;
            if (conv == 'p') v = (unsigned long long)(uintptr_t)va_arg(ap, void *);
            else if (len == 2 || len == 3) v = va_arg(ap, unsigned long long);
            else if (len == 1) v = va_arg(ap, unsigned long);
            else v = va_arg(ap, unsigned int);
            int base = conv == 'o' ? 8 : ((conv == 'x' || conv == 'X' || conv == 'p') ? 16 : 10);
            n = utoa(tmp, v, (unsigned)base, conv == 'X');
            is_num = 1;
            {
                char body[32];
                int bn = n;
                memcpy(body, tmp, (size_t)bn);
                int prefix = 0;
                if (conv == 'p' || (alt && (conv == 'x' || conv == 'X') && v)) prefix = 2;
                int digits = bn;
                int zeros = prec > digits ? prec - digits : 0;
                int total = digits + zeros + prefix;
                int pad = width > total ? width - total : 0;
                if (!left && !(zero && prec < 0)) s_pad(&s, ' ', pad);
                if (prefix) { s_put(&s, '0'); s_put(&s, conv == 'X' ? 'X' : 'x'); }
                if (!left && zero && prec < 0) s_pad(&s, '0', pad);
                s_pad(&s, '0', zeros);
                for (int k = 0; k < bn; k++) s_put(&s, body[k]);
                if (left) s_pad(&s, ' ', pad);
            }
            continue;
        }
        default:
            s_put(&s, '%'); s_put(&s, conv);
            continue;
        }
        (void)is_num;
        /* string/char with width */
        if (n < 0) n = 0;
        if (!left) s_pad(&s, ' ', width > n ? width - n : 0);
        for (int k = 0; k < n; k++) s_put(&s, str[k]);
        if (left) s_pad(&s, ' ', width > n ? width - n : 0);
    }
    if (s.cap) s.buf[s.len < s.cap ? s.len : s.cap - 1] = 0;
    return (int)s.len;
}

int snprintf(char *buf, size_t size, const char *fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    int n = vsnprintf(buf, size, fmt, ap);
    va_end(ap);
    return n;
}

int vsprintf(char *buf, const char *fmt, va_list ap) {
    return vsnprintf(buf, (size_t)-1, fmt, ap);
}

int sprintf(char *buf, const char *fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    int n = vsnprintf(buf, (size_t)-1, fmt, ap);
    va_end(ap);
    return n;
}

/* ---------------- formatted input ---------------- */

int vsscanf(const char *s, const char *fmt, va_list ap) {
    int assigned = 0;
    const char *p = fmt;
    while (*p) {
        if (isspace((unsigned char)*p)) { while (isspace((unsigned char)*s)) s++; p++; continue; }
        if (*p != '%') { if (*s != *p) break; s++; p++; continue; }
        p++;
        int width = 0;
        while (isdigit((unsigned char)*p)) width = width * 10 + (*p++ - '0');
        int len = 0;
        for (;; p++) {
            if (*p == 'l') len = (len == 1) ? 2 : 1;
            else if (*p == 'h') { /* int */ }
            else if (*p == 'z' || *p == 'j' || *p == 't') len = 3;
            else break;
        }
        char conv = *p++;
        if (conv == '%') { if (*s != '%') break; s++; continue; }
        if (conv == 'c') {
            if (!*s) break;
            char *out = va_arg(ap, char *);
            *out = *s++;
            assigned++;
            continue;
        }
        if (conv == 's') {
            while (isspace((unsigned char)*s)) s++;
            char *out = va_arg(ap, char *);
            int n = 0;
            while (*s && !isspace((unsigned char)*s) && (!width || n < width)) out[n++] = *s++;
            out[n] = 0;
            if (n == 0) break;
            assigned++;
            continue;
        }
        if (conv == 'd' || conv == 'i' || conv == 'u' || conv == 'x' || conv == 'X' || conv == 'o') {
            while (isspace((unsigned char)*s)) s++;
            int base = conv == 'x' || conv == 'X' ? 16 : (conv == 'o' ? 8 : 10);
            int neg = 0;
            if ((conv == 'd' || conv == 'i') && (*s == '-' || *s == '+')) { neg = *s == '-'; s++; }
            unsigned long long v = 0;
            int any = 0;
            for (;;) {
                int c = (unsigned char)*s, d;
                if (c >= '0' && c <= '9') d = c - '0';
                else if (c >= 'a' && c <= 'f') d = c - 'a' + 10;
                else if (c >= 'A' && c <= 'F') d = c - 'A' + 10;
                else break;
                if (d >= base) break;
                if (width && any >= width) break;
                v = v * (unsigned)base + (unsigned)d;
                s++; any = 1;
            }
            if (!any) break;
            if (len == 2 || len == 3) {
                unsigned long long *out = va_arg(ap, unsigned long long *);
                *out = neg ? (unsigned long long)(-(long long)v) : v;
            } else if (conv == 'd' || conv == 'i') {
                int *out = va_arg(ap, int *);
                *out = neg ? -(int)v : (int)v;
            } else {
                unsigned *out = va_arg(ap, unsigned *);
                *out = (unsigned)v;
            }
            assigned++;
            continue;
        }
        break;
    }
    return assigned;
}

int sscanf(const char *s, const char *fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    int n = vsscanf(s, fmt, ap);
    va_end(ap);
    return n;
}

/* ---------------- file and time syscalls ---------------- */

int open(const char *path, int flags, ...) {
    int mode = 0;
    if (flags & O_CREAT) {
        va_list ap;
        va_start(ap, flags);
        mode = va_arg(ap, int);
        va_end(ap);
    }
    return (int)chk(__sys6(5, (long)path, flags, mode, 0, 0, 0));
}

int close(int fd) { return (int)chk(__sys6(6, fd, 0, 0, 0, 0, 0)); }
ssize_t read(int fd, void *buf, size_t n) { return (ssize_t)chk(__sys6(3, fd, (long)buf, (long)n, 0, 0, 0)); }
ssize_t write(int fd, const void *buf, size_t n) { return (ssize_t)chk(__sys6(4, fd, (long)buf, (long)n, 0, 0, 0)); }
off_t lseek(int fd, off_t off, int whence) { return (off_t)chk(__sys6(199, fd, (long)off, whence, 0, 0, 0)); }
int fsync(int fd) { return (int)chk(__sys6(95, fd, 0, 0, 0, 0, 0)); }
int unlink(const char *p) { return (int)chk(__sys6(10, (long)p, 0, 0, 0, 0, 0)); }
int rename(const char *a, const char *b) { return (int)chk(__sys6(128, (long)a, (long)b, 0, 0, 0, 0)); }
int mkdir(const char *p, mode_t m) { return (int)chk(__sys6(136, (long)p, m, 0, 0, 0, 0)); }
int chmod(const char *p, mode_t m) { return (int)chk(__sys6(254, (long)p, m, 0, 0, 0, 0)); }
int stat(const char *p, struct stat *st) { return (int)chk(__sys6(188, (long)p, (long)st, 0, 0, 0, 0)); }
int access(const char *p, int mode) { return (int)chk(__sys6(33, (long)p, mode, 0, 0, 0, 0)); }
int getpid(void) { return (int)chk(__sys6(20, 0, 0, 0, 0, 0, 0)); }
int kill(pid_t pid, int sig) { return (int)chk(__sys6(37, pid, sig, 0, 0, 0, 0)); }
int gettimeofday(struct timeval *tv, struct timezone *tz) { return (int)chk(__sys6(116, (long)tv, (long)tz, 0, 0, 0, 0)); }
static unsigned long long now_usec(void) {
    struct timeval tv;
    if (gettimeofday(&tv, NULL) != 0) return 0;
    return (unsigned long long)tv.tv_sec * 1000000ULL + (unsigned long long)tv.tv_usec;
}

/* SYS_nanosleep is 240 in the SDK's FreeBSD 9 syscall table. Blocking here
 * keeps a parked/QUIT listener from spinning a core; the busy-wait stays as a
 * fallback if the kernel refuses the syscall. */
int nanosleep(const struct timespec *req, struct timespec *rem) {
    return (int)chk(__sys6(240, (long)req, (long)rem, 0, 0, 0, 0));
}

static int sleep_ns(long long ns) {
    struct timespec ts;
    ts.tv_sec = (long)(ns / 1000000000LL);
    ts.tv_nsec = (long)(ns % 1000000000LL);
    for (;;) {
        if (nanosleep(&ts, &ts) == 0) return 0;
        if (errno != EINTR) return -1;
    }
}

unsigned int sleep(unsigned int secs) {
    if (sleep_ns((long long)secs * 1000000000LL) == 0) return 0;
    unsigned long long deadline = now_usec() + (unsigned long long)secs * 1000000ULL;
    while (now_usec() < deadline) { }
    return 0;
}

int usleep(useconds_t usec) {
    if (sleep_ns((long long)usec * 1000LL) == 0) return 0;
    unsigned long long deadline = now_usec() + (unsigned long long)usec;
    while (now_usec() < deadline) { }
    return 0;
}

void (*signal(int sig, void (*handler)(int)))(int) {
    (void)sig;
    return handler;
}

/* ---------------- sockets ---------------- */

int socket(int domain, int type, int protocol) { return (int)chk(__sys6(97, domain, type, protocol, 0, 0, 0)); }
int bind(int fd, const struct sockaddr *addr, socklen_t len) { return (int)chk(__sys6(104, fd, (long)addr, len, 0, 0, 0)); }
int listen(int fd, int backlog) { return (int)chk(__sys6(106, fd, backlog, 0, 0, 0, 0)); }
int accept(int fd, struct sockaddr *addr, socklen_t *len) { return (int)chk(__sys6(30, fd, (long)addr, (long)len, 0, 0, 0)); }
int setsockopt(int fd, int level, int opt, const void *val, socklen_t len) { return (int)chk(__sys6(105, fd, level, opt, (long)val, len, 0)); }
int shutdown(int fd, int how) { return (int)chk(__sys6(134, fd, how, 0, 0, 0, 0)); }

ssize_t recv(int fd, void *buf, size_t n, int flags) {
    /* FreeBSD has no recv(2): libc implements it as recvfrom(2) with a null address. */
    return (ssize_t)chk(__sys6(29, fd, (long)buf, (long)n, flags, 0, 0));
}

ssize_t send(int fd, const void *buf, size_t n, int flags) {
    return (ssize_t)chk(__sys6(133, fd, (long)buf, (long)n, flags, 0, 0));
}

/* ---------------- threads (single-threaded payload) ---------------- */

int pthread_create(pthread_t *t, const pthread_attr_t *a, void *(*fn)(void *), void *arg) {
    (void)t; (void)a; (void)fn; (void)arg;
    return -1;
}

int pthread_detach(pthread_t t) { (void)t; return 0; }
int pthread_join(pthread_t t, void **r) { (void)t; (void)r; return 0; }
int pthread_mutex_lock(pthread_mutex_t *m) { (void)m; return 0; }
int pthread_mutex_unlock(pthread_mutex_t *m) { (void)m; return 0; }
int pthread_mutex_init(pthread_mutex_t *m, const pthread_mutexattr_t *a) { (void)m; (void)a; return 0; }
int pthread_mutex_destroy(pthread_mutex_t *m) { (void)m; return 0; }

void abort(void) { for (;;) { } }
void exit(int code) { (void)code; for (;;) { } }
void _exit(int code) { (void)code; for (;;) { } }
