/* GoldHEN 2.4b18.14 kpayload @ 0x118137, 35 bytes, lookup_call_store_bool.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *lookup(void *, void *, void *);
extern int (*fn)(void *);
char f(void *a, void *b, void *c, int *out) {
 void *p = lookup(a, b, c);
 if (!p) return 0;
 *out = fn(p);
 return 1;
}
