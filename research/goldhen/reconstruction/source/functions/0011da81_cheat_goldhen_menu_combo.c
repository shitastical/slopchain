/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_goldhen_menu_combo
 * address:    0x11da81
 * size:       79 bytes, 18 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   id_goldhen_cheat_menu_combo | id_goldhen_toggle_cheat_menu_game_options | id_goldhen_cheat_autoapply
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_goldhen_menu_combo @ 0011da81
// undefined cheat_goldhen_menu_combo()


void cheat_goldhen_menu_combo(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  overlay_uimanager_sce_vsh_shell_1272e0(s_id_goldhen_cheat_menu_combo_00186b06);
  overlay_uimanager_sce_vsh_shell_1272e0(s_id_goldhen_toggle_cheat_menu_gam_00186b22);
  overlay_uimanager_sce_vsh_shell_1272e0(s_id_goldhen_cheat_autoapply_00186b4c);
  sub_122ca8(param_1,param_2,param_3);
  return;
}

