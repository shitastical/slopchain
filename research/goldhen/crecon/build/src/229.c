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
