extern const double c10;
extern const float f10;
float f(char *s) {
 float v = 0; int n = 0;
 for (int i = 0; i < 8; i++) {
  if (s[i] == '.') n = 7 - i;
  else v = v * c10 + (s[i] - '0');
 }
 while (n-- > 0) v /= f10;
 return v; }
