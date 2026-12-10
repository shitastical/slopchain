// FUN_00119fc0 @ 00119fc0
// undefined FUN_00119fc0()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_00119fc0(undefined8 param_1,int param_2)

{
  int iVar1;
  undefined1 local_119;
  undefined1 local_118 [256];
  
  FUN_00127a03(s__user_data_GoldHEN_patches_setti_001857f3);
  (*ram0x0018a668)(local_118,0x100,s__user_data_GoldHEN_patches_setti_001857c8,param_1);
  if (param_2 == 1) {
    local_119 = 0x31;
    FUN_00127bea(local_118,&local_119,1);
  }
  else {
    iVar1 = FUN_00127b12(local_118);
    if (iVar1 != 0) {
      (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._46_8_)(local_118);
    }
  }
  return;
}

