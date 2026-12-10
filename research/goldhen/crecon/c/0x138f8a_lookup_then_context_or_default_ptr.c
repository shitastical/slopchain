/* GoldHEN 2.4b18.14 kpayload @ 0x138f8a, 41 bytes, lookup_then_context_or_default_ptr.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *lookup(void *, void *, void *, int);
void *f(void *a, void *b, void *c, void *d) {
 void *(*fn)(void) = lookup(a, b, d, 0);
 if (!fn) return 0;
 if (c) return ((void *(*)(void *))fn)(c);
 return fn();
}
