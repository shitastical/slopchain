// FUN_00123222 @ 00123222
// undefined FUN_00123222()


void FUN_00123222(long param_1,undefined8 param_2)

{
  char cVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  code *pcVar5;
  
  if ((DAT_0018aa50 != '\0') && (DAT_0018aa58 != '\0')) {
    cVar1 = FUN_00123136(param_2);
    if (cVar1 != '\0') {
      uVar2 = FUN_0011e5a2(s_pssettings_play_mode_settings_fu_00188165);
      uVar3 = FUN_0011e5a2(&DAT_0018820b);
      uVar4 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Library_001854b3,
                           s_OptionMenuFactory_00188226);
      pcVar5 = (code *)FUN_0011e7be(DAT_0018a9c0,uVar4,s_BootAndAdd_00187032 + 7,5);
      if (pcVar5 != (code *)0x0) {
        if (param_1 == 0) {
          (*pcVar5)(uVar3,0,0,param_2);
        }
        else {
          (*pcVar5)(param_1,uVar3,0,0,param_2,uVar2);
        }
      }
    }
  }
                    /* WARNING: Could not recover jumptable at 0x00123301. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(DAT_0018ab68 + 8))(param_1,param_2);
  return;
}

