/* GoldHEN 2.4b18.14 kpayload @ 0x1291e4, 39 bytes, find_first_rejected_char.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int (*pred)(int);
char *f(char *s) {
 while (*s) {
  if (!pred(*s)) return s;
  s++;
 }
 return 0;
}
