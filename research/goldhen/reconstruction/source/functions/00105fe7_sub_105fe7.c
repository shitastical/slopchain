/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_105fe7
 * address:    0x105fe7
 * size:       23 bytes, 9 instructions, 4 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_105fe7 @ 00105fe7
// undefined sub_105fe7()


void sub_105fe7(long param_1,long param_2,long param_3)

{
  long lVar1;
  
  for (lVar1 = 0; lVar1 != param_3; lVar1 = lVar1 + 1) {
    *(undefined1 *)(param_1 + lVar1) = *(undefined1 *)(param_2 + lVar1);
  }
  return;
}

