/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_18c714
 * address:    0x18c714
 * size:       261 bytes, 74 instructions, 8 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_18c714 @ 0018c714
// undefined sub_18c714()


undefined8 sub_18c714(undefined8 param_1,undefined8 param_2,int param_3)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long lVar5;
  undefined4 local_3c [3];
  
  uVar4 = 0;
  iVar1 = sub_18c83c(param_1,0,0);
  if (iVar1 != -1) {
    lVar2 = sub_192df3(0,0x4000,3,2,iVar1,0);
    if (lVar2 != -1) {
      local_3c[0] = 0;
      lVar5 = (int)((*(ushort *)(lVar2 + 0x18) + 1) * 0x20) + lVar2;
      *(undefined2 *)(lVar5 + 0x3a) = 0;
      *(undefined4 *)(lVar5 + 0x3c) = 0;
      *(undefined8 *)(lVar5 + 0x28) = 0;
      uVar3 = sub_18c374(lVar5 + 0x40,*(undefined2 *)(lVar5 + 0x38),local_3c);
      if (param_3 == 0) {
        uVar4 = sub_18c474(param_2,iVar1,uVar3,local_3c[0],lVar5);
      }
      else {
        uVar4 = sub_18c6b4(uVar3,local_3c[0],lVar5);
      }
      (*(code *)0xd341c9894417740f)(uVar3);
      sub_192dff(lVar2,0x4000);
    }
    sub_18c848(iVar1);
  }
  return uVar4;
}

