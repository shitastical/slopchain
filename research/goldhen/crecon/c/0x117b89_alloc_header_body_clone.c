/* GoldHEN 2.4b18.14 kpayload @ 0x117b89, 48 bytes, alloc_header_body_clone.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *(*alloc)(unsigned long);
void **f(void) { void **p = alloc(0x10); *(unsigned *)(p + 1) = 0; *p = alloc(0xf0); return p; }
