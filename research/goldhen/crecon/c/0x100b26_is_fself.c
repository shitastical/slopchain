/* GoldHEN 2.4b18.14 kpayload @ 0x100b26, 61 bytes, is_fself.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
typedef long long s64;
extern int (*GETSELF)(int*,s64*);
int f(int*p){ int r=0; if(p && *p==2){ s64 v; if(!GETSELF(p,&v)) r=*(s64*)(v+8)==1; } return r; }
