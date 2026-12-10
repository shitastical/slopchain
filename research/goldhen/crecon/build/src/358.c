extern void h(long,long *,long);
void f(long *p,long a) { if (p && *p) { long x = *(long *)*p; if (x) h(x,p,a); } }
