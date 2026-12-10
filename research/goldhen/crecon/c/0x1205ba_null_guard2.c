/* GoldHEN 2.4b18.14 kpayload @ 0x1205ba, 25 bytes, null_guard2.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long g(void *,unsigned long);
long f(void *p,unsigned long n) { if (!p || !n) return 1; return g(p,n); }
