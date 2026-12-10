/* GoldHEN 2.4b18.14 kpayload @ 0x128357, 33 bytes, lookup_bool_or_null.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern char *lookup(char *, const char *);
extern const char s[];
char f(char *p) { if (!p) return 0; return lookup(p, s) != 0; }
