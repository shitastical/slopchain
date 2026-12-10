// FUN_0011e8a0 @ 0011e8a0
// undefined FUN_0011e8a0()


void FUN_0011e8a0(undefined8 param_1,undefined4 param_2)

{
  undefined8 uVar1;
  undefined8 uVar2;
  code *UNRECOVERED_JUMPTABLE;
  
  uVar1 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,s_BootHelper_00187027);
  uVar2 = FUN_0011e5a2(param_1);
  UNRECOVERED_JUMPTABLE = (code *)FUN_0011e7be(DAT_0018a9c0,uVar1,s_BootAndAdd_00187032,3);
  if (UNRECOVERED_JUMPTABLE != (code *)0x0) {
                    /* WARNING: Could not recover jumptable at 0x0011e906. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*UNRECOVERED_JUMPTABLE)(uVar2,param_2,0);
    return;
  }
  return;
}

