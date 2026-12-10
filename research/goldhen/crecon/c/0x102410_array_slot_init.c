/* GoldHEN 2.4b18.14 kpayload @ 0x102410, 62 bytes, array_slot_init.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct item{int id;char p[4];void*ptr;char q[0x1c];int flag;};
extern char *base;
extern void (*memset_)(void*,int,long);
void f(unsigned i,void *p,int v) { struct item *x=(void*)(base+(long)i*0x30);
  memset_(x,0,0x30); x->id=v; x->ptr=p; x->flag=1; }
