/* GoldHEN 2.4b18.14 kpayload @ 0x132ffc, 67 bytes, dispatch_with_callback_and_shifted_args.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int handler(void *, void *, void *, void *, void *, void *, void *,
 unsigned short, int, int, void *, int, void *, int);
extern char cb[];
int f(void *a, void *b, void *c, void *d, void *e, void *f,
 unsigned short g, int h, int i, void *j, int k, void *l, int m) {
 return handler(a, b, cb, c, d, e, f, g, h, i, j, k, l, m);
}
