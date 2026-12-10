/* GoldHEN 2.4b18.14 kpayload @ 0x11908c, 98 bytes, conditional_pthread_create_for_monitor.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern unsigned long global1;
extern unsigned char inited;
extern unsigned char allow;
extern int (*attr_init)(long *);
extern int (*attr_setstack)(long *, unsigned long);
extern int (*pthread_create)(unsigned long *, const long *, void *(*)(void *), void *, const char *);
extern void *thread(void *) __attribute__((visibility("hidden")));
extern char name[];
void f(void) {
 long a;
 unsigned long t;
 global1 = 0;
 inited = 1;
 attr_init(&a);
 attr_setstack(&a, 0x80000);
 if (allow)
  pthread_create(&t, &a, thread, 0, name);
}
