// FUN_00125d52 @ 00125d52
// undefined FUN_00125d52()


void FUN_00125d52(long *param_1,long param_2)

{
  long lVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  code *UNRECOVERED_JUMPTABLE;
  
  if (param_1 == (long *)0x0) {
    return;
  }
  uVar2 = FUN_0011e5a2(&DAT_001887ec);
  if (((long *)*param_1 != (long *)0x0) && (lVar1 = *(long *)*param_1, lVar1 != 0)) {
    FUN_001381ec(lVar1,param_1,s_System_Text_00188dbc + 7,uVar2);
  }
  if (param_2 != 0) {
    uVar2 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,s_TopMenuPlugin_001887fe);
    uVar3 = FUN_0011e5a2(s_file____s_001887e2,s__user_data_cache0001_cache_dat_00187cca);
    UNRECOVERED_JUMPTABLE =
         (code *)FUN_0011e7be(DAT_0018a9c0,uVar2,s_SetImageForSystemArea_0018880c,5);
    if (UNRECOVERED_JUMPTABLE != (code *)0x0) {
                    /* WARNING: Could not recover jumptable at 0x00125e07. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (*UNRECOVERED_JUMPTABLE)(param_2,uVar3,0,0,0);
      return;
    }
  }
  return;
}

