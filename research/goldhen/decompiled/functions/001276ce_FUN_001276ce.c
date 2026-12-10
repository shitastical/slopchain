// FUN_001276ce @ 001276ce
// undefined FUN_001276ce()


undefined8 FUN_001276ce(undefined8 param_1,undefined8 param_2,int param_3)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  
  uVar1 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                       s_TopLabelElementData_00188c60);
  uVar2 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                       s_MessageElementData_00188ba9 + 7);
  uVar1 = FUN_0011e56c(uVar1);
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(uVar1);
  uVar3 = FUN_0011e5a2(param_1);
  FUN_001381ec(uVar2,uVar1,s_Show_TitleId_00187d64 + 10,uVar3);
  uVar3 = FUN_0011e5a2(param_2);
  FUN_001381ec(uVar2,uVar1,s_SecondTitle_00188771 + 6,uVar3);
  if (-1 < param_3) {
    FUN_0013870b(uVar2,uVar1,s_Margin_00188c74,param_3);
  }
  return uVar1;
}

