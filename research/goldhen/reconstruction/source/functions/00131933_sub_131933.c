/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_131933
 * address:    0x131933
 * size:       268 bytes, 72 instructions, 21 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_131933 @ 00131933
// undefined sub_131933()


undefined1  [16]
sub_131933(undefined8 *param_1,undefined8 param_2,ulong param_3,undefined8 param_4)

{
  ulong uVar1;
  undefined1 auVar2 [16];
  long lVar3;
  undefined8 uVar4;
  uint uVar5;
  undefined1 auVar6 [16];
  
  if (param_1 == (undefined8 *)0x0) {
    auVar2._8_8_ = 0;
    auVar2._0_8_ = param_3;
    return auVar2 << 0x40;
  }
  if ((((param_1[0xd] == 0) && (param_1[10] != 0)) && (*(int *)((long)param_1 + 0x14) == 0)) &&
     (((((uint)param_3 >> 0xf & 1) == 0 || (param_1[9] != 0)) &&
      ((uVar1 = param_1[4], uVar1 == 0 || ((uVar1 - 1 & uVar1) == 0)))))) {
    if (param_1[5] == 0) {
      param_1[5] = sub_12a4ae;
    }
    if (param_1[6] == 0) {
      param_1[6] = &LAB_0012a4bf;
    }
    if (param_1[7] == 0) {
      param_1[7] = &LAB_0012a4cc;
    }
    *param_1 = param_2;
    param_1[1] = 0;
    *(undefined4 *)(param_1 + 2) = 0;
    lVar3 = (*(code *)param_1[5])(param_1[8],1,0x98);
    param_1[0xd] = lVar3;
    if (lVar3 != 0) {
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(lVar3,0,0x98);
      lVar3 = param_1[0xd];
      uVar5 = (uint)(param_3 >> 0xe) & 1;
      *(undefined4 *)(lVar3 + 0x18) = 1;
      *(undefined4 *)(lVar3 + 0x38) = 4;
      *(undefined4 *)(lVar3 + 0x58) = 4;
      *(uint *)(lVar3 + 100) = uVar5;
      *(uint *)(lVar3 + 0x68) = uVar5;
      *(undefined8 *)((long)param_1 + 0x14) = 0x100000002;
      uVar4 = 1;
      goto LAB_00131a3a;
    }
    *(undefined4 *)((long)param_1 + 0x1c) = 0x10;
  }
  else {
    *(undefined4 *)((long)param_1 + 0x1c) = 0x18;
  }
  uVar4 = 0;
LAB_00131a3a:
  auVar6._8_8_ = param_4;
  auVar6._0_8_ = uVar4;
  return auVar6;
}

