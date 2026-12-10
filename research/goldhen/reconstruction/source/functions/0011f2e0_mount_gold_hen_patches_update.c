/*
 * GoldHEN 2.4b18.14 reconstruction -- mount_gold_hen_patches_update
 * address:    0x11f2e0
 * size:       504 bytes, 132 instructions, 28 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('/user/data/GoldHEN/patches' is referenced only from this function)
 * evidence:   /user/data/GoldHEN | /user/data/GoldHEN/tmp | /user/data/GoldHEN/patches
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// mount_gold_hen_patches_update @ 0011f2e0
// undefined mount_gold_hen_patches_update()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 mount_gold_hen_patches_update(int *param_1)

{
  char cVar1;
  int iVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  code *pcVar5;
  char *pcVar6;
  undefined8 extraout_RDX;
  undefined1 *puVar7;
  long *plVar8;
  undefined8 in_R8;
  undefined8 in_R9;
  char *unaff_R12;
  long unaff_R13;
  bool bVar9;
  undefined1 *puVar10;
  undefined1 local_138 [264];
  
  uVar4 = s__text__ZN12Game_Overlay22Update__0018a4a6._18_8_;
  uVar3 = (*ram0x0018a468)();
  (*(code *)uVar4)(uVar3);
  puVar10 = local_138;
  if (((*param_1 == 0) && (iVar2 = update_gold_hen_git_patches(), *param_1 == 0)) && (iVar2 != 1)) {
    if (iVar2 == 0) {
      pcVar6 = s_No_new_patches_detected__001875c0;
    }
    else {
      pcVar6 = s_Check_Internet_connection__00184ef0;
    }
    goto LAB_0011f4b0;
  }
  mount_sub_127a03(s__user_data_GoldHEN_00184d53);
  mount_sub_127a03(s__user_data_GoldHEN_tmp_00184d66);
  unaff_R12 = s__user_data_GoldHEN_tmp_patch1_zi_001874fa;
  mount_sub_127a03(s__user_data_GoldHEN_UPDATE_00184d7d);
  mount_sub_127a03(s__user_data_GoldHEN_patches_001874cb);
  (*ram0x0018a668)(puVar10,0x100,s_Updating_patches____001874e6);
  sub_11b1fb(4,puVar10);
  iVar2 = *param_1;
  if (iVar2 == 0) {
    unaff_R13 = update_accept_vnd_github_json_parse();
    if (unaff_R13 != 0) {
      cVar1 = web_client_net_download(unaff_R13,s__user_data_GoldHEN_tmp_patch1_zi_001874fa);
      (*ram0x0018a690)(unaff_R13);
      bVar9 = cVar1 == '\0';
LAB_0011f42c:
      if (!bVar9) goto LAB_0011f3ee;
    }
LAB_0011f3aa:
    param_1 = (int *)0x1;
  }
  else {
    if (iVar2 != 1) {
      if (iVar2 == 2) {
        pcVar6 = s__user_data_GoldHEN_UPDATE_patch1_00187554;
      }
      else {
        if (iVar2 != 3) goto LAB_0011f3ee;
        pcVar6 = s__mnt_ext0_UPDATE_patch1_zip_00187579;
      }
LAB_0011f425:
      iVar2 = mount_sub_127c32(pcVar6,s__user_data_GoldHEN_tmp_patch1_zi_001874fa,1);
      bVar9 = iVar2 == 0;
      goto LAB_0011f42c;
    }
    iVar2 = mount_sub_127c32(s__mnt_usb0_UPDATE_patch1_zip_0018751c,
                         s__user_data_GoldHEN_tmp_patch1_zi_001874fa,1);
    if (iVar2 == 0) {
      pcVar6 = s__mnt_usb1_UPDATE_patch1_zip_00187538;
      goto LAB_0011f425;
    }
LAB_0011f3ee:
    (*ram0x0018a7d0)();
    cVar1 = sub_11f0da(s__user_data_GoldHEN_tmp_patch1_zi_001874fa,
                         s__user_data_GoldHEN_patches_001874cb,param_1[1] != 1);
    if (cVar1 == '\0') goto LAB_0011f3aa;
    (*ram0x0018a7d0)();
    param_1 = (int *)0x0;
  }
  (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._19_8_)
            (s__user_data_GoldHEN_tmp_patch1_zi_001874fa);
  pcVar6 = s_Failed_to_update_Patches__00187595;
  if ((char)param_1 == '\0') {
    pcVar6 = s_Patches_updated__001875af;
  }
LAB_0011f4b0:
  pcVar5 = ram0x0018a668;
  (*ram0x0018a668)(puVar10,0x100,pcVar6);
  puVar7 = puVar10;
  sub_11b1fb(4);
  DAT_0018a9e8 = 0;
  (*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._10_8_)();
  plVar8 = (long *)0x0;
  (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._30_8_)();
  *plVar8 = (long)puVar7;
  plVar8[2] = (long)pcVar5;
  (*(code *)s__data_rel_ro_local_0018a8f8._8_8_)(puVar7,pcVar5,7);
  iVar2 = (*(code *)s__data_rel_ro_local_0018a8f8._0_8_)
                    (0,pcVar5,7,0x1002,0xffffffff,0,plVar8 + 1,in_R9,in_R8,param_1,puVar10,unaff_R12
                     ,unaff_R13);
  if (iVar2 < 0) {
    return in_R8;
  }
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(plVar8[1],extraout_RDX,pcVar5);
                    /* WARNING: Could not recover jumptable at 0x0011f553. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar4 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                    (puVar7,extraout_RDX,pcVar5,in_R8);
  return uVar4;
}

