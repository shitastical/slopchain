// FUN_0011b473 @ 0011b473
// undefined FUN_0011b473()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong FUN_0011b473(undefined8 param_1,long param_2,undefined8 *param_3)

{
  ulong uVar1;
  undefined1 local_470 [1024];
  undefined1 local_70 [64];
  undefined8 local_30;
  
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_470,0,0x448);
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._6_8_)(local_470,param_1,0x400);
  if (param_2 != 0) {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._6_8_)(local_70,param_2,0x40);
  }
  local_30 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x114);
  uVar1 = FUN_0011b214(7,local_470);
  if ((int)uVar1 == 0) {
    *param_3 = local_30;
  }
  else {
    *param_3 = 0;
    (*ram0x0018a690)();
    uVar1 = uVar1 & 0xffffffff;
  }
  return uVar1;
}

