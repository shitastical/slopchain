/* GoldHEN 2.4b18.14 kpayload @ 0x11b2dd, 59 bytes, zero_buffer_store_pointer_send.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void (*memsetp)(void *, int, unsigned long);
extern void send(int, void *);
void f(void *p) { void *b[1]; memsetp(b, 0, 8); b[0] = p; send(4, b); }
