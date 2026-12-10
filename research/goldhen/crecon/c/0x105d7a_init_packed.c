/* GoldHEN 2.4b18.14 kpayload @ 0x105d7a, 32 bytes, init_packed.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { unsigned char a,b,c,d,e,f; void * volatile p; } __attribute__((packed));
void f(struct S *s, void *p) { volatile unsigned char *d = (volatile unsigned char *)s; d[0]=0xff; d[1]=0x25; d[2]=0; d[3]=0; d[4]=0; d[5]=0; s->p=p; }
