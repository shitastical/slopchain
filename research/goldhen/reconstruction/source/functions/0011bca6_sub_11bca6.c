/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11bca6
 * address:    0x11bca6
 * size:       121 bytes, 46 instructions, 10 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11bca6 @ 0011bca6
// undefined sub_11bca6()


undefined1  [16] sub_11bca6(int *param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  uint uVar1;
  int iVar2;
  undefined8 *puVar3;
  ulong uVar4;
  int iVar5;
  undefined1 auVar6 [16];
  
  if (param_1[1] < *param_1 / 2) {
    uVar1 = sub_11bc2a(param_1,param_2,(long)*param_1 % 2 & 0xffffffff);
    iVar5 = 8;
    uVar4 = (ulong)uVar1;
    do {
      puVar3 = (undefined8 *)((long)(int)uVar4 * 0x18 + *(long *)(param_1 + 2));
      iVar2 = *(int *)(puVar3 + 1);
      if ((iVar2 == 0) ||
         ((iVar2 == 1 &&
          (iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)(*puVar3,param_2),
          iVar2 == 0)))) goto LAB_0011bd14;
      iVar5 = iVar5 + -1;
      uVar4 = (long)((int)uVar4 + 1) % (long)*param_1 & 0xffffffff;
    } while (iVar5 != 0);
  }
  uVar4 = 0xfffffffe;
LAB_0011bd14:
  auVar6._8_8_ = param_4;
  auVar6._0_8_ = uVar4;
  return auVar6;
}

