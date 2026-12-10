/* GoldHEN 2.4b18.14 kpayload @ 0x121094, 80 bytes, lazy_thread_create_with_name.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern unsigned long arg;
extern unsigned char inited;
extern int (*pc)(unsigned long *, void *, void *(*)(void *), void *, const char *);
extern void *thread(void *) __attribute__((visibility("hidden")));
extern char name[];
void f(void) {
 unsigned long tid;
 if (inited) return;
 inited = 1;
 arg = 1UL << 32;
 pc(&tid, 0, thread, &arg, name);
}
