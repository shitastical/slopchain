// FUN_00100005 @ 00100005
// undefined FUN_00100005()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_00100005(long param_1,long param_2)

{
  undefined4 uVar1;
  int iVar2;
  long lVar3;
  undefined8 local_438;
  long local_430;
  undefined1 local_428 [1032];
  
  uVar1 = (*_DAT_0019c6c0)();
  local_438 = 0;
  if (*(long *)(param_2 + 8) != 0) {
    (*_DAT_0019c968)(local_428,0,0x400);
    (*_DAT_0019c8a8)(*(undefined8 *)(param_2 + 8),local_428,0x400,&local_438);
    lVar3 = (*_DAT_0019c950)(*(long *)(param_1 + 8) + 0x390);
    if (lVar3 != 0) {
      iVar2 = (*_DAT_0019c960)(*(long *)(param_1 + 8) + 0x390,&DAT_0019ab77,4);
      if (iVar2 != 0) {
        iVar2 = (*_DAT_0019c960)(local_428,s_sceSysmodulePreloadModuleForLibk_0019ab7c,0x25);
        if (iVar2 == 0) {
          local_430 = 0;
          FUN_0010434a(*(undefined8 *)(param_1 + 8),**(undefined8 **)(param_2 + 0x10),&local_430);
          if (local_430 != 0) {
            (*_DAT_0019c8a0)(&local_430,*(undefined8 *)(param_2 + 0x10),8);
          }
        }
        else {
          iVar2 = (*_DAT_0019c960)(local_428,s_GoldHENFakeSymbol_0019aba2,0x11);
          if (iVar2 == 0) {
            FUN_00104425(*(undefined8 *)(param_1 + 8),s__data_GoldHEN_plugins_goldhen_pr_0019abb4,1)
            ;
            if (_DAT_0019c628 != 0) {
              FUN_00104a69(*(undefined8 *)(param_1 + 8),&LAB_001950f4,(long)DAT_00196a90,0xfeb000000
                           ,s_ScePatchUpdate_0019abde);
            }
            if (_DAT_0019c62c != 0) {
              FUN_00104a69(*(undefined8 *)(param_1 + 8),0x193e48,(long)DAT_001950f0,0xfea000000,
                           s_SceGameUpdate_0019abed);
            }
            if (_DAT_0019c624 != 0) {
              FUN_00104425(*(undefined8 *)(param_1 + 8),s__data_GoldHEN_plugins_game_patch_0019abfb,
                           1);
            }
            if (_DAT_0019c620 != 0) {
              FUN_00104425(*(undefined8 *)(param_1 + 8),s__data_GoldHEN_plugins_aio_fix_50_0019ac20,
                           1);
            }
          }
        }
      }
    }
  }
  return uVar1;
}

