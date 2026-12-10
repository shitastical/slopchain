/* GoldHEN 2.4b18.14 kpayload @ 0x1190ee, 16 bytes, store_then_tail.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern unsigned char gb;
extern long g(void);
long f(void) { gb = 0; return g(); }
