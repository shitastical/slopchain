/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_139033
 * address:    0x139033
 * size:       101 bytes, 42 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_139033 @ 00139033
// undefined sub_139033()


undefined8
sub_139033(undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4,
            undefined8 param_5,undefined8 param_6,undefined4 param_7)

{
  code *UNRECOVERED_JUMPTABLE_00;
  undefined8 uVar1;
  undefined8 in_R10;
  
  UNRECOVERED_JUMPTABLE_00 = (code *)overlay_sub_11e7be(param_1,param_2,param_4,3);
  if (UNRECOVERED_JUMPTABLE_00 == (code *)0x0) {
    return in_R10;
  }
  if (param_3 != 0) {
                    /* WARNING: Could not recover jumptable at 0x0013907a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    uVar1 = (*UNRECOVERED_JUMPTABLE_00)(param_3,param_5,param_6,param_7,in_R10);
    return uVar1;
  }
                    /* WARNING: Could not recover jumptable at 0x0013908d. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar1 = (*UNRECOVERED_JUMPTABLE_00)(param_5,param_6,param_7,in_R10);
  return uVar1;
}

