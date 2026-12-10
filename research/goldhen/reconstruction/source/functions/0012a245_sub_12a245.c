/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12a245
 * address:    0x12a245
 * size:       161 bytes, 47 instructions, 8 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12a245 @ 0012a245
// undefined sub_12a245()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long sub_12a245(undefined8 param_1)

{
  int iVar1;
  long lVar2;
  long lVar3;
  long lVar4;
  long lVar5;
  
  lVar4 = 1;
  lVar2 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(1);
  lVar5 = 0;
  while( true ) {
    iVar1 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._32_8_)(param_1);
    if (iVar1 != 0) break;
    if (lVar5 == lVar4) {
      lVar4 = lVar5 + 2;
      lVar2 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._19_8_)(lVar2,lVar4);
    }
    lVar3 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._48_8_)(lVar2 + lVar5,1,1,param_1)
    ;
    lVar5 = lVar5 + lVar3;
  }
  (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._40_8_)(param_1);
  lVar4 = cheat_sub_12a19c(lVar2,lVar5);
  if (lVar4 == 0) {
    (*ram0x0018a690)(lVar2);
  }
  return lVar4;
}

