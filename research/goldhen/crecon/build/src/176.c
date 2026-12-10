extern void **g;
extern void (*h)(void*,unsigned long);
void f(void *p) { h(*g,((unsigned long)p+0x3fff)&~0x3fffUL); }
