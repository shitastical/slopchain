/* GoldHEN 2.4b18.14 kpayload @ 0x101a7a, 16 bytes, tail_pair_args.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
typedef unsigned long long u64;
extern long g(u64,u64,u64);
long f(u64 h,u64*p){return g(h,p[0],p[1]);}
