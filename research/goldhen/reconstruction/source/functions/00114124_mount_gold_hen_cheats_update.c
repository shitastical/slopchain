/*
 * GoldHEN 2.4b18.14 reconstruction -- mount_gold_hen_cheats_update
 * address:    0x114124
 * size:       466 bytes, 120 instructions, 25 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('/user/data/GoldHEN/tmp/cheats.zip' is referenced only from this function)
 * evidence:   /user/data/GoldHEN | /user/data/GoldHEN/tmp | /user/data/GoldHEN/cheats
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// mount_gold_hen_cheats_update @ 00114124
// undefined mount_gold_hen_cheats_update()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] mount_gold_hen_cheats_update(int *param_1)

{
  char cVar1;
  int iVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  char *pcVar5;
  code *pcVar6;
  char *pcVar7;
  bool bVar8;
  undefined1 auVar9 [16];
  undefined1 auStack_128 [256];
  
  uVar4 = s__text__ZN12Game_Overlay22Update__0018a4a6._18_8_;
  uVar3 = (*ram0x0018a468)();
  uVar4 = (*(code *)uVar4)(uVar3);
  if (((*param_1 == 0) && (iVar2 = cheat_gold_hen_git_cheats(), *param_1 == 0)) && (iVar2 != 1)) {
    if (iVar2 == 0) {
      pcVar7 = s_No_new_cheats_detected__00184ed8;
    }
    else {
      pcVar7 = s_Check_Internet_connection__00184ef0;
    }
    goto LAB_001142ce;
  }
  mount_sub_127a03(s__user_data_GoldHEN_00184d53);
  mount_sub_127a03(s__user_data_GoldHEN_tmp_00184d66);
  mount_sub_127a03(s__user_data_GoldHEN_UPDATE_00184d7d);
  mount_sub_127a03(s__user_data_GoldHEN_cheats_00184d97);
  (*ram0x0018a668)(auStack_128,0x100,s_Updating_cheats____00184db1);
  sub_11b1fb(4,auStack_128);
  iVar2 = *param_1;
  if (iVar2 == 0) {
    cVar1 = web_client_net_download(s_https___github_com_GoldHEN_GoldH_00184de6,
                         s__user_data_GoldHEN_tmp_cheats_zi_00184dc4);
    bVar8 = cVar1 == '\0';
LAB_00114225:
    if (!bVar8) goto LAB_00114227;
LAB_00114245:
    bVar8 = true;
  }
  else {
    if (iVar2 != 1) {
      if (iVar2 == 2) {
        pcVar7 = s__user_data_GoldHEN_UPDATE_cheats_00184e6e;
      }
      else {
        if (iVar2 != 3) goto LAB_00114227;
        pcVar7 = s__mnt_ext0_UPDATE_cheats_zip_00184e93;
      }
LAB_0011421e:
      iVar2 = mount_sub_127c32(pcVar7,s__user_data_GoldHEN_tmp_cheats_zi_00184dc4,1);
      bVar8 = iVar2 == 0;
      goto LAB_00114225;
    }
    iVar2 = mount_sub_127c32(s__mnt_usb0_UPDATE_cheats_zip_00184e36,
                         s__user_data_GoldHEN_tmp_cheats_zi_00184dc4,1);
    if (iVar2 == 0) {
      pcVar7 = s__mnt_usb1_UPDATE_cheats_zip_00184e52;
      goto LAB_0011421e;
    }
LAB_00114227:
    (*ram0x0018a7d0)();
    cVar1 = sub_11400e(s__user_data_GoldHEN_tmp_cheats_zi_00184dc4,
                         s__user_data_GoldHEN_cheats_00184d97,param_1[1] != 1);
    if (cVar1 == '\0') goto LAB_00114245;
    (*ram0x0018a7d0)();
    bVar8 = false;
  }
  (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._19_8_)
            (s__user_data_GoldHEN_tmp_cheats_zi_00184dc4);
  pcVar7 = s_Failed_to_update_Cheats__00184eaf;
  if (!bVar8) {
    pcVar7 = s_Cheats_updated__00184ec8;
  }
LAB_001142ce:
  pcVar6 = ram0x0018a668;
  (*ram0x0018a668)(auStack_128,0x100,pcVar7);
  sub_11b1fb(4,auStack_128);
  s__shstrtab_00189d09[7] = '\0';
  (*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._10_8_)(uVar4);
  (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._30_8_)(0);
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
  pcVar7 = s__text__ZN10LinkedListI11CheatOff_00189d46 + 2;
  do {
    pcVar7[0x58] = '\0';
    pcVar7[0x59] = '\0';
    pcVar7[0x5a] = '\0';
    pcVar7[0x5b] = '\0';
    pcVar5 = pcVar7 + 0xa0;
    pcVar7[0xe0] = '\0';
    pcVar7[0xe1] = '\0';
    pcVar7[0xe2] = '\0';
    pcVar7[0xe3] = '\0';
    pcVar7[0xe4] = '\0';
    pcVar7[0xe5] = '\0';
    pcVar7[0xe6] = '\0';
    pcVar7[0xe7] = '\0';
    pcVar7[0xe8] = '\0';
    pcVar7[0xe9] = '\0';
    pcVar7[0xea] = '\0';
    pcVar7[0xeb] = '\0';
    pcVar7[0xec] = '\0';
    pcVar7[0xed] = '\0';
    pcVar7[0xee] = '\0';
    pcVar7[0xef] = '\0';
    pcVar7 = pcVar5;
  } while (pcVar5 != s__text__ZN4Mono12Set_PropertyIbEE_0018a22e + 0x1a);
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
  pcVar7 = s__text__ZN4Mono12Set_PropertyIbEE_0018a22e + 0x1a;
  if (s__text__ZN10LinkedListI11CheatCre_00189d19._15_8_ == 0) {
    pcVar7 = (char *)(*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._46_8_)
                               (s__text__ZN10LinkedListI11CheatCre_00189d19 + 0xf,0,&LAB_001173f8,0,
                                0);
  }
  auVar9._1_7_ = (undefined7)((ulong)pcVar7 >> 8);
  auVar9[0] = 1;
  auVar9._8_8_ = pcVar6;
  return auVar9;
}

