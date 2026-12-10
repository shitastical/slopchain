// FUN_00120eac @ 00120eac
// undefined FUN_00120eac()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_00120eac(undefined8 param_1)

{
  int iVar1;
  undefined8 uVar2;
  undefined4 local_a8;
  undefined4 local_a4;
  undefined4 local_a0;
  undefined1 local_9a [18];
  undefined1 local_88 [4];
  undefined4 local_84;
  undefined *local_80;
  undefined8 local_78;
  undefined8 local_68;
  undefined *local_60;
  undefined4 local_50;
  undefined *local_48;
  undefined4 local_20;
  
  local_a8 = 0xffffffff;
  local_a4 = 0;
  local_a0 = 0xffffffff;
  uVar2 = (*(code *)s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587._9_8_)();
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_9a,0,0x12);
  iVar1 = (*(code *)s__text__ZN12Game_Overlay16Update__0018a375._19_8_)(param_1,local_9a,&local_a8);
  if (iVar1 == 0) {
    iVar1 = (*(code *)s__text__ZN12Game_Overlay16Update__0018a375._11_8_)(local_9a,&local_a4);
    if (iVar1 == -0x7f5cfff2) {
      local_a4 = 0;
    }
    else if (iVar1 != 0) goto LAB_00120fa4;
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_88,0,0x70);
    local_84 = 5;
    local_80 = &DAT_00188e82;
    local_60 = &DAT_00188e82;
    local_48 = &DAT_00187306;
    local_50 = 0x10000;
    local_20 = local_a4;
    local_78 = param_1;
    local_68 = uVar2;
    iVar1 = (*ram0x0018a3a0)(local_88,&local_a0);
    if (iVar1 == 0) {
      iVar1 = (*(code *)s__text__ZN12Game_Overlay16Update__0018a375._35_8_)(local_a0);
      if (iVar1 == 0) goto LAB_00120fb2;
    }
  }
LAB_00120fa4:
  FUN_00120d42(iVar1,local_a0,uVar2);
LAB_00120fb2:
  (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._30_8_)(0);
  return 0;
}

