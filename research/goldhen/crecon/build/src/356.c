struct N { struct N *next; };
struct L { struct N *head; };
extern void *target(struct N *, struct L *, void *);
void *f(struct L *l, void *b) {
 if (!l) return 0; struct N *n = l->head;
 if (!n) return 0; n = n->next;
 if (!n) return 0; return target(n, l, b); }
