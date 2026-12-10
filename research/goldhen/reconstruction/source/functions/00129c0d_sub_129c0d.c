/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_129c0d
 * address:    0x129c0d
 * size:       70 bytes, 23 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_129c0d @ 00129c0d
// undefined sub_129c0d()


undefined1  [16] sub_129c0d(long param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  long lVar1;
  undefined1 auVar2 [16];
  
  lVar1 = 0;
  if (param_1 != 0) {
    lVar1 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)
                      (*(long *)(param_1 + 8) + 1,1);
    sub_129be9(param_1,lVar1,*(undefined8 *)(param_1 + 8));
    *(undefined1 *)(lVar1 + *(long *)(param_1 + 8)) = 0;
  }
  auVar2._8_8_ = param_4;
  auVar2._0_8_ = lVar1;
  return auVar2;
}

