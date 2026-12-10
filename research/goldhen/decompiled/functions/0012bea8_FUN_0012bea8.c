// FUN_0012bea8 @ 0012bea8
// undefined FUN_0012bea8()


undefined8 FUN_0012bea8(undefined8 param_1,long param_2,undefined8 param_3,undefined8 param_4)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  
  lVar2 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._43_8_)();
  if (param_2 < 0) {
    return 0;
  }
  if ((param_2 != lVar2) &&
     (iVar1 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._27_8_)(param_1,param_2,0),
     iVar1 != 0)) {
    return 0;
  }
                    /* WARNING: Could not recover jumptable at 0x0012bef1. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar3 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._48_8_)(param_3,1,param_4,param_1);
  return uVar3;
}

