extern int h0(void), h1(void);
int f(int *p) { switch (*p) { case 0: return h0(); case 1: return h1(); default: return 0; } }
