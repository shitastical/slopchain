extern void *get(void);
extern char flag;
extern void *(*convert)(void *);
extern void finish(void *);
void f(void) { void *p = get(); if (!p || flag) return; finish(convert(p)); }
