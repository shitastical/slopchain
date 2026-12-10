/* GoldHEN 2.4b18.14 kpayload @ 0x1173bc, 59 bytes, init_big_then_use_by_value.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct big { unsigned long v[4]; };
extern void init(struct big *, const char *);
extern unsigned char use(int, struct big);
int f(const char *s) { struct big b; init(&b, s); return use(1, b); }
