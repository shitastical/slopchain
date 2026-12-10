/* GoldHEN 2.4b18.14 kpayload @ 0x102023, 16 bytes, call_wrapper.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void g(int);
void *f(int *p) { g(*p); return 0; }
