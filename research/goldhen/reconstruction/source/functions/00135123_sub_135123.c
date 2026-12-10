/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_135123
 * address:    0x135123
 * size:       45 bytes, 14 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_135123 @ 00135123
// undefined sub_135123()


undefined8 sub_135123(long param_1,undefined8 param_2,long param_3)

{
  undefined8 uVar1;
  
  if (param_1 != 0) {
    if (((*(long *)(param_1 + 0x68) != 0) && (param_3 != 0)) && (*(long *)(param_1 + 0x48) != 0)) {
      uVar1 = sub_134c41();
      return uVar1;
    }
    *(undefined4 *)(param_1 + 0x1c) = 0x18;
  }
  return 0;
}

