struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x2fccd7U;
    p->b = 0x3bebU;
    p->c = 0x245f0400245efcULL;
    p->d = 0x2dde1dU;
    return p;
}
