struct node { struct node *next; char pad[0xa8]; int key; };
extern struct node *g;
struct node *f(int key) { struct node *p=g->next;
  while(p->key!=key){ p=p->next; if(!p) break; } return p; }
