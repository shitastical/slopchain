extern int (*pred)(int);
char *f(char *s) {
 while (*s) {
  if (!pred(*s)) return s;
  s++;
 }
 return 0;
}
