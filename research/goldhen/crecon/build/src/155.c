struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0xb7ac7U;
    p->b = 0x3bebU;
    p->c = 0x37a1440037a13cULL;
    p->d = 0x27113dU;
    return p;
}
