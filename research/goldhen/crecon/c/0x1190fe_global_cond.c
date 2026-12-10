/* GoldHEN 2.4b18.14 kpayload @ 0x1190fe, 25 bytes, global_cond.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int g1, g2;
void f(void) { g2 = (g1 == 1) * 2; }
