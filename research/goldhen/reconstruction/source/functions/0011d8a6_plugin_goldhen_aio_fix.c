/*
 * GoldHEN 2.4b18.14 reconstruction -- plugin_goldhen_aio_fix
 * address:    0x11d8a6
 * size:       81 bytes, 23 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   id_goldhen_aio_fix_plugin_settings_enabled
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// plugin_goldhen_aio_fix @ 0011d8a6
// undefined plugin_goldhen_aio_fix()


void plugin_goldhen_aio_fix(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  uint uVar1;
  
  uVar1 = sub_11b438(DAT_0018aa8c);
  if (uVar1 != DAT_0018aa8c) {
    DAT_0018aa8c = uVar1 != 0;
    overlay_uimanager_sce_vsh_shell_1272e0(s_id_goldhen_aio_fix_plugin_settin_001868a3);
  }
  sub_122ca8(param_1,param_2,param_3);
  return;
}

