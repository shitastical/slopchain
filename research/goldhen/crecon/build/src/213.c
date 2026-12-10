extern int (*h)(void*,char*,long);
extern char str[];
_Bool f(void *a) { return h(a,str,3)!=0; }
