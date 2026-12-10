/* GoldHEN 2.4b18.14 kpayload @ 0x111d12, 41 bytes, struct_init.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0xb7ac7U;
    p->b = 0x3bebU;
    p->c = 0x37a1440037a13cULL;
    p->d = 0x27113dU;
    return p;
}
