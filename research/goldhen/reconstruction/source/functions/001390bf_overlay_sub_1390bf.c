/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_1390bf
 * address:    0x1390bf
 * size:       64 bytes, 28 instructions, 5 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_1390bf @ 001390bf
// undefined overlay_sub_1390bf()


undefined8
overlay_sub_1390bf(undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4,
            undefined8 param_5,undefined8 param_6)

{
  code *UNRECOVERED_JUMPTABLE_00;
  undefined8 uVar1;
  undefined1 auVar2 [16];
  
  auVar2 = overlay_sub_11e7be(param_1,param_2,param_4,1);
  UNRECOVERED_JUMPTABLE_00 = auVar2._0_8_;
  if (UNRECOVERED_JUMPTABLE_00 == (code *)0x0) {
    return param_6;
  }
  if (param_3 != 0) {
                    /* WARNING: Could not recover jumptable at 0x001390ef. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    uVar1 = (*UNRECOVERED_JUMPTABLE_00)(param_3,param_5,auVar2._8_8_,param_6);
    return uVar1;
  }
                    /* WARNING: Could not recover jumptable at 0x001390f8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar1 = (*UNRECOVERED_JUMPTABLE_00)(param_5);
  return uVar1;
}

