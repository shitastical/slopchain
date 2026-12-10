/* GoldHEN 2.4b18.14 kpayload @ 0x1385f1, 101 bytes, void_guard_chain_ptr.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *(*fn1)(void*,void*);
extern void *(*fn2)(void*);
extern void *(*fn3)(void*,void*);
extern void *g;
void f(void*a,void*b,void*c,void*d){
 if(!a)return;
 void*x=fn1(a,c); if(!x)return;
 void*y=fn2(x); if(!y)return;
 void*z=fn3(g,y); if(!z)return;
 if(b){((void(*)(void*,void*))z)(b,d);return;}
 ((void(*)(void*))z)(d);
}
