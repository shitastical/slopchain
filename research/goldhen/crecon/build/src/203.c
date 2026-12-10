extern unsigned char gb;
extern long g(void);
long f(void) { gb = 0; return g(); }
