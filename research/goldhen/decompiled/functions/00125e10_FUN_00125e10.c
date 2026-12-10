// FUN_00125e10 @ 00125e10
// undefined FUN_00125e10()


undefined8 FUN_00125e10(void)

{
  undefined8 uVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 in_RCX;
  
  uVar1 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,s_SystemAreaManager_00187046)
  ;
  lVar2 = FUN_0011e90e(uVar1,10);
  if (lVar2 != 0) {
    lVar2 = FUN_0013850a(lVar2,s_m_systemAreaPanel_00188822);
    if (lVar2 != 0) {
      FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,s_SystemAreaPanel_00188834);
      uVar1 = FUN_0013850a(lVar2,s_m_baseWidget_00188844);
      uVar3 = FUN_0011e562(DAT_0018a9b0,DAT_0018a958,s_Node_1_00188851);
      uVar4 = FUN_0011e5a2(s_m_psplusPanel_00188858);
      lVar2 = FUN_00138cbb(DAT_0018a9c0,uVar3,uVar1,s_FindChildByName_00188866,uVar4);
      if (lVar2 != 0) {
        uVar1 = FUN_0011e5a2(s_m_psplusLabel_00188876);
        uVar1 = FUN_00138cbb(DAT_0018a9c0,uVar3,lVar2,s_FindChildByName_00188866,uVar1);
        uVar4 = FUN_0011e5a2(s_m_psplusImage_00188884);
        uVar3 = FUN_00138cbb(DAT_0018a9c0,uVar3,lVar2,s_FindChildByName_00188866,uVar4);
        uVar1 = FUN_00125d52(uVar1,uVar3,in_RCX);
        return uVar1;
      }
    }
  }
  return in_RCX;
}

