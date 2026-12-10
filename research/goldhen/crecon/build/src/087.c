struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x2e0547U;
    p->b = 0x3bebU;
    p->c = 0x465f6400465f5cULL;
    p->d = 0x2bd50dU;
    return p;
}
