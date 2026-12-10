/* GoldHEN 2.4b18.14 kpayload @ 0x128b78, 15 bytes, byte_mix.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
char f(char x) { return ((unsigned char)x >> 7) * 27 ^ (x + x); }
