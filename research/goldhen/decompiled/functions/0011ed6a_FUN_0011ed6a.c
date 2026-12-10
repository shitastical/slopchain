// FUN_0011ed6a @ 0011ed6a
// undefined FUN_0011ed6a()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int FUN_0011ed6a(undefined8 param_1,undefined8 param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  
  iVar1 = (*(code *)s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734._12_8_)(2,param_1,param_2);
  if (iVar1 == 1) {
    return 0;
  }
  iVar1 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0._40_8_)
                    (s_resolver_001872ee,0x1000,0);
  if (iVar1 < 0) {
    iVar3 = iVar1;
    iVar1 = -1;
  }
  else {
    iVar2 = (*ram0x0018a730)(s_resolver_001872ee,iVar1,0);
    iVar3 = iVar2;
    if (-1 < iVar2) {
      iVar3 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0._56_8_)
                        (iVar2,param_1,param_2,0,0,0);
      if (((-1 < iVar3) &&
          (iVar3 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0._48_8_)(iVar2), -1 < iVar3)
          ) && (iVar3 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0._32_8_)(iVar1),
               -1 < iVar3)) {
        return 0;
      }
      goto LAB_0011ee17;
    }
  }
  iVar2 = -1;
LAB_0011ee17:
  (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0._48_8_)(iVar2);
  (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0._32_8_)(iVar1);
  return iVar3;
}

