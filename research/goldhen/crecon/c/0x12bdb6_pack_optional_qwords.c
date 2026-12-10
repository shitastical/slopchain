/* GoldHEN 2.4b18.14 kpayload @ 0x12bdb6, 80 bytes, pack_optional_qwords.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
int f(unsigned int *out, unsigned long long *a,
      unsigned long long *b, unsigned long long *c) {
 out[0] = 1;
 char *p = (char *)(out + 1);
 int len = 0;
 if (a) { *(unsigned long long *)p = *a; p += 8; len = 8; }
 if (b) { *(unsigned long long *)p = *b; p += 8; len += 8; }
 if (c) { *(unsigned long long *)p = *c; p += 8; len += 8; }
 *(char *)((char *)out + 2) = (char)len;
 *(char *)((char *)out + 3) = 0;
 return (int)(p - (char *)out); }
