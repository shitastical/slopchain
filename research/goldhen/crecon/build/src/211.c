extern char flag;
extern void a(void);
extern void b(void);
extern void finish(void);
void f(void) { if (flag) a(); else b(); finish(); }
