/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_105f0c
 * address:    0x105f0c
 * size:       30 bytes, 9 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_105f0c @ 00105f0c
// undefined sub_105f0c()


long sub_105f0c(long param_1)

{
  long lVar1;
  
  lVar1 = sub_105ed7(param_1,0x2f);
  if (lVar1 != 0) {
    param_1 = lVar1 + 1;
  }
  return param_1;
}

