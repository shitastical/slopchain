/* GoldHEN 2.4b18.14 kpayload @ 0x104a23, 70 bytes, payload_classify.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
int f(void *p, unsigned long n) {
 if (!p || n <= 4) return -1;
 unsigned int magic = *(unsigned int *)p;
 if (magic == 0x464c457fU) return 1;
 if (magic == 0xe5894855U) return 0;
 if (*(unsigned char *)p != 0xe9) return -1;
 int off = *(int *)((char *)p + 1) + 5;
 if (off < 0) return -1;
 return -(off > (int)n); }
