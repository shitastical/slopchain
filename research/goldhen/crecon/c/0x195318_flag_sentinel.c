/* GoldHEN 2.4b18.14 kpayload @ 0x195318, 34 bytes, flag_sentinel.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern char g;
int f(int a) { if (g && a == -1) { g = 0; return 0x7fffffff; } return -1; }
