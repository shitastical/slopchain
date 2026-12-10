extern int fd;
extern void *buf;
extern int readfn(long, void *, unsigned char *, int, int);
int f(void) { unsigned char c = 0; if (readfn(fd, buf, &c, 1, 0)) c = 0; return c; }
