/* GoldHEN 2.4b18.14 kpayload @ 0x11d374, 30 bytes, tail_global_fields.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *gp; extern char str[];
extern long g(void *,void *,void *,char *);
long f(char *p) { return g(gp,*(void **)(p + 0x38),*(void **)p,str); }
