struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x2e0527U;
    p->b = 0x3bebU;
    p->c = 0x465b1400465b0cULL;
    p->d = 0x2bd4edU;
    return p;
}
