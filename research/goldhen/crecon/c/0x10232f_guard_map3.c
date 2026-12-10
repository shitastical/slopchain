/* GoldHEN 2.4b18.14 kpayload @ 0x10232f, 70 bytes, guard_map3.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *(*h0)(void);
extern long h1(long);
extern int h2(long,long,int);
long f(long a) { if (!h0()) return 1; if (!*(long *)(a + 0x20)) return 1; long x = h1(a); if (!x) return 1; int r = h2(x,*(long *)(a + 0x20),0); *(long *)(a + 0x28) = (long)r; return 0; }
