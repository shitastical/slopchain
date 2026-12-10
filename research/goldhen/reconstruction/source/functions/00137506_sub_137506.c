/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_137506
 * address:    0x137506
 * size:       216 bytes, 65 instructions, 10 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_137506 @ 00137506
// undefined sub_137506()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long sub_137506(long param_1,long param_2,long param_3)

{
  undefined4 uVar1;
  int iVar2;
  long lVar3;
  long lVar4;
  
  lVar4 = -1;
  if ((param_1 != 0) && ((param_2 != 0 || (param_3 == 0)))) {
    lVar4 = 0;
    if (param_2 != 0 || param_3 != 0) {
      uVar1 = *(undefined4 *)(param_1 + 0x10);
      lVar4 = -0x15;
      lVar3 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)(uVar1,0x20);
      if (lVar3 != 0) {
        *(undefined4 *)(param_1 + 0x14) = 1;
        lVar4 = sub_136cb4(param_1,lVar3,uVar1,param_2,param_3);
        if (-1 < lVar4) {
          iVar2 = sub_12d402(param_1,lVar3,uVar1);
          lVar4 = (long)iVar2;
          if (-1 < iVar2) {
            lVar4 = sub_12ce8f(param_1,lVar3,uVar1);
          }
        }
        (*ram0x0018a690)(lVar3);
      }
    }
  }
  return lVar4;
}

