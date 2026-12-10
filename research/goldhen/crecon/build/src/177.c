extern long g;
extern void (*h)(unsigned long,long,long);
void f(unsigned a) { h(a,g,2); }
