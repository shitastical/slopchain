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
