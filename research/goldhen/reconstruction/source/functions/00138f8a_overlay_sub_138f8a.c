/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_138f8a
 * address:    0x138f8a
 * size:       41 bytes, 18 instructions, 5 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_138f8a @ 00138f8a
// undefined overlay_sub_138f8a()


undefined8 overlay_sub_138f8a(undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4)

{
  code *UNRECOVERED_JUMPTABLE_00;
  undefined8 uVar1;
  
  UNRECOVERED_JUMPTABLE_00 = (code *)overlay_sub_11e7be(param_1,param_2,param_4,0);
  if (UNRECOVERED_JUMPTABLE_00 == (code *)0x0) {
    return 0;
  }
  if (param_3 != 0) {
                    /* WARNING: Could not recover jumptable at 0x00138faa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    uVar1 = (*UNRECOVERED_JUMPTABLE_00)(param_3);
    return uVar1;
  }
                    /* WARNING: Could not recover jumptable at 0x00138fad. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar1 = (*UNRECOVERED_JUMPTABLE_00)();
  return uVar1;
}

