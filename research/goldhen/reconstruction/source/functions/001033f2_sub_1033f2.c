/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1033f2
 * address:    0x1033f2
 * size:       110 bytes, 43 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1033f2 @ 001033f2
// undefined sub_1033f2()


undefined1  [16]
sub_1033f2(undefined8 param_1,undefined4 param_2,long *param_3,undefined8 param_4,
            undefined4 param_5,undefined8 param_6)

{
  long lVar1;
  undefined8 uVar2;
  undefined1 auVar3 [16];
  
  if (param_3 != (long *)0x0) {
    lVar1 = sub_113e99(param_5);
    uVar2 = 0xffffffff;
    if (lVar1 != 0) {
      sub_105c09(param_2,param_4,0,param_1);
      sub_10586a(param_2,lVar1,param_5,param_1);
      *param_3 = lVar1;
      uVar2 = 0;
    }
    auVar3._8_8_ = param_6;
    auVar3._0_8_ = uVar2;
    return auVar3;
  }
  return ZEXT816(0xffffffff);
}

