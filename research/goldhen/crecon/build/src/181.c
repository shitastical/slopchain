extern void f1(char *);
extern int (*snprintf)(char *, unsigned long, const char *, ...);
extern char saved[], fmt[];
void f(char *out) {
 char buf[0x100];
 f1(buf);
 snprintf(out, 0x100, fmt, saved, buf);
}
