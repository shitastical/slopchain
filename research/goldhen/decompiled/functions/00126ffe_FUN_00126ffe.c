// FUN_00126ffe @ 00126ffe
// undefined FUN_00126ffe()


undefined1  [16] FUN_00126ffe(undefined8 param_1,undefined8 param_2)

{
  undefined8 in_RAX;
  undefined8 uVar1;
  undefined8 uVar2;
  undefined1 auVar3 [16];
  
  uVar1 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                       s_MessageElementData_00188ba9);
  auVar3._0_8_ = FUN_0011e56c(uVar1);
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(auVar3._0_8_);
  uVar2 = FUN_0011e5a2(param_1);
  FUN_001381ec(uVar1,auVar3._0_8_,s_Show_TitleId_00187d64 + 10,uVar2);
  uVar2 = FUN_0011e5a2(param_2);
  FUN_001381ec(uVar1,auVar3._0_8_,s_SecondTitle_00188771 + 6,uVar2);
  auVar3._8_8_ = in_RAX;
  return auVar3;
}

