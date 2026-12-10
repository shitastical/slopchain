/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12bf4b
 * address:    0x12bf4b
 * size:       230 bytes, 57 instructions, 16 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12bf4b @ 0012bf4b
// undefined sub_12bf4b()


undefined1  [16]
sub_12bf4b(undefined8 *param_1,undefined4 param_2,ulong param_3,undefined8 param_4)

{
  undefined1 auVar1 [16];
  long lVar2;
  undefined8 uVar3;
  undefined1 auVar4 [16];
  
  if (param_1 == (undefined8 *)0x0) {
    auVar1._8_8_ = 0;
    auVar1._0_8_ = param_3;
    return auVar1 << 0x40;
  }
  if ((param_1[0xd] == 0) && (*(int *)((long)param_1 + 0x14) == 0)) {
    if (param_1[5] == 0) {
      param_1[5] = sub_12a4ae;
    }
    if (param_1[6] == 0) {
      param_1[6] = &LAB_0012a4bf;
    }
    if (param_1[7] == 0) {
      param_1[7] = &LAB_0012a4cc;
    }
    *param_1 = 0;
    param_1[1] = 0;
    *(undefined4 *)(param_1 + 2) = 0;
    *(undefined4 *)((long)param_1 + 0x1c) = 0;
    lVar2 = (*(code *)param_1[5])(param_1[8],1,0x98);
    param_1[0xd] = lVar2;
    if (lVar2 != 0) {
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(lVar2,0,0x98);
      lVar2 = param_1[0xd];
      *(undefined4 *)(lVar2 + 0x18) = 1;
      *(undefined4 *)(lVar2 + 0x38) = 4;
      *(undefined4 *)(lVar2 + 0x58) = 4;
      *(undefined4 *)(lVar2 + 0x60) = param_2;
      *(undefined8 *)(lVar2 + 100) = 0;
      uVar3 = 1;
      *(undefined4 *)((long)param_1 + 0x14) = 1;
      goto LAB_0012c02c;
    }
    *(undefined4 *)((long)param_1 + 0x1c) = 0x10;
  }
  else {
    *(undefined4 *)((long)param_1 + 0x1c) = 0x18;
  }
  uVar3 = 0;
LAB_0012c02c:
  auVar4._8_8_ = param_4;
  auVar4._0_8_ = uVar3;
  return auVar4;
}

