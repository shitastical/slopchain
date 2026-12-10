/*
 * GoldHEN 2.4b18.14 reconstruction -- config_settings_sce_vsh_shell
 * address:    0x1249fe
 * size:       480 bytes, 120 instructions, 19 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('function' is referenced only from this function)
 * evidence:   SettingsApplication | Sce.Vsh.ShellUI | function
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// config_settings_sce_vsh_shell @ 001249fe
// undefined config_settings_sce_vsh_shell()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void config_settings_sce_vsh_shell(long *param_1)

{
  int iVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  code *pcVar4;
  long lVar5;
  long lVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  char *pcVar9;
  undefined8 local_40;
  undefined8 local_30 [2];
  
  uVar2 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_00188452,s_SettingsApplication_0018843e);
  uVar3 = overlay_sub_11e5a2(s_function_001886af);
  pcVar4 = (code *)overlay_sub_11e7be(DAT_0018a9c0,uVar2,s_get_Item_00185309,1);
  if (pcVar4 != (code *)0x0) {
    if (param_1 == (long *)0x0) {
      lVar5 = (*pcVar4)(uVar3);
    }
    else {
      lVar5 = (*pcVar4)(param_1,uVar3);
    }
    if (lVar5 != 0) {
      uVar3 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                           s_UIManager_00187768);
      uVar2 = 0;
      if (((param_1 != (long *)0x0) && (uVar2 = 0, (long *)*param_1 != (long *)0x0)) &&
         (lVar6 = *(long *)*param_1, uVar2 = 0, lVar6 != 0)) {
        lVar6 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._41_8_)
                          (lVar6,s_uiManager_001886b8);
        uVar2 = 0;
        if (lVar6 != 0) {
          (*ram0x0018a408)(param_1,lVar6,local_30);
          uVar2 = local_30[0];
        }
      }
      uVar7 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(lVar5);
      iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                        (uVar7,s_pssettings_play_mode_settings_fu_0018804e + 0x27);
      if (iVar1 == 0) {
        local_40 = overlay_sub_11e5a2(s_id_goldhen_menu_001886c2);
        pcVar9 = s_Sce_Vsh_ShellUI_src_Sce_Vsh_Shel_00188087 + 0x35;
      }
      else {
        iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                          (uVar7,s_pssettings_play_mode_settings_fu_00188165 + 0x27);
        if (iVar1 == 0) {
          local_40 = overlay_sub_11e5a2(s_id_goldhen_cheat_menu_001885ae);
          pcVar9 = s_Sce_Vsh_ShellUI_src_Sce_Vsh_Shel_001880cd + 0x35;
        }
        else {
          iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                            (uVar7,s_pssettings_play_mode_settings_fu_00188618 + 0x27);
          if (iVar1 != 0) {
            (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(uVar7);
            goto LAB_00124bc3;
          }
          local_40 = overlay_sub_11e5a2(s_id_goldhen_patch_menu_00188573);
          pcVar9 = s_Sce_Vsh_ShellUI_src_Sce_Vsh_Shel_00188119 + 0x35;
        }
      }
      uVar8 = overlay_sub_11e5a2(pcVar9);
      sub_139033(DAT_0018a9c0,uVar3,uVar2,&DAT_001886d2,uVar8,local_40,1,uVar8);
                    /* WARNING: Could not recover jumptable at 0x00124b86. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(uVar7);
      return;
    }
  }
LAB_00124bc3:
                    /* WARNING: Could not recover jumptable at 0x00124bdc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(DAT_0018ab30 + 8))(param_1);
  return;
}

