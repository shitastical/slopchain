extern void (*memsetp)(void *, int, unsigned long);
extern void send(int, void *);
void f(void *p) { void *b[1]; memsetp(b, 0, 8); b[0] = p; send(4, b); }
