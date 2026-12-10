/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_gold_hen_cheats_saved
 * address:    0x114866
 * size:       77 bytes, 18 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   /user/data/GoldHEN/cheats/saved | %s/%s.ini
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_gold_hen_cheats_saved @ 00114866
// undefined cheat_gold_hen_cheats_saved()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void cheat_gold_hen_cheats_saved(undefined8 param_1)

{
  undefined1 local_108 [256];
  
  eboot_bin(local_108);
  (*ram0x0018a668)(param_1,0x100,s__s__s_ini_00184fc6,s__user_data_GoldHEN_cheats_saved_00184f66,
                   local_108);
  return;
}

