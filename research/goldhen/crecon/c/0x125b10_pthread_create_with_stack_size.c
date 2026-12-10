/* GoldHEN 2.4b18.14 kpayload @ 0x125b10, 71 bytes, pthread_create_with_stack_size.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
typedef long pthread_attr_t;
typedef unsigned long pthread_t;
extern int (*pthread_attr_init)(pthread_attr_t *);
extern int (*pthread_attr_setstacksize)(pthread_attr_t *, unsigned long);
extern int (*pthread_create)(pthread_t *, const pthread_attr_t *, void *(*)(void *), void *, const char *);
extern void *thread(void *) __attribute__((visibility("hidden")));
extern char name[];
void f(void) {
 pthread_attr_t a;
 pthread_t t;
 pthread_attr_init(&a);
 pthread_attr_setstacksize(&a, 0x80000);
 pthread_create(&t, &a, thread, 0, name);
}
