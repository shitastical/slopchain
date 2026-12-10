/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12b8c7
 * address:    0x12b8c7
 * size:       100 bytes, 35 instructions, 8 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12b8c7 @ 0012b8c7
// undefined sub_12b8c7()


undefined1  [16]
sub_12b8c7(long param_1,long *param_2,ulong param_3,int param_4,undefined8 param_5)

{
  ulong uVar1;
  long lVar2;
  ulong uVar3;
  undefined8 uVar4;
  undefined1 auVar5 [16];
  
  uVar1 = param_2[2];
  uVar4 = 1;
  if (uVar1 < param_3) {
    uVar3 = param_3;
    if (param_4 != 0) {
      uVar3 = 1;
      if (uVar1 != 0) {
        uVar3 = uVar1;
      }
      for (; uVar3 < param_3; uVar3 = uVar3 * 2) {
      }
    }
    lVar2 = (**(code **)(param_1 + 0x38))
                      (*(undefined8 *)(param_1 + 0x40),*param_2,(int)param_2[3],uVar3);
    uVar4 = 0;
    if (lVar2 != 0) {
      *param_2 = lVar2;
      uVar4 = 1;
      param_2[2] = uVar3;
    }
  }
  auVar5._8_8_ = param_5;
  auVar5._0_8_ = uVar4;
  return auVar5;
}

