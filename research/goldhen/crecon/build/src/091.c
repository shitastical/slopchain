struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x2e05f7U;
    p->b = 0x3bebU;
    p->c = 0x4663640046635cULL;
    p->d = 0x2bd5adU;
    return p;
}
