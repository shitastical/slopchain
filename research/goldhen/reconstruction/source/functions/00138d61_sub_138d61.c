/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_138d61
 * address:    0x138d61
 * size:       43 bytes, 18 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_138d61 @ 00138d61
// undefined sub_138d61()


undefined8 sub_138d61(undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4)

{
  code *UNRECOVERED_JUMPTABLE_00;
  undefined8 uVar1;
  
  UNRECOVERED_JUMPTABLE_00 = (code *)overlay_sub_11e7be(param_1,param_2,param_4,0);
  if (UNRECOVERED_JUMPTABLE_00 == (code *)0x0) {
    return 0;
  }
  if (param_3 != 0) {
                    /* WARNING: Could not recover jumptable at 0x00138d81. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    uVar1 = (*UNRECOVERED_JUMPTABLE_00)(param_3);
    return uVar1;
  }
                    /* WARNING: Could not recover jumptable at 0x00138d84. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar1 = (*UNRECOVERED_JUMPTABLE_00)();
  return uVar1;
}

