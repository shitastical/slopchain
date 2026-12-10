/*
 * GoldHEN 2.4b18.14 reconstruction -- fps_goldhen_game_overlay
 * address:    0x11da24
 * size:       93 bytes, 25 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   id_goldhen_game_overlay_fps_enabled | id_goldhen_game_overlay_fps_visible
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// fps_goldhen_game_overlay @ 0011da24
// undefined fps_goldhen_game_overlay()


void fps_goldhen_game_overlay(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  uint uVar1;
  
  uVar1 = sub_11b292(DAT_0018aa65);
  if (uVar1 != DAT_0018aa65) {
    DAT_0018aa65 = uVar1 != 0;
    overlay_uimanager_sce_vsh_shell_1272e0(s_id_goldhen_game_overlay_fps_enab_00186abe);
  }
  overlay_uimanager_sce_vsh_shell_1272e0(s_id_goldhen_game_overlay_fps_visi_00186ae2);
  sub_122ca8(param_1,param_2,param_3);
  return;
}

