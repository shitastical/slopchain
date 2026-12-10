/* GoldHEN 2.4b18.14 kpayload @ 0x12a48c, 34 bytes, lookup_field_then_call.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *lookup(void *, int, int, ...);
extern void *g(void *);
void *f(void *a, int b) {
 void *p = lookup(a, b, 0);
 if (!p) return 0;
 return g(*(void **)((char *)p + 8));
}
