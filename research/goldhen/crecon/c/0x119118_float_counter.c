/* GoldHEN 2.4b18.14 kpayload @ 0x119118, 40 bytes, float_counter.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern float c1,c2;
float f(int *p,char b) { float v = 0; if (b) { v = (float)*p * c1 + c2; (*p)++; } return v; }
