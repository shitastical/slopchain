/*
 * GoldHEN 2.4b18.14 reconstruction -- sysinfo_goldhen_cheat_menu_combo_patches
 * address:    0x1250cc
 * size:       1001 bytes, 249 instructions, 52 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('/user/data/GoldHEN/plugins/game_patch.prx' is referenced only from this function)
 * evidence:   id_goldhen_cheat_menu_combo | id_goldhen_toggle_cheat_menu_game_options | id_goldhen_cheat_autoapply
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sysinfo_goldhen_cheat_menu_combo_patches @ 001250cc
// undefined sysinfo_goldhen_cheat_menu_combo_patches()


void sysinfo_goldhen_cheat_menu_combo_patches(long param_1,long param_2,undefined8 param_3)

{
  int iVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  long lVar4;
  char *pcVar5;
  bool bVar6;
  int *local_30 [2];
  
  uVar3 = s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_;
  if ((param_1 == 0) || (param_2 == 0)) goto LAB_00125491;
  uVar2 = overlay_sub_138095(param_2,s_Show_TitleId_00187d64 + 10);
  uVar3 = (*(code *)uVar3)(uVar2);
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (uVar3,s_id_goldhen_cheat_menu_combo_00186b06);
  if (iVar1 == 0) {
LAB_00125128:
    sysinfo_sub_1386e0(param_2,s_FPS_Enabled_00187da1 + 4,DAT_0018aa50);
  }
  else {
    iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                      (uVar3,s_id_goldhen_toggle_cheat_menu_gam_00186b22);
    if (iVar1 == 0) goto LAB_00125128;
  }
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (uVar3,s_id_goldhen_cheat_autoapply_00186b4c);
  if (iVar1 == 0) {
    bVar6 = false;
    if (DAT_0018aa50 != '\0') {
      lVar4 = monitor_sce_vsh_shell();
      bVar6 = lVar4 == 0;
    }
    sysinfo_sub_1386e0(param_2,s_FPS_Enabled_00187da1 + 4,bVar6);
  }
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (uVar3,s_id_goldhen_game_overlay_fps_enab_00186abe);
  if (iVar1 == 0) {
    lVar4 = monitor_sce_vsh_shell();
    sysinfo_sub_1386e0(param_2,s_FPS_Enabled_00187da1 + 4,lVar4 == 0);
  }
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (uVar3,s_id_goldhen_game_overlay_fps_visi_00186ae2);
  if (iVar1 == 0) {
    sysinfo_sub_1386e0(param_2,s_FPS_Enabled_00187da1 + 4,DAT_0018aa65);
  }
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (uVar3,s_id_goldhen_game_overlay_sysinfos_00186c88);
  if (iVar1 == 0) {
    lVar4 = monitor_sce_vsh_shell();
    sysinfo_sub_1386e0(param_2,s_FPS_Enabled_00187da1 + 4,lVar4 == 0);
  }
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (uVar3,s_id_goldhen_game_overlay_sysinfos_0018691f);
  if (iVar1 == 0) {
LAB_0012522d:
    sysinfo_sub_1386e0(param_2,s_FPS_Enabled_00187da1 + 4,DAT_0018aa67);
  }
  else {
    iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                      (uVar3,s_id_goldhen_game_overlay_sysinfos_00186952);
    if (iVar1 == 0) goto LAB_0012522d;
    iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                      (uVar3,s_id_goldhen_game_overlay_sysinfos_00186986);
    if (iVar1 == 0) goto LAB_0012522d;
    iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                      (uVar3,s_id_goldhen_game_overlay_sysinfos_001869b9);
    if (iVar1 == 0) goto LAB_0012522d;
    iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                      (uVar3,s_id_goldhen_game_overlay_sysinfos_001869f0);
    if (iVar1 == 0) goto LAB_0012522d;
    iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                      (uVar3,s_id_goldhen_game_overlay_sysinfos_00186a22);
    if (iVar1 == 0) goto LAB_0012522d;
    iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                      (uVar3,s_id_goldhen_game_overlay_sysinfos_00186a54);
    if (iVar1 == 0) goto LAB_0012522d;
    iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                      (uVar3,s_id_goldhen_game_overlay_sysinfos_00186a8a);
    if (iVar1 == 0) goto LAB_0012522d;
  }
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (uVar3,s_id_goldhen_game_overlay_scanline_00186879);
  if (iVar1 == 0) {
    sysinfo_sub_1386e0(param_2,s_FPS_Enabled_00187da1 + 4,DAT_0018aa78);
  }
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (uVar3,s_id_goldhen_plugin_settings_enabl_001868fc);
  if (iVar1 == 0) {
    lVar4 = monitor_sce_vsh_shell();
    sysinfo_sub_1386e0(param_2,s_FPS_Enabled_00187da1 + 4,lVar4 == 0);
  }
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (uVar3,s_id_goldhen_game_patch_plugin_set_001868ce);
  if (iVar1 == 0) {
    lVar4 = monitor_sce_vsh_shell();
    bVar6 = false;
    if (lVar4 == 0) {
      iVar1 = config_sub_127b12(s__user_data_GoldHEN_plugins_game__00188707);
      bVar6 = iVar1 != 0;
    }
    sysinfo_sub_1386e0(param_2,s_FPS_Enabled_00187da1 + 4,bVar6);
  }
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (uVar3,s_id_goldhen_aio_fix_plugin_settin_001868a3);
  if (iVar1 == 0) {
    lVar4 = monitor_sce_vsh_shell();
    bVar6 = false;
    if (lVar4 == 0) {
      iVar1 = config_sub_127b12(s__user_data_GoldHEN_plugins_aio_f_00188731);
      bVar6 = iVar1 != 0;
    }
    sysinfo_sub_1386e0(param_2,s_FPS_Enabled_00187da1 + 4,bVar6);
  }
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (uVar3,s_id_goldhen_toggle_bdapp_autoejec_00186b67);
  if (iVar1 == 0) {
    sysinfo_sub_1386e0(param_2,s_FPS_Enabled_00187da1 + 4,DAT_0018aaa7);
  }
  local_30[0] = (int *)sub_11c085(0x30);
  iVar1 = sub_11be38(DAT_0018a948,uVar3,local_30);
  if (iVar1 == 0) {
    iVar1 = *local_30[0];
    if (iVar1 == 1) {
      pcVar5 = s__user_data_cache0001_00187cb5 + 0x13;
      if (**(char **)(local_30[0] + 2) == '\0') {
        pcVar5 = &DAT_00187306;
      }
LAB_00125456:
      uVar2 = overlay_sub_11e5a2(pcVar5);
LAB_0012545d:
      overlay_sub_138534(param_2,s_GetValue_0018701e + 3,uVar2);
    }
    else {
      if (iVar1 == 2) {
        uVar2 = overlay_sub_11e5a2(&DAT_0018504e,**(undefined4 **)(local_30[0] + 2));
        goto LAB_0012545d;
      }
      if (iVar1 == 4) {
        pcVar5 = *(char **)(local_30[0] + 2);
        goto LAB_00125456;
      }
    }
    if (*(code **)(local_30[0] + 6) != (code *)0x0) {
      (**(code **)(local_30[0] + 6))(param_1,param_2,param_3);
    }
  }
  (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(uVar3);
LAB_00125491:
  sub_122f14(*(undefined8 *)(DAT_0018ab98 + 8),param_1,param_2,param_3);
  return;
}

