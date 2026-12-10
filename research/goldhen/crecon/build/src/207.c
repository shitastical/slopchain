extern void a(int *), b(int *), c(int *), d(int *), e(int *), f_(int *), g(int *), h(int *), i(void);
void f(void) {
 int x = 0;
 a(&x); b(&x); c(&x); d(&x); e(&x); f_(&x); g(&x); h(&x); i();
}
