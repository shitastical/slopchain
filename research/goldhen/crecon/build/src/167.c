struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x205557U;
    p->b = 0x3bebU;
    p->c = 0x188aa400188a9cULL;
    p->d = 0x201ccdU;
    return p;
}
