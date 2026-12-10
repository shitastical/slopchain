/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_frame_scene_square_remove
 * address:    0x11fda4
 * size:       517 bytes, 128 instructions, 16 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('Remove' is referenced only from this function)
 * evidence:   FrameScene | Square | Remove
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_frame_scene_square_remove @ 0011fda4
// undefined overlay_frame_scene_square_remove()


void overlay_frame_scene_square_remove(undefined8 param_1,char param_2)

{
  int iVar1;
  int iVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  long lVar7;
  undefined8 uVar8;
  undefined8 *puVar9;
  int iVar10;
  
  uVar3 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a958,s_FrameScene_001851b4);
  uVar4 = overlay_sub_138145(uVar3,s_Square_0018769f);
  uVar5 = overlay_sub_138145(uVar3,&DAT_001851bf);
  uVar3 = overlay_sub_138145(uVar3,&DAT_001851c2);
  uVar6 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a958,s_FrameScene_001851b4 + 5);
  if (param_2 != '\0') {
    overlay_sub_11e5a2(s_Remove_001876a6);
  }
  overlay_sub_1381a0(DAT_0018a9b0,uVar6,param_1,s_SetExtendedProperty_001851d0,uVar4);
  if (param_2 != '\0') {
    uVar4 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                         s_SettingList_001876ad);
    lVar7 = overlay_sub_138f8a(DAT_0018a9c0,uVar4,param_1,s_GetFocusedItem_001876d7);
    uVar4 = s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_;
    if (lVar7 != 0) {
      uVar8 = overlay_sub_138095(lVar7,s_Show_TitleId_00187d64 + 10);
      lVar7 = (*(code *)uVar4)(uVar8);
      if (lVar7 != 0) {
        iVar1 = 0;
        iVar10 = -1;
        puVar9 = DAT_0018aa08;
        while (puVar9 != (undefined8 *)0x0) {
          iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                            (*(undefined8 *)puVar9[2],lVar7);
          puVar9 = (undefined8 *)*puVar9;
          if (iVar2 == 0) {
            iVar10 = iVar1;
          }
          iVar1 = iVar1 + 1;
        }
        uVar8 = 0;
        uVar4 = 0;
        if (iVar10 != -1) {
          if (iVar10 != 0) {
            uVar8 = overlay_sub_11e5a2(s_Move_Up_001876e6);
          }
          if (iVar10 < iVar1 + -1) {
            uVar4 = overlay_sub_11e5a2(s_Move_Down_001876ee);
          }
        }
        (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(lVar7);
        goto LAB_0011ff64;
      }
    }
  }
  uVar4 = 0;
  uVar8 = 0;
LAB_0011ff64:
  overlay_sub_1381a0(DAT_0018a9b0,uVar6,param_1,s_SetExtendedProperty_001851d0,uVar5,uVar8);
  overlay_sub_1381a0(DAT_0018a9b0,uVar6,param_1,s_SetExtendedProperty_001851d0,uVar3,uVar4);
  return;
}

