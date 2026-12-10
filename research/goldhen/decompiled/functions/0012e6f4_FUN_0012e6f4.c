// FUN_0012e6f4 @ 0012e6f4
// undefined FUN_0012e6f4()


undefined8
FUN_0012e6f4(undefined8 param_1,undefined8 param_2,undefined8 *param_3,undefined4 param_4)

{
  int iVar1;
  undefined8 local_48 [2];
  undefined8 local_38;
  undefined4 local_30;
  
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_48,0,0x20);
  if (param_3 != (undefined8 *)0x0) {
    *param_3 = 0;
    local_30 = 1;
    iVar1 = FUN_0012e654(param_1,param_2,FUN_0012b847,local_48,param_4);
    if (iVar1 != 0) {
      *param_3 = local_48[0];
      return local_38;
    }
  }
  return 0;
}

