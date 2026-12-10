extern void *(*alloc)(unsigned long, int);
char *f(char *src, unsigned long max) {
 char *r = alloc(max + 1, 1);
 if (!r) return 0;
 unsigned long i;
 __asm__("" : "=r"(i) : "0"(0UL));
 while (i != max) {
  char c = src[i];
  if (!c) break;
  r[i] = c;
  i++;
 }
 return r;
}
