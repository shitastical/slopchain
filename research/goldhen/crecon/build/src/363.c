struct N { struct N *next; };
struct L { struct N *head; };
extern void target(struct N *, struct L *, void *, int);
void f(struct L *l, void *b, int x) {
 if (!l) return; struct N *n = l->head;
 if (!n) return; n = n->next;
 if (!n) return; target(n, l, b, x); }
