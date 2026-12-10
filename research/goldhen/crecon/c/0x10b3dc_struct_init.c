/* GoldHEN 2.4b18.14 kpayload @ 0x10b3dc, 41 bytes, struct_init.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x2e0547U;
    p->b = 0x3bebU;
    p->c = 0x465f6400465f5cULL;
    p->d = 0x2bd50dU;
    return p;
}
