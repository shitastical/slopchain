"""Machine-generated exact clones from rapid.py clone --test --emit."""
CLONES = {
    0x117b89: (
        'alloc_header_body_clone',
        'extern void *(*alloc)(unsigned long);\nvoid **f(void) { void **p = alloc(0x10); *(unsigned *)(p + 1) = 0; *p = alloc(0xf0); return p; }',
        {1615512: 'alloc'},
        True,
    ),
    0x19513c: (
        'vector_push24_clone',
        'struct V { void *data; int count; };\nstruct E { char *s; void *p; int z; };\nextern void *(*realloc_ptr)(void *, unsigned long);\nextern unsigned long (*strlen_ptr)(const char *);\nextern void *(*alloc_ptr)(unsigned long);\nextern char *(*strcpy_ptr)(char *, const char *);\nstruct E *f(struct V *v, const char *s) {\n if (v->count % 10 == 0) v->data = realloc_ptr(v->data, (long)(v->count + 10) * 0x18);\n int idx = v->count; v->count = idx + 1;\n struct E *e = (struct E *)((char *)v->data + (long)idx * 0x18);\n e->z = 0; e->s = alloc_ptr(strlen_ptr(s) + 1);\n strcpy_ptr(e->s, s); e->p = alloc_ptr(0xa0); return e; }',
        {1665780: 'realloc_ptr', 1665716: 'alloc_ptr', 1665860: 'strlen_ptr', 1665684: 'strcpy_ptr'},
        False,
    ),
    0x1951c7: (
        'vector_push16_clone',
        'struct V { void *pad; void *data; int count; };\nstruct E { char *a; char *b; };\nextern void *(*realloc_ptr)(void *, unsigned long);\nextern unsigned long (*strlen_ptr)(const char *);\nextern void *(*alloc_ptr)(unsigned long);\nextern char *(*strcpy_ptr)(char *, const char *);\nvoid f(struct V *v, const char *s1, const char *s2) {\n if (v->count % 10 == 0) v->data = realloc_ptr(v->data, (long)(v->count + 10) << 4);\n int idx = v->count; v->count = idx + 1;\n struct E *e = (struct E *)((char *)v->data + (long)idx * 0x10);\n e->a = alloc_ptr(strlen_ptr(s1) + 1);\n e->b = alloc_ptr(strlen_ptr(s2) + 1);\n strcpy_ptr(e->a, s1); strcpy_ptr(e->b, s2); }',
        {1665780: 'realloc_ptr', 1665716: 'alloc_ptr', 1665860: 'strlen_ptr', 1665684: 'strcpy_ptr'},
        False,
    ),
}
