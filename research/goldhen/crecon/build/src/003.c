typedef unsigned long long u64;
extern long g(u64,u64,u64);
long f(u64 h,u64*p){return g(h,p[0],p[1]);}
