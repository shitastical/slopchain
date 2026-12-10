/* GoldHEN 2.4b18.14 kpayload @ 0x105922, 92 bytes, syscall_wrapper_tls.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int (*fn)(void*,void*);
struct S { long a; long b; long c; };
static inline __attribute__((always_inline)) void *get_tp(void){ void *p; __asm__ volatile("movq %%gs:0,%0":"=r"(p)); return p; }
int f(void*a,int b,int c,void*td){struct S s={(long)a,(long)b,(long)c};if(!td)td=get_tp();*(long*)((char*)td+0x398)=0;int r=fn(td,&s);if(r)return -r;return *(int*)((char*)td+0x398);}
