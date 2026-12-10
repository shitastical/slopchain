extern int (*pred)(int);
struct S { unsigned char *buf; unsigned long pos, len; };
void f(struct S *s) {
 for (;;) {
  if (!pred(s->buf[s->pos])) break;
  if (s->pos + 1 >= s->len) break;
  s->pos++;
 }
}
