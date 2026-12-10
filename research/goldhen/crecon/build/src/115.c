struct S { unsigned a; unsigned short b; unsigned long long c; unsigned d; };
struct S *f(struct S *p) {
    p->a = 0xbc817U;
    p->b = 0x3bebU;
    p->c = 0x1171c6001171beULL;
    p->d = 0x2f04dU;
    return p;
}
