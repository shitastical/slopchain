/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_138cbb
 * address:    0x138cbb
 * size:       67 bytes, 29 instructions, 5 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_138cbb @ 00138cbb
// undefined overlay_sub_138cbb()


undefined1  [16]
overlay_sub_138cbb(undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4,
            undefined8 param_5,ulong param_6)

{
  code *UNRECOVERED_JUMPTABLE_00;
  undefined1 auVar1 [16];
  
  UNRECOVERED_JUMPTABLE_00 = (code *)overlay_sub_11e7be(param_1,param_2,param_4,1);
  if (UNRECOVERED_JUMPTABLE_00 == (code *)0x0) {
    auVar1._8_8_ = 0;
    auVar1._0_8_ = param_6;
    return auVar1 << 0x40;
  }
  if (param_3 != 0) {
                    /* WARNING: Could not recover jumptable at 0x00138cec. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    auVar1 = (*UNRECOVERED_JUMPTABLE_00)(param_3,param_5);
    return auVar1;
  }
                    /* WARNING: Could not recover jumptable at 0x00138cf5. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  auVar1 = (*UNRECOVERED_JUMPTABLE_00)(param_5);
  return auVar1;
}

