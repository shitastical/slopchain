/* GoldHEN 2.4b18.14 kpayload @ 0x11bc08, 34 bytes, djb2_hash_signed.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
unsigned long f(const signed char *s) {
 unsigned long h = 0x1505;
 if (!s) return h;
 for (;;) {
  unsigned int c = *s++;
  if (!c) break;
  h = h * 33 ^ c;
 }
 return h;
}
