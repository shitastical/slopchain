/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12e654
 * address:    0x12e654
 * size:       160 bytes, 55 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12e654 @ 0012e654
// undefined sub_12e654()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool sub_12e654(long param_1,long param_2,long param_3,undefined8 param_4,undefined4 param_5)

{
  int iVar1;
  long lVar2;
  bool bVar3;
  
  bVar3 = param_2 != 0 && param_1 == 0 || param_3 == 0;
  if (((param_2 == 0 || param_1 != 0) && param_3 != 0) &&
     (lVar2 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x4df78), lVar2 != 0)) {
    iVar1 = sub_12e478(lVar2,param_3,param_4,param_5);
    if (iVar1 == 0) {
      iVar1 = sub_12e454(lVar2,param_1,param_2,4);
      bVar3 = iVar1 == 1;
    }
    (*ram0x0018a690)(lVar2);
    return bVar3;
  }
  return false;
}

