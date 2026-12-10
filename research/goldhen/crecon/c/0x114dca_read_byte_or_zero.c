/* GoldHEN 2.4b18.14 kpayload @ 0x114dca, 64 bytes, read_byte_or_zero.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int fd;
extern void *buf;
extern int readfn(long, void *, unsigned char *, int, int);
int f(void) { unsigned char c = 0; if (readfn(fd, buf, &c, 1, 0)) c = 0; return c; }
