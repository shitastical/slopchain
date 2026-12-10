extern void h(long,long *,long,unsigned char);
void f(long *p,long a,unsigned char b) { if (p && *p) { long x = *(long *)*p; if (x) h(x,p,a,b); } }
