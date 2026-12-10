/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_gold_hen_auto_apply
 * address:    0x1154e0
 * size:       180 bytes, 49 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   GoldHEN Auto-Apply Cheats | CheatFile
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_gold_hen_auto_apply @ 001154e0
// undefined cheat_gold_hen_auto_apply()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void cheat_gold_hen_auto_apply(undefined8 param_1,undefined8 param_2,undefined4 param_3)

{
  undefined8 uVar1;
  undefined1 local_12a [2];
  undefined1 local_128 [256];
  
  cheat_gold_hen_cheats_saved(local_128);
  uVar1 = sub_117b89();
  zn4_mono6_invoke_ip10(uVar1,local_128);
  (*ram0x0018a668)(local_12a,2,&DAT_0018504e,param_3);
  sysinfo_sub_118046(uVar1,s_GoldHEN_Auto_Apply_Cheats_0018501d,s_CheatFile_00185013,param_1);
  sysinfo_sub_118046(uVar1,s_GoldHEN_Auto_Apply_Cheats_0018501d,param_2,local_12a);
  zn4_mono6_invoke_ip10_117f4c(uVar1,local_128);
  sub_117bb9(uVar1);
  return;
}

