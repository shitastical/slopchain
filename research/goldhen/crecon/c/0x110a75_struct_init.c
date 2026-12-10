/* GoldHEN 2.4b18.14 kpayload @ 0x110a75, 41 bytes, struct_init.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x15d657U;
    p->b = 0x3bebU;
    p->c = 0x219a7400219a6cULL;
    p->d = 0x3a40fdU;
    return p;
}
