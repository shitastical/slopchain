/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11be38
 * address:    0x11be38
 * size:       120 bytes, 45 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11be38 @ 0011be38
// undefined sub_11be38()


undefined1  [16]
sub_11be38(int *param_1,undefined8 param_2,undefined8 *param_3,undefined8 param_4)

{
  uint uVar1;
  undefined8 *puVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  ulong uVar5;
  long lVar6;
  int iVar7;
  undefined1 auVar8 [16];
  
  uVar1 = sub_11bc2a();
  iVar7 = 8;
  uVar5 = (ulong)uVar1;
  do {
    lVar6 = (long)(int)uVar5 * 0x18;
    puVar2 = (undefined8 *)(*(long *)(param_1 + 2) + lVar6);
    if (*(int *)(puVar2 + 1) == 1) {
      uVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)(*puVar2,param_2);
      if ((int)uVar3 == 0) {
        uVar4 = *(undefined8 *)(*(long *)(param_1 + 2) + 0x10 + lVar6);
        goto LAB_0011bea0;
      }
    }
    iVar7 = iVar7 + -1;
    uVar5 = (long)((int)uVar5 + 1) % (long)*param_1 & 0xffffffff;
  } while (iVar7 != 0);
  uVar4 = 0;
  uVar3 = 0xfffffffd;
LAB_0011bea0:
  *param_3 = uVar4;
  auVar8._8_8_ = param_4;
  auVar8._0_8_ = uVar3;
  return auVar8;
}

