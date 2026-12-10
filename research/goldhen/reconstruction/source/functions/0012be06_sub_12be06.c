/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12be06
 * address:    0x12be06
 * size:       23 bytes, 10 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12be06 @ 0012be06
// undefined sub_12be06()


uint sub_12be06(uint *param_1)

{
  int iVar1;
  uint uVar2;
  
  uVar2 = 0;
  if (*(long *)(param_1 + 8) != 0) {
    iVar1 = (int)*(long *)(param_1 + 8);
    uVar2 = iVar1 - 1;
    uVar2 = uVar2 & iVar1 - (*param_1 & uVar2);
  }
  return uVar2;
}

