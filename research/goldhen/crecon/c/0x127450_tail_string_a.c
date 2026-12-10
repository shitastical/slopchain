/* GoldHEN 2.4b18.14 kpayload @ 0x127450, 16 bytes, tail_string_a.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern char str[];
extern long g(long,char *);
long f(long a) { return g(a,str); }
