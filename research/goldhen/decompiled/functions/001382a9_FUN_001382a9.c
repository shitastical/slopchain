// FUN_001382a9 @ 001382a9
// undefined FUN_001382a9()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_001382a9(long *param_1)

{
  long lVar1;
  code *UNRECOVERED_JUMPTABLE;
  undefined8 uVar2;
  
  if (param_1 == (long *)0x0) {
    return 0;
  }
  if (((long *)*param_1 != (long *)0x0) && (*(long *)*param_1 != 0)) {
    lVar1 = (*ram0x0018a4a0)();
    if (lVar1 != 0) {
      lVar1 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._33_8_)(lVar1);
      if (lVar1 != 0) {
        UNRECOVERED_JUMPTABLE =
             (code *)(*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._34_8_)
                               (DAT_0018a9d0,lVar1);
        if (UNRECOVERED_JUMPTABLE != (code *)0x0) {
                    /* WARNING: Could not recover jumptable at 0x001382f8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          uVar2 = (*UNRECOVERED_JUMPTABLE)(param_1);
          return uVar2;
        }
      }
    }
  }
  return 0;
}

