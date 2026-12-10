/* GoldHEN 2.4b18.14 kpayload @ 0x10c914, 25 bytes, pair.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct pair { unsigned long long a, b; };
struct pair f(void) { struct pair p = { 0x3d400000390ULL, 0x46c0000044cULL }; return p; }
