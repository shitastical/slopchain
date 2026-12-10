/* GoldHEN 2.4b18.14 kpayload @ 0x1292f3, 31 bytes, get_value_if_type_2.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct N { char pad[0x10]; void *value; char gap[8]; int type; };
extern struct N *lookup(void *);
void *f(void *a) { struct N *n = lookup(a); if (n && n->type == 2) return n->value; return 0; }
