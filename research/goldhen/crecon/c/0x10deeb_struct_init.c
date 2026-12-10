/* GoldHEN 2.4b18.14 kpayload @ 0x10deeb, 41 bytes, struct_init.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0xbc817U;
    p->b = 0x3bebU;
    p->c = 0x1171c6001171beULL;
    p->d = 0x2f04dU;
    return p;
}
