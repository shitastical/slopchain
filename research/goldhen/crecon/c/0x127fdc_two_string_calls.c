/* GoldHEN 2.4b18.14 kpayload @ 0x127fdc, 60 bytes, two_string_calls.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern char s1[],s2[],s3[],s4[];
extern void h(void*,char*,char*);
void f(void *a) { h(a,s2,s1); h(a,s4,s3); }
