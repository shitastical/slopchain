extern void rd(long,...);
__attribute__((optimize("O2","no-optimize-sibling-calls"),aligned(1)))
void f(void *b,unsigned long n) { rd(0xc5,b,n); }
