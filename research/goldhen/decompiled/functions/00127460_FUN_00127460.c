// FUN_00127460 @ 00127460
// undefined FUN_00127460()


undefined8 FUN_00127460(undefined8 param_1,undefined *param_2)

{
  undefined8 uVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 in_R11;
  
  uVar1 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,s_UIManager_00187768);
  lVar2 = FUN_0011e84e(uVar1,s_Instance_0018703d);
  if (lVar2 != 0) {
    if (param_2 == (undefined *)0x0) {
      param_2 = &DAT_00188e82;
    }
    uVar3 = FUN_0011e5a2(param_2);
    uVar1 = FUN_00138fb3(DAT_0018a9c0,uVar1,lVar2,s_InsertMenuItem_00187781,param_1,uVar3);
    return uVar1;
  }
  return in_R11;
}

