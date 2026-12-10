/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_118dec
 * address:    0x118dec
 * size:       80 bytes, 32 instructions, 5 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_118dec @ 00118dec
// undefined overlay_sub_118dec()


undefined8
overlay_sub_118dec(int *param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
            undefined8 param_5,undefined4 param_6,undefined8 param_7)

{
  long lVar1;
  undefined8 uVar2;
  undefined8 in_R10;
  
  lVar1 = sub_11e806(param_2,param_3,param_4,param_5,param_6);
  if (lVar1 == 0) {
    return 0;
  }
  if (*param_1 == 1) {
    uVar2 = rel_118c68();
    return uVar2;
  }
  uVar2 = sub_118dd0(param_1,lVar1,param_7,in_R10);
  return uVar2;
}

