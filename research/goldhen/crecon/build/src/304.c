struct N { struct N *next; void *key; };
struct S { void *a; void *b; struct N *head; };
extern int (*pred)(void *, void *);
struct N *f(struct S *p, void *key) {
 struct N *n;
 for (n = p->head; n; n = n->next)
  if (n->key && !pred(n->key, key)) return n;
 return 0;
}
