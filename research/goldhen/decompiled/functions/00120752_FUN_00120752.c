// FUN_00120752 @ 00120752
// undefined FUN_00120752()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_00120752(long param_1,long param_2)

{
  bool bVar1;
  int iVar2;
  undefined1 local_228 [512];
  
  if (param_1 == 0) {
    return;
  }
  if (param_2 != 0) {
    bVar1 = false;
    while( true ) {
      (*ram0x0018a668)(local_228,0x200,s_file____s__s_00187866 + 7,param_1);
      iVar2 = FUN_00127b12(local_228);
      if (iVar2 != 0) break;
      if (bVar1) {
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._14_8_)
                  (param_2,s_file___user_data_profile_dat_00187873);
        return;
      }
      bVar1 = true;
    }
    (*ram0x0018a668)(param_2,0x200,s_file____s__s_00187866,param_1);
  }
  return;
}

