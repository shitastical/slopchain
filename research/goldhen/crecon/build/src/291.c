extern int (*op)(const char *, int, int);
extern int (*cl)(int);
int f(const char *p) {
 int fd = op(p, 0, 0777);
 if (fd < 0) return 0;
 cl(fd);
 return 1;
}
