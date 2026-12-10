/* GoldHEN 2.4b18.14 kpayload @ 0x10fa4b, 25 bytes, pair.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct pair { unsigned long long a, b; };
struct pair f(void) { struct pair p = { 0x3d400000390ULL, 0x47400000454ULL }; return p; }
