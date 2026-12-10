extern int (*f1)(void *, int, void *, void *, char *);
extern void (*f2)(void *);
extern char str[];
extern char cb[];
void f(void *a) {
 void *buf;
 f1(&buf, 0, cb, a, str);
 f2(buf);
}
