/* GoldHEN 2.4b18.14 kpayload @ 0x129794, 65 bytes, scan_string_skipping_predicate.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { char *data; unsigned long start; unsigned long len; };
extern int (*pred)(unsigned char);
char f(struct S *s, void *skip) {
 unsigned long i;
 for (i = s->start; i < s->len; i++) {
  if (!pred(s->data[i])) {
   if (!skip) return s->data[i];
   skip = 0;
  }
 }
 return 0;
}
