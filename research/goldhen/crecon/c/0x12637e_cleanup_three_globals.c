/* GoldHEN 2.4b18.14 kpayload @ 0x12637e, 92 bytes, cleanup_three_globals.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *g1, *g2, *g3;
extern void h(void *);
extern void k(void *);
void f(void) {
 void *p = g1;
 if (p) { h(p); k(p); }
 p = g2;
 if (p) { h(p); k(p); }
 p = g3;
 if (p) { h(p); k(p); }
}
