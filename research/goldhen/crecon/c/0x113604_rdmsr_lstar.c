/* GoldHEN 2.4b18.14 kpayload @ 0x113604, 28 bytes, rdmsr_lstar.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
unsigned long f(void) { unsigned lo, hi; __asm__ volatile("rdmsr" : "=a"(lo), "=d"(hi) : "c"(0xc0000082)); return (((unsigned long)hi << 32) | lo) - 0x1c0; }
