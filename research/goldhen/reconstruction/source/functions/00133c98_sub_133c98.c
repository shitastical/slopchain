/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_133c98
 * address:    0x133c98
 * size:       558 bytes, 142 instructions, 27 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_133c98 @ 00133c98
// undefined sub_133c98()


undefined8 sub_133c98(ulong *param_1)

{
  undefined8 *puVar1;
  undefined8 uVar2;
  undefined2 uVar3;
  int iVar4;
  ulong uVar5;
  long lVar6;
  ulong uVar7;
  ulong uVar8;
  bool bVar9;
  bool bVar10;
  undefined8 local_138;
  undefined8 local_130;
  undefined4 local_128;
  undefined4 local_120;
  undefined4 local_11c;
  undefined4 local_118;
  undefined4 local_114;
  ulong local_110;
  ulong local_108;
  
  if (param_1 == (ulong *)0x0) {
    return 0;
  }
  puVar1 = (undefined8 *)param_1[0xd];
  if ((puVar1 == (undefined8 *)0x0) || (*(int *)((long)param_1 + 0x14) != 2)) {
    *(undefined4 *)((long)param_1 + 0x1c) = 0x18;
    return 0;
  }
  if (*(int *)((long)puVar1 + 100) == 0) {
    if (0xffff < (uint)param_1[2]) goto LAB_00133cea;
    uVar8 = *param_1 + 0x16 + puVar1[1];
    bVar9 = uVar8 < 0xffffffff;
    bVar10 = uVar8 == 0xffffffff;
  }
  else {
    bVar9 = (ulong)puVar1[1] < 0xfffffffe;
    bVar10 = puVar1[1] == 0xfffffffe;
  }
  if (!bVar9 && !bVar10) {
LAB_00133cea:
    *(undefined4 *)((long)param_1 + 0x1c) = 2;
    return 0;
  }
  if ((int)param_1[2] == 0) {
    uVar7 = 0;
    uVar8 = 0;
  }
  else {
    uVar8 = *param_1;
    uVar7 = puVar1[1];
    uVar2 = *puVar1;
    param_1[1] = uVar8;
    uVar5 = (*(code *)param_1[10])(param_1[0xc],uVar8,uVar2,uVar7);
    if (uVar5 != uVar7) goto LAB_00133d3e;
    *param_1 = *param_1 + uVar7;
  }
  if (*(int *)((long)puVar1 + 100) != 0) {
    uVar5 = *param_1;
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_138,0,0x100);
    local_11c = 0;
    local_138 = 0x2c06064b50;
    local_114 = 0;
    local_130 = 0x2d031e00000000;
    local_120 = (undefined4)param_1[2];
    local_118 = local_120;
    local_110 = uVar7;
    local_108 = uVar8;
    lVar6 = (*(code *)param_1[10])(param_1[0xc],*param_1,&local_138,0x38);
    if (lVar6 != 0x38) goto LAB_00133d3e;
    *param_1 = *param_1 + 0x38;
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_138,0,0x100);
    local_138 = CONCAT44(local_138._4_4_,0x7064b50);
    local_128 = 1;
    local_130 = uVar5;
    lVar6 = (*(code *)param_1[10])(param_1[0xc],*param_1,&local_138,0x14);
    if (lVar6 != 0x14) goto LAB_00133d3e;
    *param_1 = *param_1 + 0x14;
  }
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_138,0,0x100);
  local_138 = CONCAT44(local_138._4_4_,0x6054b50);
  uVar3 = (undefined2)(uint)param_1[2];
  if (0xffff < (uint)param_1[2]) {
    uVar3 = 0xffff;
  }
  if (0xffffffff < uVar7) {
    uVar7 = 0xffffffff;
  }
  if (0xffffffff < uVar8) {
    uVar8 = 0xffffffff;
  }
  local_130 = CONCAT44((int)uVar7,CONCAT22(uVar3,uVar3));
  local_128 = (undefined4)uVar8;
  lVar6 = (*(code *)param_1[10])(param_1[0xc],*param_1,&local_138,0x16);
  if (lVar6 == 0x16) {
    if ((puVar1[0xe] != 0) &&
       (iVar4 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._8_8_)(), iVar4 == -1)) {
      *(undefined4 *)((long)param_1 + 0x1c) = 0x15;
      return 0;
    }
    *param_1 = *param_1 + 0x16;
    *(undefined4 *)((long)param_1 + 0x14) = 3;
    return 1;
  }
LAB_00133d3e:
  *(undefined4 *)((long)param_1 + 0x1c) = 0x13;
  return 0;
}

