/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_1381a0
 * address:    0x1381a0
 * size:       76 bytes, 31 instructions, 5 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_1381a0 @ 001381a0
// undefined overlay_sub_1381a0()


void overlay_sub_1381a0(undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4,
                 undefined8 param_5,undefined8 param_6)

{
  code *UNRECOVERED_JUMPTABLE_00;
  
  UNRECOVERED_JUMPTABLE_00 = (code *)overlay_sub_11e7be(param_1,param_2,param_4,2);
  if (UNRECOVERED_JUMPTABLE_00 == (code *)0x0) {
    return;
  }
  if (param_3 != 0) {
                    /* WARNING: Could not recover jumptable at 0x001381d7. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*UNRECOVERED_JUMPTABLE_00)(param_3,param_5,param_6);
    return;
  }
                    /* WARNING: Could not recover jumptable at 0x001381e4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*UNRECOVERED_JUMPTABLE_00)(param_5,param_6);
  return;
}

