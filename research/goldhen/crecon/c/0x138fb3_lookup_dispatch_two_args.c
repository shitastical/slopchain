/* GoldHEN 2.4b18.14 kpayload @ 0x138fb3, 76 bytes, lookup_dispatch_two_args.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *lookup(void*,void*,void*,long);
void f(void*a,void*b,void*c,void*p4,void*p5,void*p6){
 void*fn=lookup(a,b,p4,2);
 if(!fn)return;
 if(c)((void(*)(void*,void*,void*))fn)(c,p5,p6);
 else ((void(*)(void*,void*))fn)(p5,p6);
}
