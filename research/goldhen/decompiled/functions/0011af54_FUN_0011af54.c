// FUN_0011af54 @ 0011af54
// undefined FUN_0011af54()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_0011af54(undefined8 param_1,char param_2)

{
  int iVar1;
  undefined8 local_10;
  
  local_10 = 0;
  if (param_2 == '\0') {
    local_10 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(6);
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_10,0,6);
    iVar1 = FUN_0011be38(ram0x0018a370,param_1,&local_10);
    if (iVar1 == 0) {
      return local_10;
    }
    (*ram0x0018a690)(local_10);
  }
  local_10 = FUN_0011aed8(param_1);
  FUN_0011bd1f(ram0x0018a370,param_1,local_10);
  return local_10;
}

