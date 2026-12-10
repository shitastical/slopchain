/* GoldHEN 2.4b18.14 kpayload @ 0x1366bb, 76 bytes, zeroed_context_call_then_check.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { int v[14]; };
extern int f1(void *, void *, void *, void *, struct S *);
extern int f2(void *);
int f(void *a, void *b, void *c, void *d) {
 struct S s = {0};
 int r = f1(a, b, c, d, &s);
 if (!f2(a)) r = -25;
 return r;
}
