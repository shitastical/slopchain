struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0xc51d7U;
    p->b = 0x3bebU;
    p->c = 0x33b1140033b10cULL;
    p->d = 0x472d2dU;
    return p;
}
