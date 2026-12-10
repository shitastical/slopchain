/*
 * GoldHEN 2.4b18.14 reconstruction -- config_ini
 * address:    0x11a7b6
 * size:       37 bytes, 8 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   %s/%s.ini
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// config_ini @ 0011a7b6
// undefined config_ini()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void config_ini(undefined8 param_1,undefined8 param_2)

{
                    /* WARNING: Could not recover jumptable at 0x0011a7d5. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*ram0x0018a668)(param_2,0x100,s__s__s_ini_00184fc6,s_D_user_data_GoldHEN_stats_001858d7 + 1,
                   param_1);
  return;
}

