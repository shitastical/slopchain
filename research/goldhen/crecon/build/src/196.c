extern void (*h)(void*,int,int),(*g)(void*,void*,int);
void f(char *a,void *b,long c) { *(long*)(a+0x2e)=c; h(b,0xe,7); g(b,a+0x28,0xe); }
