extern long g;
extern void (*h)(long,void*,long);
void f(void *a,int b) { h(g,a,b); }
