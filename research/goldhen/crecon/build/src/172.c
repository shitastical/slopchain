unsigned long f(void) { unsigned lo, hi; __asm__ volatile("rdmsr" : "=a"(lo), "=d"(hi) : "c"(0xc0000082)); return (((unsigned long)hi << 32) | lo) - 0x1c0; }
