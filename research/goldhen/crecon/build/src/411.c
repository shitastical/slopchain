extern void rd(long,...);
__attribute__((optimize("O2","no-optimize-sibling-calls"),aligned(1)))
void f(void *a,unsigned long b,unsigned long c) { rd(0xc7,a,b,c); }
