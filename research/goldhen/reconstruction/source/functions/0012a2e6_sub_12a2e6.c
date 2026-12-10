/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12a2e6
 * address:    0x12a2e6
 * size:       61 bytes, 20 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12a2e6 @ 0012a2e6
// undefined sub_12a2e6()


undefined1  [16] sub_12a2e6(undefined8 *param_1)

{
  undefined8 in_RAX;
  undefined1 auVar1 [16];
  
  auVar1._0_8_ = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(param_1[1] + 1);
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(auVar1._0_8_,*param_1,param_1[1]);
  *(undefined1 *)(auVar1._0_8_ + param_1[1]) = 0;
  auVar1._8_8_ = in_RAX;
  return auVar1;
}

