/* GoldHEN 2.4b18.14 kpayload @ 0x105f2a, 91 bytes, parse_fixed_decimal.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern const double c10;
extern const float f10;
float f(char *s) {
 float v = 0; int n = 0;
 for (int i = 0; i < 8; i++) {
  if (s[i] == '.') n = 7 - i;
  else v = v * c10 + (s[i] - '0');
 }
 while (n-- > 0) v /= f10;
 return v; }
