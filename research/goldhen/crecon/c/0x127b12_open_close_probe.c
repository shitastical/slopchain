/* GoldHEN 2.4b18.14 kpayload @ 0x127b12, 39 bytes, open_close_probe.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int (*op)(const char *, int, int);
extern int (*cl)(int);
int f(const char *p) {
 int fd = op(p, 0, 0777);
 if (fd < 0) return 0;
 cl(fd);
 return 1;
}
