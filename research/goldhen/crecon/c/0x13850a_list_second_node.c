/* GoldHEN 2.4b18.14 kpayload @ 0x13850a, 42 bytes, list_second_node.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct N { struct N *next; };
struct L { struct N *head; };
extern void *target(struct N *, struct L *, void *);
void *f(struct L *l, void *b) {
 if (!l) return 0; struct N *n = l->head;
 if (!n) return 0; n = n->next;
 if (!n) return 0; return target(n, l, b); }
