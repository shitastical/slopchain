// FUN_00127b39 @ 00127b39
// undefined FUN_00127b39()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int FUN_00127b39(undefined8 param_1,long *param_2,long *param_3,int param_4)

{
  int iVar1;
  int iVar2;
  long lVar3;
  
  iVar1 = (*ram0x0018a8b8)(param_1,0,0x1ff);
  iVar2 = iVar1;
  if (-1 < iVar1) {
    iVar2 = (*ram0x0018a8c8)(iVar1,0,2);
    *param_3 = (long)iVar2;
    if ((long)iVar2 == 0) {
      iVar2 = -1;
    }
    else {
      iVar2 = (*ram0x0018a8c8)(iVar1,0,0);
      if (-1 < iVar2) {
        lVar3 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)
                          ((long)param_4 + *param_3);
        *param_2 = lVar3;
        if (((lVar3 != 0) && (iVar2 = (*ram0x0018a8b0)(iVar1,lVar3,*param_3), -1 < iVar2)) &&
           (iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._70_8_)(iVar1), -1 < iVar2
           )) {
          return iVar2;
        }
      }
    }
    if (iVar1 == 0) {
      return iVar2;
    }
  }
  (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._70_8_)(iVar1);
  return iVar2;
}

