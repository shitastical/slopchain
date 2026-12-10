/* GoldHEN 2.4b18.14 kpayload @ 0x11a93a, 30 bytes, bool_from_indirect3.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int (*h)(void*,char*,long);
extern char str[];
_Bool f(void *a) { return h(a,str,3)!=0; }
