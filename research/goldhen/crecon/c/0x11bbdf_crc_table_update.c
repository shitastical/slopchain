/* GoldHEN 2.4b18.14 kpayload @ 0x11bbdf, 41 bytes, crc_table_update.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern unsigned long table[];
unsigned long f(const unsigned char *p, unsigned n) {
 unsigned long h = 0;
 for (unsigned i = 0; i < n; i++)
  h = table[(h ^ p[i]) & 0xff] ^ (h >> 8);
 return h;
}
