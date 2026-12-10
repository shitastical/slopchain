// FUN_0011b064 @ 0011b064
// undefined FUN_0011b064()


undefined4 FUN_0011b064(undefined8 param_1,undefined8 param_2,long param_3)

{
  char cVar1;
  undefined4 uVar2;
  undefined8 local_38;
  undefined8 local_30;
  
  uVar2 = (**(code **)(s__text__ZN4Mono12Set_PropertyIN5L_0018a318._80_8_ + 8))();
  if (param_3 != 0) {
    local_38 = 0;
    local_30 = 0;
    cVar1 = *(char *)(param_3 + (int)s__text__ZN4Mono12Set_PropertyIN5L_0018a318._76_4_);
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._6_8_)
              (&local_38,param_3 + (int)s__text__ZN4Mono12Set_PropertyIN5L_0018a318._72_4_,0x10);
    if (cVar1 == '\x12') {
      FUN_0011afdc();
    }
    else if ((cVar1 == '\x16') || (cVar1 == '\x03')) {
      FUN_0011af54(&local_38,1);
    }
  }
  return uVar2;
}

