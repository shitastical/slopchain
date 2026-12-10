/* GoldHEN 2.4b18.14 kpayload @ 0x12779d, 54 bytes, indirect_out_int_size4.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int (*h)(char*,int*,long*,long,long);
extern char str[];
int f(void) { int x; long n=4; h(str,&x,&n,0,0); return x; }
