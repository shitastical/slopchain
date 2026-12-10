extern void h(long,long *,long,long);
void f(long *p,long a,long b) { if (p && *p) { long x = *(long *)*p; if (x) h(x,p,a,b); } }
