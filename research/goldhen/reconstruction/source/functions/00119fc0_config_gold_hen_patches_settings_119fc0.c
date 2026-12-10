/*
 * GoldHEN 2.4b18.14 reconstruction -- config_gold_hen_patches_settings_119fc0
 * address:    0x119fc0
 * size:       127 bytes, 36 instructions, 5 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('/user/data/GoldHEN/patches/settings/' is referenced only from this function)
 * evidence:   /user/data/GoldHEN/patches/settings/ | /user/data/GoldHEN/patches/settings/%s.txt
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// config_gold_hen_patches_settings_119fc0 @ 00119fc0
// undefined config_gold_hen_patches_settings_119fc0()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void config_gold_hen_patches_settings_119fc0(undefined8 param_1,int param_2)

{
  int iVar1;
  undefined1 local_119;
  undefined1 local_118 [256];
  
  mount_sub_127a03(s__user_data_GoldHEN_patches_setti_001857f3);
  (*ram0x0018a668)(local_118,0x100,s__user_data_GoldHEN_patches_setti_001857c8,param_1);
  if (param_2 == 1) {
    local_119 = 0x31;
    sub_127bea(local_118,&local_119,1);
  }
  else {
    iVar1 = config_sub_127b12(local_118);
    if (iVar1 != 0) {
      (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._46_8_)(local_118);
    }
  }
  return;
}

