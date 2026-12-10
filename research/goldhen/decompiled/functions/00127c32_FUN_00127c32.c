// FUN_00127c32 @ 00127c32
// undefined FUN_00127c32()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_00127c32(undefined8 param_1,undefined8 param_2,char param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  long lVar4;
  undefined1 local_70 [80];
  
  if (param_3 != '\0') {
    FUN_0011b1fb(3,local_70);
  }
  iVar1 = (*ram0x0018a8b8)(param_1,0,0x1ff);
  if (-1 < iVar1) {
    iVar2 = (*ram0x0018a8b8)(param_2,0x202,0x1ff);
    if (-1 < iVar2) {
      lVar4 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0xffff);
      while (iVar3 = (*ram0x0018a8b0)(iVar1,lVar4,0xffff), iVar3 != 0) {
        (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._78_8_)(iVar2,lVar4);
      }
      if (lVar4 != 0) {
        (*ram0x0018a690)(lVar4);
      }
      (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._70_8_)(iVar1);
      (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._70_8_)(iVar2);
      if (param_3 == '\0') {
        return 1;
      }
      FUN_0011b1fb(8,local_70);
      return 1;
    }
    (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._70_8_)(iVar1);
  }
  if (param_3 != '\0') {
    FUN_0011b1fb(8,local_70);
  }
  return 0;
}

