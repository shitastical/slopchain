/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1306e7
 * address:    0x1306e7
 * size:       270 bytes, 78 instructions, 10 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1306e7 @ 001306e7
// undefined sub_1306e7()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long sub_1306e7(long param_1,long param_2,long *param_3)

{
  long lVar1;
  int iVar2;
  long lVar3;
  ulong uVar4;
  long lVar5;
  long lVar6;
  long local_2100;
  long local_20f8;
  undefined4 local_20f0 [2096];
  
  uVar4 = 0;
  *param_3 = 0;
  local_20f0[0] = 0;
  lVar6 = 0;
  lVar3 = 0;
  do {
    lVar5 = lVar3;
    lVar3 = 0;
    local_2100 = param_2 - lVar6;
    lVar1 = *param_3;
    local_20f8 = uVar4 - lVar1;
    if (lVar5 != 0) {
      lVar3 = lVar5 + lVar1;
    }
    iVar2 = sub_12ed1b(local_20f0,param_1 + lVar6,&local_2100,lVar5,lVar3,&local_20f8);
    if ((iVar2 < 0) || (iVar2 == 1)) break;
    lVar6 = lVar6 + local_2100;
    *param_3 = *param_3 + local_20f8;
    if (iVar2 == 0) {
      return lVar5;
    }
    uVar4 = uVar4 * 2;
    if (uVar4 < 0x80) {
      uVar4 = 0x80;
    }
    lVar3 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._19_8_)
                      (lVar5,uVar4,local_20f8,lVar1);
  } while (lVar3 != 0);
  (*ram0x0018a690)(lVar5);
  *param_3 = 0;
  return 0;
}

