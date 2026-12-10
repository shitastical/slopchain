/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_13409e
 * address:    0x13409e
 * size:       510 bytes, 153 instructions, 40 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_13409e @ 0013409e
// undefined sub_13409e()


ulong sub_13409e(long param_1,char *param_2,long param_3,long param_4,long param_5,short param_6,
                  uint param_7,int *param_8)

{
  bool bVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  ulong uVar5;
  ulong uVar6;
  undefined1 local_120 [28];
  int local_104;
  undefined1 local_b0 [128];
  
  sub_1309e2(local_120);
  if ((int)param_7 < 0) {
    param_7 = 6;
  }
  if ((((param_1 == 0) || (param_2 == (char *)0x0)) || ((param_4 != 0 && (param_3 == 0)))) ||
     (((param_6 != 0 && (param_5 == 0)) || (10 < (param_7 & 0xf))))) {
    if (param_8 != (int *)0x0) {
      *param_8 = 0x18;
    }
  }
  else if (*param_2 == '/') {
    if (param_8 != (int *)0x0) {
      *param_8 = 0x19;
    }
  }
  else {
    iVar2 = sub_11c054(param_1,local_b0);
    if (iVar2 == 0) {
      uVar3 = sub_130b22(local_120,param_1,param_7 | 0x800,0,0);
      uVar6 = (ulong)uVar3;
      if (uVar3 != 0) {
        uVar5 = sub_131b76(local_120,param_1,param_7);
        bVar1 = false;
        if ((int)uVar5 == 0) {
          if (param_8 != (int *)0x0) {
            *param_8 = local_104;
          }
          sub_12b92b(local_120,0);
          return uVar5 & 0xffffffff;
        }
LAB_001341ee:
        uVar3 = sub_13263a(local_120,param_2,param_3,param_4,param_5,param_6,param_7,0,0,uVar5);
        iVar2 = local_104;
        uVar5 = (ulong)uVar3;
        iVar4 = sub_133c98(local_120);
        if ((iVar4 == 0) && (uVar5 = 0, iVar2 == 0)) {
          iVar2 = local_104;
        }
        iVar4 = sub_12bbc5(local_120,uVar5);
        if ((iVar4 == 0) && (uVar5 = 0, iVar2 == 0)) {
          iVar2 = local_104;
        }
        if (((int)uVar5 == 0) && (bVar1)) {
          (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._19_8_)(param_1);
        }
        if (param_8 == (int *)0x0) {
          return uVar5;
        }
        *param_8 = iVar2;
        return uVar5;
      }
    }
    else {
      uVar5 = sub_133f7a(local_120,param_1,0,param_7);
      bVar1 = true;
      uVar6 = uVar5 & 0xffffffff;
      if ((int)uVar5 != 0) goto LAB_001341ee;
    }
    if (param_8 != (int *)0x0) {
      *param_8 = local_104;
      return uVar6;
    }
  }
  return 0;
}

