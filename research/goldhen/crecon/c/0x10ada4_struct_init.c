/* GoldHEN 2.4b18.14 kpayload @ 0x10ada4, 41 bytes, struct_init.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x2e0537U;
    p->b = 0x3bebU;
    p->c = 0x465b2400465b1cULL;
    p->d = 0x2bd4fdU;
    return p;
}
