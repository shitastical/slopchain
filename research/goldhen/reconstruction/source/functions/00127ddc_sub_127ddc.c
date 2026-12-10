/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_127ddc
 * address:    0x127ddc
 * size:       91 bytes, 34 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_127ddc @ 00127ddc
// undefined sub_127ddc()


undefined1  [16] sub_127ddc(ulong param_1,undefined8 param_2,long param_3,undefined8 param_4)

{
  undefined8 uVar1;
  int iVar2;
  long lVar3;
  undefined8 uVar4;
  ulong uVar5;
  undefined1 auVar6 [16];
  
  lVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
  for (uVar5 = (param_3 - lVar3) + param_1;
      uVar1 = s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_, param_1 <= uVar5;
      uVar5 = uVar5 - 1) {
    uVar4 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
    iVar2 = (*(code *)uVar1)(uVar5,param_2,uVar4);
    if (iVar2 == 0) goto LAB_00127e2c;
  }
  uVar5 = 0;
LAB_00127e2c:
  auVar6._8_8_ = param_4;
  auVar6._0_8_ = uVar5;
  return auVar6;
}

