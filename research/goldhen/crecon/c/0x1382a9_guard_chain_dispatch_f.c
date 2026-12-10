/* GoldHEN 2.4b18.14 kpayload @ 0x1382a9, 92 bytes, guard_chain_dispatch_f.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *(*a)(void*), *(*b)(void*), *(*c)(void*,void*);
extern void *g;
float f(void*p){void*x;void*y;void*z;if(!p)return 0.0f;x=*(void**)p;if(!x)return 0;y=*(void**)x;if(!y)return 0;y=a(y);if(!y)return 0;z=b(y);if(!z)return 0;z=c(g,z);if(!z)return 0;return ((float(*)(void*))z)(p);}
