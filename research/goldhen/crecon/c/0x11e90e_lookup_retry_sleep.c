/* GoldHEN 2.4b18.14 kpayload @ 0x11e90e, 62 bytes, lookup_retry_sleep.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *lookup(char *, const char *);
extern const char s[];
extern int (*usleepp)(unsigned int);
void *f(char *a, int n) {
 while (n > 0) { void *p = lookup(a, s); if (p) return p; usleepp(500); n--; }
 return 0;
}
