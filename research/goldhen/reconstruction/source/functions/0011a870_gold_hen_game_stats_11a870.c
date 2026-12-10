/*
 * GoldHEN 2.4b18.14 reconstruction -- gold_hen_game_stats_11a870
 * address:    0x11a870
 * size:       202 bytes, 56 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   GoldHEN Game Stats | Time_Played | Game_Starts
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// gold_hen_game_stats_11a870 @ 0011a870
// undefined gold_hen_game_stats_11a870()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void gold_hen_game_stats_11a870(undefined4 *param_1)

{
  undefined8 uVar1;
  undefined1 auStack_158 [16];
  undefined1 local_148 [16];
  undefined1 local_138 [264];
  
  if (*(long *)(param_1 + 6) != 0) {
    config_ini(*(long *)(param_1 + 6),local_138);
    uVar1 = sub_117b89();
    (*ram0x0018a668)(auStack_158,0x10,&DAT_0018504e,*param_1);
    (*ram0x0018a668)(local_148,0x10,&DAT_0018504e,param_1[1]);
    sysinfo_sub_118046(uVar1,s_GoldHEN_Game_Stats_001858fd,s_Time_Played_001858f1,auStack_158);
    sysinfo_sub_118046(uVar1,s_GoldHEN_Game_Stats_001858fd,s_Game_Starts_00185910,local_148);
    zn4_mono6_invoke_ip10_117f4c(uVar1,local_138);
    sub_117bb9(uVar1);
  }
  return;
}

