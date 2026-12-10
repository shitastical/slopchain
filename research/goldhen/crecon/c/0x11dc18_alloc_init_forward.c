/* GoldHEN 2.4b18.14 kpayload @ 0x11dc18, 76 bytes, alloc_init_forward.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct obj { int kind; char pad[0xc]; char live; char pad2[7]; void *p18,*p20,*p28; };
extern void *malloc_(long);
extern void *g;
extern void *h(void*,void*,void*);
void *f(void*a,void*b,void*c,void*d) { struct obj *p=malloc_(0x30);
  p->kind=0; p->live=1; p->p18=c; p->p20=d; p->p28=b; return h(g,a,p); }
