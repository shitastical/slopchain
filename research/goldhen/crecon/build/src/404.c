extern void *(*alloc)(unsigned long);
void **f(void) { void **p = alloc(0x10); *(unsigned *)(p + 1) = 0; *p = alloc(0xf0); return p; }
