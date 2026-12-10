/* GoldHEN 2.4b18.14 kpayload @ 0x13263a, 43 bytes, dispatch_with_five_default_args.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int handler(void *, void *, void *, void *, void *, unsigned short,
 int, void *, int, int, int, int, int, int);
int f(void *a, void *b, void *c, void *d, void *e, unsigned short f,
 int g, void *h, int i) {
 return handler(a, b, c, d, e, f, g, h, i, 0, 0, 0, 0, 0);
}
