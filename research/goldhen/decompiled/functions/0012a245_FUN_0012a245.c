// FUN_0012a245 @ 0012a245
// undefined FUN_0012a245()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long FUN_0012a245(undefined8 param_1)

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
  lVar4 = FUN_0012a19c(lVar2,lVar5);
  if (lVar4 == 0) {
    (*ram0x0018a690)(lVar2);
  }
  return lVar4;
}

