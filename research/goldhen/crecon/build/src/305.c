struct N { char pad[0x10]; void *value; char gap[8]; int type; };
extern struct N *lookup(void *);
void *f(void *a) { struct N *n = lookup(a); if (n && n->type == 2) return n->value; return 0; }
