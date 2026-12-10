/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12be1d
 * address:    0x12be1d
 * size:       139 bytes, 47 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12be1d @ 0012be1d
// undefined sub_12be1d()


undefined8 sub_12be1d(long param_1,long param_2,uint param_3)

{
  ulong uVar1;
  uint uVar2;
  ulong uVar3;
  undefined1 auStack_1038 [4104];
  
  uVar2 = 0x1000;
  if (param_3 < 0x1001) {
    uVar2 = param_3;
  }
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(auStack_1038,0,uVar2);
  while( true ) {
    if (param_3 == 0) {
      return 1;
    }
    uVar2 = 0x1000;
    if (param_3 < 0x1001) {
      uVar2 = param_3;
    }
    uVar3 = (ulong)uVar2;
    uVar1 = (**(code **)(param_1 + 0x50))
                      (*(undefined8 *)(param_1 + 0x60),param_2,auStack_1038,uVar3);
    if (uVar3 != uVar1) break;
    param_2 = param_2 + uVar3;
    param_3 = param_3 - uVar2;
  }
  *(undefined4 *)(param_1 + 0x1c) = 0x13;
  return 0;
}

