extern int (*h)(char*,long,long,long);
extern int flag;
extern char str[];
int f(void) { return flag=h(str,2,2,0); }
