/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sce_vsh_shell_settings
 * address:    0x12014e
 * size:       692 bytes, 184 instructions, 31 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('InitialFocusTo' is referenced only from this function)
 * evidence:   Sce.Vsh.ShellUI.Settings.Core | SettingList | GetFocusedItem
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sce_vsh_shell_settings @ 0012014e
// undefined overlay_sce_vsh_shell_settings()


void overlay_sce_vsh_shell_settings(long param_1,char param_2)

{
  long lVar1;
  int iVar2;
  undefined8 uVar3;
  long lVar4;
  undefined8 uVar5;
  long lVar6;
  undefined8 uVar7;
  long lVar8;
  undefined8 uVar9;
  code *pcVar10;
  char *pcVar11;
  long *plVar12;
  
  uVar3 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,s_SettingList_001876ad)
  ;
  lVar4 = overlay_sub_138f8a(DAT_0018a9c0,uVar3,param_1,s_GetFocusedItem_001876d7);
  uVar7 = s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_;
  if (lVar4 != 0) {
    uVar5 = overlay_sub_138095(lVar4,s_Show_TitleId_00187d64 + 10);
    lVar6 = (*(code *)uVar7)(uVar5);
    plVar12 = DAT_0018aa08;
    if (lVar6 != 0) {
      for (; plVar12 != (long *)0x0; plVar12 = (long *)*plVar12) {
        iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                          (*(undefined8 *)plVar12[2],lVar6);
        if (iVar2 == 0) {
          if (param_2 == '\0') {
            lVar8 = *plVar12;
          }
          else {
            lVar8 = plVar12[1];
          }
          if (lVar8 != 0) {
            lVar1 = plVar12[2];
            plVar12[2] = *(long *)(lVar8 + 0x10);
            *(long *)(lVar8 + 0x10) = lVar1;
            DAT_0018aa00 = 1;
            config_gold_hen_payloads_ini_load();
            uVar7 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                                 s_UIManager_00187768);
            lVar8 = overlay_sub_11e84e(uVar7,s_Instance_0018703d);
            if (lVar8 != 0) {
              uVar5 = overlay_sub_1380ed(lVar4,s_MessageElementData_00188ba9 + 0xe);
              uVar9 = overlay_sub_11e5a2(lVar6);
              pcVar10 = (code *)overlay_sub_11e7be(DAT_0018a9c0,uVar7,s_RemoveMenuItem_00187772,1);
              plVar12 = DAT_0018aa08;
              if (pcVar10 != (code *)0x0) {
                (*pcVar10)(lVar8,uVar9);
                plVar12 = DAT_0018aa08;
              }
              goto LAB_001202c0;
            }
          }
          break;
        }
      }
      goto LAB_001203dc;
    }
  }
  return;
  while( true ) {
    iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                      (*(undefined8 *)plVar12[2],lVar6);
    plVar12 = (long *)*plVar12;
    if (iVar2 == 0) break;
LAB_001202c0:
    if (plVar12 == (long *)0x0) goto LAB_0012030d;
  }
  if ((plVar12 == (long *)0x0) || (*(long *)plVar12[2] == 0)) {
LAB_0012030d:
    uVar9 = overlay_sub_11e5a2(&DAT_00188e82);
    pcVar11 = s_AddMenuItem_00187790;
  }
  else {
    uVar9 = overlay_sub_11e5a2();
    pcVar11 = s_InsertMenuItem_00187781;
  }
  overlay_sub_138fb3(DAT_0018a9c0,uVar7,lVar8,pcVar11,uVar5,uVar9);
  uVar7 = overlay_sub_11e5a2(lVar6);
  overlay_sub_138534(param_1,s_InitialFocusTo_0018779c,uVar7);
  pcVar10 = (code *)overlay_sub_11e7be(DAT_0018a9c0,uVar3,s_Reset_001877ab,1);
  if (pcVar10 != (code *)0x0) {
    if (param_1 == 0) {
      (*pcVar10)(1);
    }
    else {
      (*pcVar10)(param_1,1);
    }
  }
  uVar7 = overlay_sub_11e5a2(lVar6);
  pcVar10 = (code *)overlay_sub_11e7be(DAT_0018a9c0,uVar3,s_SetFocusTo_001877b1,1);
  if (pcVar10 != (code *)0x0) {
    if (param_1 == 0) {
      (*pcVar10)(uVar7);
    }
    else {
      (*pcVar10)(param_1,uVar7);
    }
  }
  overlay_frame_scene_square_remove(param_1,1);
LAB_001203dc:
                    /* WARNING: Could not recover jumptable at 0x001203ed. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(lVar6);
  return;
}

