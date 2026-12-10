extern void f1();
extern void f2();
extern char cb[];
extern char name[];
extern long g(long, const char *, void *, long, long, long);
void f(void) {
 f1();
 f2();
 g(0, name, cb, 0, 0, 20000);
}
