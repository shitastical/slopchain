/* GoldHEN 2.4b18.14 kpayload @ 0x138cbb, 67 bytes, lookup_dispatch_return_null.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *lookup(void*,void*,void*,long);
void *f(void*a,void*b,void*c,void*p4,void*d,void*p6){
 void*fn=lookup(a,b,p4,1);
 if(!fn)return 0;
 if(c)return ((void*(*)(void*,void*))fn)(c,d);
 return ((void*(*)(void*))fn)(d);
}
