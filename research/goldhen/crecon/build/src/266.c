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
