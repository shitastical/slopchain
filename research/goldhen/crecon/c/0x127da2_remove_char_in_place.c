/* GoldHEN 2.4b18.14 kpayload @ 0x127da2, 58 bytes, remove_char_in_place.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int (*len)(const char *);
void f(char *s, char c) {
 int i, j, n;
 n = len(s);
 for (i = 0, j = 0; i < n; i++)
  if (s[i] != c) s[j++] = s[i];
 s[j] = 0;
}
