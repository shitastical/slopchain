/* GoldHEN 2.4b18.14 kpayload @ 0x1297ee, 46 bytes, advance_while_predicate_below_len.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int (*pred)(int);
struct S { unsigned char *buf; unsigned long pos, len; };
void f(struct S *s) {
 for (;;) {
  if (!pred(s->buf[s->pos])) break;
  if (s->pos + 1 >= s->len) break;
  s->pos++;
 }
}
