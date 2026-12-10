/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1377f2
 * address:    0x1377f2
 * size:       303 bytes, 94 instructions, 27 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1377f2 @ 001377f2
// undefined sub_1377f2()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long sub_1377f2(long param_1,uint param_2,char param_3,undefined4 *param_4)

{
  int iVar1;
  long lVar2;
  
  *param_4 = 0;
  if (param_1 == 0) {
    *param_4 = 0xffffffed;
    return 0;
  }
  if ((int)param_2 < 0) {
    param_2 = 6;
  }
  else if (10 < (param_2 & 0xf)) {
    *param_4 = 0xfffffffb;
    return 0;
  }
  lVar2 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)(1,0x4e078);
  if (lVar2 == 0) {
    *param_4 = 0xffffffeb;
    return 0;
  }
  *(uint *)(lVar2 + 0x70) = param_2;
  if (param_3 == 'r') {
    iVar1 = sub_130d90(lVar2,param_1,0,param_2 | 0x800);
    if (iVar1 != 0) {
      return lVar2;
    }
LAB_001378b6:
    *param_4 = 0xffffffe2;
  }
  else {
    if (param_3 < 's') {
      if ((param_3 == 'a') || (param_3 == 'd')) {
        iVar1 = sub_130d90(lVar2,param_1,0,param_2 | 0x800);
        if (iVar1 != 0) {
          if ((param_3 != 'a') && (param_3 != 'd')) {
            return lVar2;
          }
          iVar1 = sub_131cc0(lVar2,0,0);
          if (iVar1 != 0) {
            return lVar2;
          }
          *param_4 = 0xffffffe0;
          sub_1309f9(lVar2);
          goto LAB_00137909;
        }
        goto LAB_001378b6;
      }
    }
    else if (param_3 == 'w') {
      iVar1 = sub_131b0a(lVar2,param_1,0x4000);
      if (iVar1 != 0) {
        return lVar2;
      }
      *param_4 = 0xffffffe1;
      goto LAB_00137909;
    }
    *param_4 = 0xfffffffc;
  }
LAB_00137909:
  (*ram0x0018a690)(lVar2);
  return 0;
}

