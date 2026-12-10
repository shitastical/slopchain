struct item{int id;char p[4];void*ptr;char q[0x1c];int flag;};
extern char *base;
extern void (*memset_)(void*,int,long);
void f(unsigned i,void *p,int v) { struct item *x=(void*)(base+(long)i*0x30);
  memset_(x,0,0x30); x->id=v; x->ptr=p; x->flag=1; }
