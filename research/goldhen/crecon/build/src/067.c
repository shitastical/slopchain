struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x2e0287U;
    p->b = 0x3bebU;
    p->c = 0x4658740046586cULL;
    p->d = 0x2bd3adU;
    return p;
}
