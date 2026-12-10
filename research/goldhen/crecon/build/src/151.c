struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0xb7b17U;
    p->b = 0x3bebU;
    p->c = 0x37bf440037bf3cULL;
    p->d = 0x2714bdU;
    return p;
}
