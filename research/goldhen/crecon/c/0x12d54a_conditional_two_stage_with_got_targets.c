/* GoldHEN 2.4b18.14 kpayload @ 0x12d54a, 68 bytes, conditional_two_stage_with_got_targets.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct sub { char pad[0x70]; void *p70; char pad2[8]; void *p80; };
struct obj { void *p0; char pad0[0xc]; unsigned mode;
 char pad1[0x38]; void *fn; char pad2[0x10]; struct sub *s; };
extern int (*const one)(void *);
extern void (*const two)(int, void *);
extern char cb[];
void f(struct obj *o) {
 struct sub *s = o->s;
 if ((o->fn != (void *)cb || !s->p80) && o->mode == 3 && s->p70)
  two(one(s->p70), *(void **)o);
}
