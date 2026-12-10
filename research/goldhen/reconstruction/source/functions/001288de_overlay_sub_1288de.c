/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_1288de
 * address:    0x1288de
 * size:       96 bytes, 27 instructions, 3 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_1288de @ 001288de
// undefined overlay_sub_1288de()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool overlay_sub_1288de(long param_1,undefined8 param_2)

{
  int iVar1;
  undefined8 uVar2;
  undefined8 local_20 [2];
  
  uVar2 = sub_11c085(0x18);
  sub_1288ac(uVar2);
  local_20[0] = uVar2;
  iVar1 = sub_11be38(*(undefined8 *)(param_1 + 8),param_2,local_20);
  if (iVar1 == 0) {
    (*ram0x0018a690)(local_20[0]);
  }
  return iVar1 == 0;
}

