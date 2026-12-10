/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11d3b0
 * address:    0x11d3b0
 * size:       131 bytes, 31 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11d3b0 @ 0011d3b0
// undefined sub_11d3b0()


void sub_11d3b0(ulong param_1,undefined4 param_2,undefined8 *param_3)

{
  float fVar1;
  
  *(float *)(param_3 + 3) = (float)param_1;
  *(undefined4 *)((long)param_3 + 0x1c) = param_2;
  if (*(int *)((long)param_3 + 0x24) == 2) {
    fVar1 = (float)get_width();
  }
  else {
    if (*(int *)((long)param_3 + 0x24) != 1) goto LAB_0011d406;
    fVar1 = (float)get_width();
    fVar1 = fVar1 * DAT_001866c8;
  }
  param_1 = (ulong)(uint)((float)param_1 - fVar1);
LAB_0011d406:
  overlay_sub_1385c9(param_1,*param_3,&DAT_0018591e);
  overlay_sub_1385c9(param_2,*param_3,&DAT_00185576);
  return;
}

