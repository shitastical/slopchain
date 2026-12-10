/* GoldHEN 2.4b18.14 kpayload @ 0x10c684, 41 bytes, struct_init.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x2e0c07U;
    p->b = 0x3bebU;
    p->c = 0x4669f4004669ecULL;
    p->d = 0x2bdb5dU;
    return p;
}
