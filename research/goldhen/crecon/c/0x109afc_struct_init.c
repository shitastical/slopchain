/* GoldHEN 2.4b18.14 kpayload @ 0x109afc, 41 bytes, struct_init.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x2e04c7U;
    p->b = 0x3bebU;
    p->c = 0x465ab400465aacULL;
    p->d = 0x2bd48dU;
    return p;
}
