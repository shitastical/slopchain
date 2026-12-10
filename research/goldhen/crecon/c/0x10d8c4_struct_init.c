/* GoldHEN 2.4b18.14 kpayload @ 0x10d8c4, 41 bytes, struct_init.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x123367U;
    p->b = 0x38ebU;
    p->c = 0x250803002507f5ULL;
    p->d = 0x3c15bdU;
    return p;
}
