/* GoldHEN 2.4b18.14 kpayload @ 0x117aa0, 72 bytes, linear_array_search_with_predicate.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct Item { void *p0; void *p8; };
struct Table { void *p0; struct Item *items; int count; };
extern int (*pred)(void *, void *);
struct Item *f(struct Table *t, void *key) {
 int i;
 for (i = 0; i < t->count; i++)
  if (!pred(t->items[i].p0, key))
   return &t->items[i];
 return 0;
}
