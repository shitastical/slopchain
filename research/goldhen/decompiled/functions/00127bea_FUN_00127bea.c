// FUN_00127bea @ 00127bea
// undefined FUN_00127bea()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool FUN_00127bea(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  int iVar1;
  
  iVar1 = (*ram0x0018a8b8)(param_1,0x202,0x1ff);
  if (-1 < iVar1) {
    (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._78_8_)(iVar1,param_2,param_3);
    (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._70_8_)(iVar1);
  }
  return -1 < iVar1;
}

