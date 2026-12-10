extern int (*h)(char*,int*,long*,long,long);
extern char str[];
int f(void) { int x; long n=4; h(str,&x,&n,0,0); return x; }
