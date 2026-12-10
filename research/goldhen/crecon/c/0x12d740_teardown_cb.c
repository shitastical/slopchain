/* GoldHEN 2.4b18.14 kpayload @ 0x12d740, 49 bytes, teardown_cb.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
int f(long a) { if (!a) return -2; void *p = *(void **)(a + 0x38); if (p) { (*(void (**)(long,void *))(a + 0x48))(*(long *)(a + 0x50),p); *(long *)(a + 0x38) = 0; } return 0; }
