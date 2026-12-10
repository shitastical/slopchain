/* GoldHEN 2.4b18.14 kpayload @ 0x11f08d, 77 bytes, lazy_thread_create_with_byte_argument.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern unsigned char inited;
extern void *(*alloc)(unsigned long);
extern int (*pc)(unsigned long *, void *, void *(*)(void *), void *, const char *);
extern void *thread(void *) __attribute__((visibility("hidden")));
extern char name[];
void f(unsigned char c) {
 unsigned long tid;
 if (inited) return;
 inited = 1;
 char *p = alloc(1);
 *p = c;
 pc(&tid, 0, thread, p, name);
}
