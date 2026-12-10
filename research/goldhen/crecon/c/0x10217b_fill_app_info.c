/* GoldHEN 2.4b18.14 kpayload @ 0x10217b, 124 bytes, fill_app_info.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
typedef unsigned long long u64;
extern void *ALLOC(u64); extern int EXTRACT(u64,void*,void*,int); extern void (*memcpy)(void*,void*,u64); extern void DEALLOC(void*);
int f(u64 p){ register int ret __asm__("r12"); if(!p) ret=1; else if(!*(u64*)(p+0x440)) ret=1; else { void*m=ALLOC(0x114); if(!m) ret=1; else { int r=EXTRACT(p,(void*)(p+0x400),m,0); if(r) ret=1; else { memcpy(*(void**)(p+0x440),m,0x114); ret=0; } DEALLOC(m); } } return ret; }

