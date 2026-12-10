extern float default_val;
extern unsigned int mode;
extern float table[];
extern char str[];
extern float target(long, long *, char *);
float f(long *p) {
 float v = default_val; unsigned int m = mode;
 if (m - 2U < 4) v = table[m - 2U];
 if (p && *p) { long l = *(long *)*p;
  if (l) return target(l, p, str); }
 return v; }
