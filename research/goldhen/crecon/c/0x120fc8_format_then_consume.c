/* GoldHEN 2.4b18.14 kpayload @ 0x120fc8, 54 bytes, format_then_consume.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int (*f1)(void *, int, void *, void *, char *);
extern void (*f2)(void *);
extern char str[];
extern char cb[];
void f(void *a) {
 void *buf;
 f1(&buf, 0, cb, a, str);
 f2(buf);
}
