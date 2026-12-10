/* GoldHEN 2.4b18.14 kpayload @ 0x1039d0, 31 bytes, node_list_find_key.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct node { struct node *next; char pad[0xa8]; int key; };
extern struct node *g;
struct node *f(int key) { struct node *p=g->next;
  while(p->key!=key){ p=p->next; if(!p) break; } return p; }
