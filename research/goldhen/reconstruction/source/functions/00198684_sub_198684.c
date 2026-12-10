/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_198684
 * address:    0x198684
 * size:       59 bytes, 19 instructions, 4 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_198684 @ 00198684
// undefined sub_198684()


void sub_198684(long param_1)

{
  long lVar1;
  
  lVar1 = (*(code *)0xc0310c24648d4cd2)();
  if (param_1 != 0) {
    param_1 = param_1 + lVar1;
    do {
      lVar1 = lVar1 + 1;
    } while (param_1 != lVar1);
  }
  return;
}

