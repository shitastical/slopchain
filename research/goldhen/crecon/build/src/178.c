extern long g;
extern void (*h)(long,long);
void f(long a) { h(a,g); }
