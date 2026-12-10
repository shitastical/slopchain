/* GoldHEN 2.4b18.14 kpayload @ 0x106f9d, 41 bytes, struct_init.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0xc51d7U;
    p->b = 0x3bebU;
    p->c = 0x33b1140033b10cULL;
    p->d = 0x472d2dU;
    return p;
}
