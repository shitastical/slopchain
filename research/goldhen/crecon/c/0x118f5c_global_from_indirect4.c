/* GoldHEN 2.4b18.14 kpayload @ 0x118f5c, 38 bytes, global_from_indirect4.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int (*h)(char*,long,long,long);
extern int flag;
extern char str[];
int f(void) { return flag=h(str,2,2,0); }
