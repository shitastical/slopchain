extern void *slot;
extern char s1[], s2[], s3[];
extern void *alloc(void *, char *, char *);
extern void handler(void *, void *, void *, void *);
void f(void) {
 void *p = alloc(slot, s1, s2);
 if (!p) return;
 handler(slot, p, 0, s3);
}
