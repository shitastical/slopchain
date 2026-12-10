/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_gold_hen_update_cheats
 * address:    0x1142f6
 * size:       348 bytes, 57 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   /user/data/GoldHEN | /user/data/GoldHEN/UPDATE | /user/data/GoldHEN/cheats
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_gold_hen_update_cheats @ 001142f6
// undefined cheat_gold_hen_update_cheats()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] cheat_gold_hen_update_cheats(void)

{
  char *pcVar1;
  char *pcVar2;
  undefined8 in_RCX;
  undefined1 auVar3 [16];
  
  mount_sub_127a03(s__user_data_GoldHEN_00184d53);
  mount_sub_127a03(s__user_data_GoldHEN_UPDATE_00184d7d);
  mount_sub_127a03(s__user_data_GoldHEN_cheats_00184d97);
  mount_sub_127a03(s__user_data_GoldHEN_cheats_json_00184f0b);
  mount_sub_127a03(s__user_data_GoldHEN_cheats_shn_00184f2a);
  mount_sub_127a03(s__user_data_GoldHEN_cheats_mc4_00184f48);
  mount_sub_127a03(s__user_data_GoldHEN_cheats_saved_00184f66);
  s__text__ZN10LinkedListI11CheatOff_00189d46[2] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[3] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[4] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[5] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[6] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[7] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[8] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[9] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[10] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0xb] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0xc] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0xd] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0xe] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0xf] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x10] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x11] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x12] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x13] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x14] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x15] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x16] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x17] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x18] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x19] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x1a] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x1b] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x1c] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x1d] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x1e] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x1f] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x20] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x21] = '\0';
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x22] = -1;
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x23] = -1;
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x24] = -1;
  s__text__ZN10LinkedListI11CheatOff_00189d46[0x25] = -1;
  ram0x00189d70 = 0;
  s__text__ZN10LinkedListI9CheatItem_00189d73[0xd] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0xe] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0xf] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x10] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x15] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x16] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x17] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x18] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x19] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x1a] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x1b] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x1c] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x1d] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x1e] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x1f] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x20] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x21] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x22] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x23] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x24] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x25] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x26] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x27] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0x28] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[5] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[6] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[7] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[8] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[9] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[10] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0xb] = '\0';
  s__text__ZN10LinkedListI9CheatItem_00189d73[0xc] = '\0';
  pcVar2 = s__text__ZN10LinkedListI11CheatOff_00189d46 + 2;
  do {
    pcVar2[0x58] = '\0';
    pcVar2[0x59] = '\0';
    pcVar2[0x5a] = '\0';
    pcVar2[0x5b] = '\0';
    pcVar1 = pcVar2 + 0xa0;
    pcVar2[0xe0] = '\0';
    pcVar2[0xe1] = '\0';
    pcVar2[0xe2] = '\0';
    pcVar2[0xe3] = '\0';
    pcVar2[0xe4] = '\0';
    pcVar2[0xe5] = '\0';
    pcVar2[0xe6] = '\0';
    pcVar2[0xe7] = '\0';
    pcVar2[0xe8] = '\0';
    pcVar2[0xe9] = '\0';
    pcVar2[0xea] = '\0';
    pcVar2[0xeb] = '\0';
    pcVar2[0xec] = '\0';
    pcVar2[0xed] = '\0';
    pcVar2[0xee] = '\0';
    pcVar2[0xef] = '\0';
    pcVar2 = pcVar1;
  } while (pcVar1 != s__text__ZN4Mono12Set_PropertyIbEE_0018a22e + 0x1a);
  s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] = '\0';
  s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32] = '\0';
  s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x33] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x1f] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x20] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x21] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x22] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x23] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x24] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x25] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x26] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x17] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x18] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x19] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x1a] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x1b] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x1c] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x1d] = '\0';
  s__text__ZN10LinkedListI11CheatCre_00189d19[0x1e] = '\0';
  pcVar2 = s__text__ZN4Mono12Set_PropertyIbEE_0018a22e + 0x1a;
  if (s__text__ZN10LinkedListI11CheatCre_00189d19._15_8_ == 0) {
    pcVar2 = (char *)(*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._46_8_)
                               (s__text__ZN10LinkedListI11CheatCre_00189d19 + 0xf,0,&LAB_001173f8,0,
                                0);
  }
  auVar3._1_7_ = (undefined7)((ulong)pcVar2 >> 8);
  auVar3[0] = 1;
  auVar3._8_8_ = in_RCX;
  return auVar3;
}

