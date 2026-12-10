/* GoldHEN 2.4b18.14 kpayload @ 0x114d8a, 63 bytes, rd_flag_global.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern unsigned char flag;
extern int idx;
extern void *ptr;
extern void rd(long,void*,void*,unsigned long,unsigned long);
int f(void) { char c=flag; rd(idx,ptr,&c,1,1); return 1; }
