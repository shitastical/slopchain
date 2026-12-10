/* GoldHEN 2.4b18.14 kpayload @ 0x1280d4, 30 bytes, ror8.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
int f(unsigned char x, unsigned char n) { return (x >> (8 - n)) | (x << n); }
