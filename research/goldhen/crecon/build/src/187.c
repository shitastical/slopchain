extern void myinit(void *);
extern void (*myfini)(void *);
void f(void) { char b[256]; myinit(b); myfini(b); }
