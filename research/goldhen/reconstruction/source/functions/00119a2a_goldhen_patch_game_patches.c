/*
 * GoldHEN 2.4b18.14 reconstruction -- goldhen_patch_game_patches
 * address:    0x119a2a
 * size:       33 bytes, 8 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('id_goldhen_patch_game_not_found' is referenced only from this function)
 * evidence:   id_goldhen_patch_game_not_found | Patches not found for this TitleId/Version
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// goldhen_patch_game_patches @ 00119a2a
// undefined goldhen_patch_game_patches()


void goldhen_patch_game_patches(void)

{
  undefined8 uVar1;
  
  uVar1 = message_element_sce_vsh(s_id_goldhen_patch_game_not_found_00185743,
                       s_Patches_not_found_for_this_Title_00185718);
  sub_127450(uVar1);
  return;
}

