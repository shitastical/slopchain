/* GoldHEN 2.4b18.14 kpayload @ 0x127130, 65 bytes, alloc_and_dispatch.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *slot;
extern char s1[], s2[], s3[];
extern void *alloc(void *, char *, char *);
extern void handler(void *, void *, void *, void *);
void f(void) {
 void *p = alloc(slot, s1, s2);
 if (!p) return;
 handler(slot, p, 0, s3);
}
