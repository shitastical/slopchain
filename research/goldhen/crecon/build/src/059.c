struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0x2fccb7U;
    p->b = 0x3bebU;
    p->c = 0x245ee400245edcULL;
    p->d = 0x2dddfdU;
    return p;
}
