/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_138cfe
 * address:    0x138cfe
 * size:       99 bytes, 42 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_138cfe @ 00138cfe
// undefined sub_138cfe()


undefined8
sub_138cfe(undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4,
            undefined4 param_5,undefined8 param_6,undefined8 param_7)

{
  code *UNRECOVERED_JUMPTABLE_00;
  undefined8 uVar1;
  undefined8 in_R10;
  
  UNRECOVERED_JUMPTABLE_00 = (code *)overlay_sub_11e7be(param_1,param_2,param_4,3);
  if (UNRECOVERED_JUMPTABLE_00 == (code *)0x0) {
    return in_R10;
  }
  if (param_3 != 0) {
                    /* WARNING: Could not recover jumptable at 0x00138d44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    uVar1 = (*UNRECOVERED_JUMPTABLE_00)(param_3,param_5,param_6,param_7,in_R10);
    return uVar1;
  }
                    /* WARNING: Could not recover jumptable at 0x00138d56. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar1 = (*UNRECOVERED_JUMPTABLE_00)(param_5,param_6,param_7,in_R10);
  return uVar1;
}

