struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x15d657U;
    p->b = 0x3bebU;
    p->c = 0x219a7400219a6cULL;
    p->d = 0x3a40fdU;
    return p;
}
