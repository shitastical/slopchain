/* GoldHEN 2.4b18.14 kpayload @ 0x13835e, 62 bytes, lookup_dispatch_return_arg.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *lookup(void*,void*,void*,long);
void f(void*a,void*b,void*c,void*p4,int d,void*p6){
 void*fn=lookup(a,b,p4,1);
 if(!fn)return;
 if(c)((void(*)(void*,int))fn)(c,d);
 else ((void(*)(int))fn)(d);
}
