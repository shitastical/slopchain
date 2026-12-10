extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(void *a,void *b,void *c,void *d,void *e) { return rd(0xc6,a,b,c,d,e); }
