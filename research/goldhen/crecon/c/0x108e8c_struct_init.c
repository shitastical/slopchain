/* GoldHEN 2.4b18.14 kpayload @ 0x108e8c, 41 bytes, struct_init.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x2fccd7U;
    p->b = 0x3bebU;
    p->c = 0x245f0400245efcULL;
    p->d = 0x2dde1dU;
    return p;
}
