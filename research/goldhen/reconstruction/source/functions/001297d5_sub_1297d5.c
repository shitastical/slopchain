/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1297d5
 * address:    0x1297d5
 * size:       25 bytes, 8 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1297d5 @ 001297d5
// undefined sub_1297d5()


void sub_1297d5(long param_1,long param_2)

{
  ulong uVar1;
  
  uVar1 = param_2 + *(long *)(param_1 + 8);
  *(ulong *)(param_1 + 8) = uVar1;
  if (*(ulong *)(param_1 + 0x10) <= uVar1) {
    *(ulong *)(param_1 + 8) = *(ulong *)(param_1 + 0x10) - 1;
  }
  return;
}

