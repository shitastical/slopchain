/* GoldHEN 2.4b18.14 kpayload @ 0x114e0a, 67 bytes, byte_append_forwarder.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern char *g;
extern int idx;
extern void h(long,char*,char*,int,int);
long f(unsigned char a,unsigned char b) { char t=b; h(idx,g+a+1,&t,1,1); return 1; }
