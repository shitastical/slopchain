/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11d276
 * address:    0x11d276
 * size:       38 bytes, 12 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11d276 @ 0011d276
// undefined sub_11d276()


void sub_11d276(undefined8 *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined8 uVar1;
  
  uVar1 = uifont_ctor(param_2,param_3,param_4);
  overlay_sub_138305(*param_1,s_UIFont_00188a1b + 2,uVar1);
  return;
}

