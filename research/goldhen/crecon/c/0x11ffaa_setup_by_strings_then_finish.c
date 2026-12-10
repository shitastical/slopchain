/* GoldHEN 2.4b18.14 kpayload @ 0x11ffaa, 46 bytes, setup_by_strings_then_finish.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *open2(const char *, const char *);
extern void setup(void *);
extern void finish(void *, int);
extern const char s1[], s2[];
void f(void *a) { setup(open2(s2, s1)); finish(a, 0); }
