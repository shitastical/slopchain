/*
 * GoldHEN 2.4b18.14 reconstruction -- sce_conf
 * address:    0x105178
 * size:       347 bytes, 103 instructions, 20 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   SceSpZeroConf
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sce_conf @ 00105178
// undefined sce_conf()


undefined4 sce_conf(long param_1,long param_2)

{
  long lVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  ulong uVar5;
  long lVar6;
  
  if (((param_1 == 0) || (*(int *)(param_1 + 0xb0) == 0)) &&
     (param_1 = shellui_sub_103965(s_SceSpZeroConf_0019af60), param_1 == 0)) {
    return 1;
  }
  if (*(int *)(param_1 + 0xb0) == 0) {
    return 1;
  }
  if (param_2 == 0) {
    return 1;
  }
  lVar1 = *(long *)(param_1 + 0x10);
  if (lVar1 == 0) {
    return 1;
  }
  sub_113dbd(lVar1,0);
  iVar2 = sub_105922(param_2,0,0,lVar1);
  if (iVar2 < 0) {
    return 1;
  }
  uVar5 = sub_105c09(iVar2,0,2,lVar1);
  if (uVar5 != 0) {
    sub_105c09(iVar2,0,0,lVar1);
    lVar6 = sub_113e99(uVar5 & 0xffffffff);
    if (lVar6 != 0) {
      iVar3 = sub_10586a(iVar2,lVar6,uVar5 & 0xffffffff,lVar1);
      if (-1 < iVar3) {
        sub_10597e(iVar2,lVar1);
        iVar2 = sub_104a23(lVar6,uVar5);
        if (iVar2 == 0) {
          uVar4 = sub_104fc3(param_1,lVar6,uVar5);
        }
        else {
          uVar4 = 2;
          if (iVar2 == 1) {
            uVar4 = lib_sce_service_sprx(param_1,lVar6,0);
          }
        }
        sub_113eb1(lVar6);
        return uVar4;
      }
      goto LAB_001052a8;
    }
  }
  lVar6 = 0;
LAB_001052a8:
  sub_10597e(iVar2,lVar1);
  if (lVar6 != 0) {
    sub_113eb1(lVar6);
  }
  return 1;
}

