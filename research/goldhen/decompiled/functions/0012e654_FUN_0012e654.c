// FUN_0012e654 @ 0012e654
// undefined FUN_0012e654()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool FUN_0012e654(long param_1,long param_2,long param_3,undefined8 param_4,undefined4 param_5)

{
  int iVar1;
  long lVar2;
  bool bVar3;
  
  bVar3 = param_2 != 0 && param_1 == 0 || param_3 == 0;
  if (((param_2 == 0 || param_1 != 0) && param_3 != 0) &&
     (lVar2 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x4df78), lVar2 != 0)) {
    iVar1 = FUN_0012e478(lVar2,param_3,param_4,param_5);
    if (iVar1 == 0) {
      iVar1 = FUN_0012e454(lVar2,param_1,param_2,4);
      bVar3 = iVar1 == 1;
    }
    (*ram0x0018a690)(lVar2);
    return bVar3;
  }
  return false;
}

