// FUN_0012807e @ 0012807e
// undefined FUN_0012807e()


bool FUN_0012807e(long param_1,long param_2)

{
  int iVar1;
  ulong uVar2;
  ulong uVar3;
  
  if (param_1 == 0) {
    return false;
  }
  if (param_2 != 0) {
    uVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)();
    uVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
    if (uVar3 <= uVar2) {
      iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                        (param_1 + (uVar2 - uVar3),param_2,uVar3);
      return iVar1 == 0;
    }
  }
  return false;
}

