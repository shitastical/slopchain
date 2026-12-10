struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x26f827U;
    p->b = 0x3bebU;
    p->c = 0x1754b4001754acULL;
    p->d = 0x28f80dU;
    return p;
}
