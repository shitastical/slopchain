/*
 * GoldHEN 2.4b18.14 reconstruction -- mount_gold_hen_plugins_zip
 * address:    0x12125e
 * size:       570 bytes, 139 instructions, 30 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('/user/data/GoldHEN/tmp/plugins.zip' is referenced only from this function)
 * evidence:   /user/data/GoldHEN | /user/data/GoldHEN/tmp/plugins.zip | /user/data/GoldHEN/tmp
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// mount_gold_hen_plugins_zip @ 0012125e
// undefined mount_gold_hen_plugins_zip()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void mount_gold_hen_plugins_zip(int *param_1)

{
  char cVar1;
  int iVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long lVar5;
  char *pcVar6;
  char *unaff_R12;
  long unaff_R13;
  bool bVar7;
  undefined1 local_138 [264];
  
  uVar4 = s__text__ZN12Game_Overlay22Update__0018a4a6._18_8_;
  uVar3 = (*ram0x0018a468)();
  uVar4 = (*(code *)uVar4)(uVar3);
  if (((*param_1 == 0) && (iVar2 = plugin_gold_hen_git_plugins(), *param_1 == 0)) && (iVar2 != 1)) {
    if (iVar2 != 0) {
      pcVar6 = s_Check_Internet_connection__00184ef0;
      goto LAB_00121449;
    }
    pcVar6 = s_No_new_plugins_detected__00187c9c;
    goto LAB_00121449;
  }
  unaff_R12 = s__user_data_GoldHEN_tmp_plugins_z_00187bd1;
  mount_sub_127a03(s__user_data_GoldHEN_00184d53);
  mount_sub_127a03(s__user_data_GoldHEN_tmp_00184d66);
  mount_sub_127a03(s__user_data_GoldHEN_UPDATE_00184d7d);
  mount_sub_127a03(s__user_data_GoldHEN_plugins_00187b59);
  (*ram0x0018a668)(local_138,0x100,s_Updating_plugins____00187b74);
  sub_11b1fb(4,local_138);
  lVar5 = sub_1210e4(s_https___api_github_com_repos_Gol_00187b88);
  if (lVar5 == 0) {
LAB_001213f6:
    bVar7 = true;
    goto LAB_001213f8;
  }
  unaff_R13 = sub_121122(lVar5);
  (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(lVar5);
  if (unaff_R13 == 0) goto LAB_001213f6;
  iVar2 = *param_1;
  if (iVar2 == 0) {
    cVar1 = web_client_net_download(unaff_R13,s__user_data_GoldHEN_tmp_plugins_z_00187bd1);
    bVar7 = cVar1 == '\0';
  }
  else {
    if (iVar2 == 1) {
      iVar2 = mount_sub_127c32(s__mnt_usb0_UPDATE_plugins_zip_00187bf4,
                           s__user_data_GoldHEN_tmp_plugins_z_00187bd1,1);
      if (iVar2 != 0) goto LAB_0012136a;
      pcVar6 = s__mnt_usb1_UPDATE_plugins_zip_00187c11;
    }
    else if (iVar2 == 2) {
      pcVar6 = s__user_data_GoldHEN_UPDATE_plugin_00187c2e;
    }
    else {
      if (iVar2 != 3) goto LAB_0012136a;
      pcVar6 = s__mnt_ext0_UPDATE_plugins_zip_00187c54;
    }
    iVar2 = mount_sub_127c32(pcVar6,s__user_data_GoldHEN_tmp_plugins_z_00187bd1,1);
    bVar7 = iVar2 == 0;
  }
  if (bVar7) goto LAB_00121488;
LAB_0012136a:
  (*ram0x0018a7d0)();
  cVar1 = sub_120ffe(s__user_data_GoldHEN_tmp_plugins_z_00187bd1,s__user_data_GoldHEN_00184d53,0);
  if (cVar1 == '\0') goto LAB_00121488;
  (*ram0x0018a7d0)();
  bVar7 = false;
  do {
    (*ram0x0018a690)(unaff_R13);
LAB_001213f8:
    (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._19_8_)(unaff_R12);
    pcVar6 = s_Failed_to_update_Plugins__00187c71;
    if (!bVar7) {
      pcVar6 = s_Plugins_updated__00187c8b;
    }
LAB_00121449:
    (*ram0x0018a668)(local_138,0x100,pcVar6);
    sub_11b1fb(4,local_138);
    overlay_uimanager_sce_vsh_shell_1272e0(s_id_goldhen_game_patch_plugin_set_001868ce);
    overlay_uimanager_sce_vsh_shell_1272e0(s_id_goldhen_aio_fix_plugin_settin_001868a3);
    DAT_0018aa20 = 0;
    (*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._10_8_)(uVar4);
    (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._30_8_)(0);
LAB_00121488:
    bVar7 = true;
  } while( true );
}

