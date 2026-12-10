/* GoldHEN 2.4b18.14 kpayload @ 0x1022d8, 87 bytes, load_prx.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
typedef unsigned long long u64; typedef long long s64;
extern unsigned long (*strlen)(const char*); extern s64 FIND(char*); extern int LOAD(s64,char*,int);
u64 f(s64 p){ if(!strlen((char*)p)) return 1; if(!strlen((char*)(p+0x20))) return 1; s64 q=FIND((char*)p); if(!q) return 1; int r=LOAD(q,(char*)(p+0x20),0); *(s64*)(p+0x84)=r; return 0; }

