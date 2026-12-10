// FUN_00122dc2 @ 00122dc2
// undefined FUN_00122dc2()


void FUN_00122dc2(undefined8 param_1,undefined4 param_2,undefined8 param_3,undefined8 param_4,
                 undefined8 param_5,undefined8 param_6)

{
  undefined8 uVar1;
  long lVar2;
  
  uVar1 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)();
  lVar2 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._42_8_)
                    (uVar1,s_plusdestination__0018803d);
  if (lVar2 != 0) {
    param_1 = FUN_0011e5a2(s_pssettings_play_mode_settings_fu_0018804e);
  }
                    /* WARNING: Could not recover jumptable at 0x00122e27. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(DAT_0018aae8 + 8))(param_1,param_2,param_3,param_4,param_6);
  return;
}

