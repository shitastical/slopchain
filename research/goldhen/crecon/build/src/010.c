extern long h(long,long,long,long,long,int);
long f(long a,long *p) { if (!a) return 0; return h(a,p[0],p[2],p[1],0,*(int *)(p + 3)); }
