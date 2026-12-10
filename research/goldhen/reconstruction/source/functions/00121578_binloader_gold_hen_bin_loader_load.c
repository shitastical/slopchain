/*
 * GoldHEN 2.4b18.14 reconstruction -- binloader_gold_hen_bin_loader_load
 * address:    0x121578
 * size:       102 bytes, 26 instructions, 7 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('GoldHEN_BinLoader_KEF' is referenced only from this function)
 * evidence:   GoldHEN_BinLoader_KEF | id_goldhen_toggle_binloader
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// binloader_gold_hen_bin_loader_load @ 00121578
// undefined binloader_gold_hen_bin_loader_load()


void binloader_gold_hen_bin_loader_load(char param_1)

{
  int iVar1;
  undefined8 uVar2;
  undefined8 local_10;
  
  iVar1 = (*(code *)s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._19_8_)
                    (&local_10,s_GoldHEN_BinLoader_KEF_00187cf9);
  if (iVar1 < 0) {
    DAT_0018aa48 = '\0';
    sysinfo_gold_hen_config_ini_patches_121f44();
    if (param_1 != '\0') {
      overlay_uimanager_sce_vsh_shell_1272e0(s_id_goldhen_toggle_binloader_00186bca);
    }
  }
  else {
    uVar2 = 1;
    if (DAT_0018aa48 == '\0') {
      uVar2 = 0x10;
    }
    (*(code *)s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._11_8_)(local_10,uVar2);
  }
  return;
}

