extern char flag1, flag2;
extern char dso[];
extern void init(void);
extern char cb[];
extern int (*reg)(void (*)(void *), void *, void *);
void f(void) {
 if (flag1) init();
 flag2 = 1;
 reg((void (*)(void *))cb, 0, dso);
}
