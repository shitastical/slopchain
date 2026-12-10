struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x43612aU;
    p->b = 0x38ebU;
    p->c = 0xfcd56000fcd48ULL;
    p->d = 0x1ea53dU;
    return p;
}
