// FUN_00126694 @ 00126694
// undefined FUN_00126694()


undefined8 FUN_00126694(undefined8 param_1)

{
  undefined8 uVar1;
  long lVar2;
  undefined8 uVar3;
  code *UNRECOVERED_JUMPTABLE;
  
  uVar1 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,s_UIManager_00187768);
  lVar2 = FUN_0011e84e(uVar1,s_Instance_0018703d);
  if (lVar2 != 0) {
    uVar3 = FUN_0011e5a2(param_1);
    UNRECOVERED_JUMPTABLE = (code *)FUN_0011e7be(DAT_0018a9c0,uVar1,s_GetElement_00188a41,1);
    if (UNRECOVERED_JUMPTABLE != (code *)0x0) {
                    /* WARNING: Could not recover jumptable at 0x0012670c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      uVar1 = (*UNRECOVERED_JUMPTABLE)(lVar2,uVar3);
      return uVar1;
    }
  }
  return 0;
}

