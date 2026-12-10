// FUN_00126d3a @ 00126d3a
// undefined FUN_00126d3a()


undefined8
FUN_00126d3a(undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4,
            undefined8 param_5)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  
  uVar1 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                       s_LinkElementData_00188b6a);
  uVar2 = FUN_0011e56c(uVar1);
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(uVar2);
  uVar3 = FUN_0011e5a2(param_1);
  FUN_001381ec(uVar1,uVar2,s_Show_TitleId_00187d64 + 10,uVar3);
  uVar3 = FUN_0011e5a2(param_2);
  FUN_001381ec(uVar1,uVar2,s_SecondTitle_00188771 + 6,uVar3);
  if (param_3 != 0) {
    uVar3 = FUN_0011e5a2(param_3);
    FUN_001381ec(uVar1,uVar2,s_SecondTitle_00188771,uVar3);
  }
  uVar3 = FUN_0011e5a2(param_4);
  FUN_001381ec(uVar1,uVar2,s_InitIcon_001888e8 + 4,uVar3);
  uVar3 = FUN_0011e5a2(param_5);
  FUN_001381ec(uVar1,uVar2,s_DownloadFile_00188e31 + 8,uVar3);
  return uVar2;
}

