struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x430bc7U;
    p->b = 0x3bebU;
    p->c = 0x1b4c40001b4bcULL;
    p->d = 0x25e1cdU;
    return p;
}
