/*
 * GoldHEN 2.4b18.14 reconstruction -- gold_hen_game_stats
 * address:    0x11a7dc
 * size:       148 bytes, 41 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   GoldHEN Game Stats | Time_Played | Game_Starts
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// gold_hen_game_stats @ 0011a7dc
// undefined gold_hen_game_stats()


void gold_hen_game_stats(undefined8 *param_1)

{
  int iVar1;
  undefined8 uVar2;
  undefined1 auStack_118 [256];
  
  if (param_1[3] != 0) {
    config_ini(param_1[3],auStack_118);
    iVar1 = config_sub_127b12(auStack_118);
    if (iVar1 == 0) {
      *param_1 = 0;
    }
    else {
      uVar2 = sub_117b89();
      zn4_mono6_invoke_ip10(uVar2,auStack_118);
      sub_118137(uVar2,s_GoldHEN_Game_Stats_001858fd,s_Time_Played_001858f1,param_1);
      sub_118137(uVar2,s_GoldHEN_Game_Stats_001858fd,s_Game_Starts_00185910,(long)param_1 + 4);
      sub_117bb9(uVar2);
    }
  }
  return;
}

