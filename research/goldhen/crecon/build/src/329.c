int f(long a) { if (!a) return -2; void *p = *(void **)(a + 0x38); if (p) { (*(void (**)(long,void *))(a + 0x48))(*(long *)(a + 0x50),p); *(long *)(a + 0x38) = 0; } return 0; }
