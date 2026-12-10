/* GoldHEN 2.4b18.14 kpayload @ 0x138d61, 43 bytes, lookup_then_float_context_or_default.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *lookup(void *, void *, void *, int);
float f(void *a, void *b, void *c, void *d) {
 float (*fn)(void) = lookup(a, b, d, 0);
 if (!fn) return 0.0f;
 if (c) return ((float (*)(void *))fn)(c);
 return fn();
}
