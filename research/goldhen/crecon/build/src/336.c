extern int h(long,long,long,long,int *);
int f(long a,long b,long c,long d) { int x; if (h(a,b,c,d,&x)) return x; return -1; }
