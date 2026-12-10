typedef unsigned long long u64;
extern long g(u64,u64,u64,u64);
long f(u64 h,u64*p){ register u64 b __asm__("rdx")=p[1]; __asm__("":"+r"(b)); unsigned c=*(unsigned*)(p+2); return g(h,p[0],b,c); }
