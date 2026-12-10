/* GoldHEN 2.4b18.14 kpayload @ 0x117bb9, 128 bytes, nested_list_free.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void (*fn)(void*);
struct E { void *a; void *b; int n; int pad; };
struct O { void *base; int n; int pad; };
void f(struct O*p){
 for(int i=0;i<p->n;i++){
  struct E*n=(struct E*)((char*)p->base+i*0x18);
  for(int j=0;j<n->n;j++){
   void**q=(void**)((char*)n->b+j*0x10);
   fn(q[0]);fn(q[1]);
  }
  fn(n->b);fn(n->a);
 }
 fn(p->base);fn(p);
}
