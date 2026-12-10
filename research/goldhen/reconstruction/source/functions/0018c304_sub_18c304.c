/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_18c304
 * address:    0x18c304
 * size:       99 bytes, 30 instructions, 10 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_18c304 @ 0018c304
// undefined sub_18c304()


undefined8 sub_18c304(long param_1,int param_2,long param_3,int param_4)

{
  int iVar1;
  
  if (0 < param_4) {
    param_3 = param_3 + 0x270;
    iVar1 = 0;
    do {
      if ((param_2 != iVar1) && (*(long *)(param_3 + -0x250) != 0)) {
        if ((*(ulong *)(param_3 + -0x268) <= *(ulong *)(param_1 + 8)) &&
           (*(ulong *)(param_1 + 8) + *(long *)(param_1 + 0x20) <=
            *(long *)(param_3 + -0x250) + *(ulong *)(param_3 + -0x268))) {
          return 1;
        }
      }
      iVar1 = iVar1 + 1;
      param_3 = param_3 + 0x38;
    } while (param_4 != iVar1);
  }
  return 0;
}

