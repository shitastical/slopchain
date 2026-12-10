/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_137659
 * address:    0x137659
 * size:       230 bytes, 77 instructions, 21 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_137659 @ 00137659
// undefined sub_137659()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16]
sub_137659(long param_1,long param_2,uint param_3,char param_4,undefined4 *param_5,
            undefined8 param_6)

{
  int iVar1;
  undefined4 uVar2;
  long lVar3;
  undefined1 auVar4 [16];
  
  lVar3 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)(1,0x4e078);
  if (lVar3 == 0) {
    *param_5 = 0xffffffeb;
    goto LAB_00137730;
  }
  if ((int)param_3 < 0) {
    param_3 = 6;
LAB_001376b0:
    *(uint *)(lVar3 + 0x70) = param_3;
    if ((param_1 == 0) || (param_2 == 0)) {
      if ((param_2 == 0 && param_1 == 0) && (param_4 == 'w')) {
        iVar1 = sub_131aff(lVar3,0,0x400);
        if (iVar1 != 0) goto LAB_001376fe;
        uVar2 = 0xffffffe1;
      }
      else {
        uVar2 = 0xfffffffc;
      }
    }
    else {
      uVar2 = 0xfffffffc;
      if (param_4 == 'r') {
        iVar1 = sub_130a72(lVar3,param_1,param_2,0);
        if (iVar1 != 0) {
LAB_001376fe:
          *param_5 = 0;
          goto LAB_00137730;
        }
        uVar2 = 0xffffffe2;
      }
    }
  }
  else {
    if ((param_3 & 0xf) < 0xb) goto LAB_001376b0;
    uVar2 = 0xfffffffb;
  }
  *param_5 = uVar2;
  (*ram0x0018a690)(lVar3);
  lVar3 = 0;
LAB_00137730:
  auVar4._8_8_ = param_6;
  auVar4._0_8_ = lVar3;
  return auVar4;
}

