extern void (*h)(long);
void f(long a,long b,long c) { h(b*c); }
