/*
 * GoldHEN 2.4b18.14 reconstruction -- config_gold_hen_patches_settings
 * address:    0x119f32
 * size:       142 bytes, 34 instructions, 5 blocks
 * confidence: high (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   /user/data/GoldHEN/patches/settings/%s.txt
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// config_gold_hen_patches_settings @ 00119f32
// undefined config_gold_hen_patches_settings()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool config_gold_hen_patches_settings(undefined8 param_1)

{
  int iVar1;
  bool bVar2;
  char *local_118;
  long local_110;
  undefined1 local_108 [256];
  
  local_118 = (char *)0x0;
  local_110 = 0;
  (*ram0x0018a668)(local_108,0x100,s__user_data_GoldHEN_patches_setti_001857c8,param_1);
  (*ram0x0018a8d0)(local_108,0x1ff);
  iVar1 = cheat_sub_127b39(local_108,&local_118,&local_110,0);
  bVar2 = false;
  if (iVar1 == 0) {
    if (local_110 != 0) {
      bVar2 = *local_118 == '1';
    }
    (*ram0x0018a690)();
  }
  return bVar2;
}

