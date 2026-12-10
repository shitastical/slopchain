extern void (*h)(void*,int,int),(*g)(void*,void*,int);
void f(char *a,void *b,int c) { *(int*)(a+0x37)=c-5-(int)b; h(b,5,7); g(b,a+0x36,5); }
