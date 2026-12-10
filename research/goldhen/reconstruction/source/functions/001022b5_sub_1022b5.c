/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1022b5
 * address:    0x1022b5
 * size:       35 bytes, 11 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1022b5 @ 001022b5
// undefined sub_1022b5()


undefined8 sub_1022b5(long param_1,undefined8 *param_2)

{
  undefined8 uVar1;
  
  if (param_1 != 0) {
    uVar1 = sub_103c33(param_1,*param_2,param_2[2],param_2[1],0,*(undefined4 *)(param_2 + 3));
    return uVar1;
  }
  return 0;
}

