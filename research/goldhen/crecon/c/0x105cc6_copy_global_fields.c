/* GoldHEN 2.4b18.14 kpayload @ 0x105cc6, 180 bytes, copy_global_fields.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *src;
extern void *g0, *g1, *g2, *g3, *g4, *g5, *g6, *g7, *g8, *g9, *g10, *g11;
void f(void) {
 char *p = src;
 g0 = *(void **)(p + 0x98);
 g1 = *(void **)(p + 0xc8);
 g2 = *(void **)(p + 0xf8);
 g3 = *(void **)(p + 0x128);
 g4 = *(void **)(p + 0x1238);
 g5 = *(void **)(p + 0x13e8);
 g6 = *(void **)(p + 0x1388);
 g7 = *(void **)(p + 0x5a8);
 g8 = *(void **)(p + 0x13b8);
 g9 = *(void **)(p + 0x1628);
 g10 = *(void **)(p + 0x59a8);
 g11 = *(void **)(p + 0x24c8);
}
