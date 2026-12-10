/* GoldHEN 2.4b18.14 kpayload @ 0x1292ba, 57 bytes, find_node_matching_predicate.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct N { struct N *next; void *key; };
struct S { void *a; void *b; struct N *head; };
extern int (*pred)(void *, void *);
struct N *f(struct S *p, void *key) {
 struct N *n;
 for (n = p->head; n; n = n->next)
  if (n->key && !pred(n->key, key)) return n;
 return 0;
}
