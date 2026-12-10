/* GoldHEN 2.4b18.14 kpayload @ 0x10a134, 41 bytes, struct_init.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x2e0507U;
    p->b = 0x3bebU;
    p->c = 0x465af400465aecULL;
    p->d = 0x2bd4cdU;
    return p;
}
