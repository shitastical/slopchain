/*
 * GoldHEN 2.4b18.14 reconstruction -- profile_dat
 * address:    0x120752
 * size:       203 bytes, 55 instructions, 10 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('file://%s.%s' is referenced only from this function)
 * evidence:   file://%s.%s | file://user/data/profile.dat
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// profile_dat @ 00120752
// undefined profile_dat()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void profile_dat(long param_1,long param_2)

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
      iVar2 = config_sub_127b12(local_228);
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

