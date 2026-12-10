/* GoldHEN 2.4b18.14 kpayload @ 0x139098, 39 bytes, lookup_then_context_or_default.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *lookup(void *, void *, void *, int);
void f(void *a, void *b, void *c, void *d) {
 void (*fn)(void) = lookup(a, b, d, 0);
 if (!fn) return;
 if (c) { ((void (*)(void *))fn)(c); return; }
 fn();
}
