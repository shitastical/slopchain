extern int (*len)(const char *);
void f(char *s, char c) {
 int i, j, n;
 n = len(s);
 for (i = 0, j = 0; i < n; i++)
  if (s[i] != c) s[j++] = s[i];
 s[j] = 0;
}
