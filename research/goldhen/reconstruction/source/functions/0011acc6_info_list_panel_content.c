/*
 * GoldHEN 2.4b18.14 reconstruction -- info_list_panel_content
 * address:    0x11acc6
 * size:       530 bytes, 145 instructions, 11 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('m_infoListPanel' is referenced only from this function)
 * evidence:   m_infoListPanel | m_contentInfo | m_titleId
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// info_list_panel_content @ 0011acc6
// undefined info_list_panel_content()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void info_list_panel_content(undefined8 param_1)

{
  undefined8 uVar1;
  long *plVar2;
  long lVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  code *pcVar10;
  undefined4 *puVar11;
  byte bVar12;
  undefined4 local_58;
  undefined4 uStack_54;
  undefined8 local_40;
  
  bVar12 = 0;
  uVar1 = overlay_sub_13850a(param_1,s_m_infoListPanel_001859cf);
  plVar2 = (long *)overlay_sub_13850a(param_1,s_m_contentInfo_001859df);
  if (((plVar2 != (long *)0x0) && ((long *)*plVar2 != (long *)0x0)) &&
     (lVar3 = *(long *)*plVar2, lVar3 != 0)) {
    lVar3 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._41_8_)
                      (lVar3,s_m_titleId_001859c5);
    if (lVar3 != 0) {
      (*ram0x0018a408)(plVar2,lVar3,&local_58);
      if (CONCAT44(uStack_54,local_58) != 0) {
        uVar4 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)();
        puVar11 = &local_58;
        for (lVar3 = 6; lVar3 != 0; lVar3 = lVar3 + -1) {
          *puVar11 = 0;
          puVar11 = puVar11 + (ulong)bVar12 * -2 + 1;
        }
        local_40 = uVar4;
        gold_hen_game_stats(&local_58);
        uVar4 = sub_11ab06(local_58);
        uVar5 = overlay_sub_11e5a2(uVar4);
        (*ram0x0018a690)(uVar4);
        uVar4 = overlay_sub_11e5a2(&DAT_0018504e,uStack_54);
        uVar6 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_ContentInformati_001859a2,
                             s_ContentInfoPanel_001859ed);
        uVar7 = shellui_sub_11e56c(uVar6);
        uVar8 = overlay_sub_11e5a2(s_Time_played_001859fe);
        sub_138cfe(DAT_0018a9c0,uVar6,uVar7,s__ctor_001853f1,0,uVar8,uVar5);
        uVar5 = shellui_sub_11e56c(uVar6);
        uVar9 = overlay_sub_11e5a2(s_Game_starts_00185a0a);
        sub_138cfe(DAT_0018a9c0,uVar6,uVar5,s__ctor_001853f1,0,uVar9);
        uVar6 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_ContentInformati_001859a2,
                             s_ScrollPanelExtender_00185a16);
        pcVar10 = (code *)overlay_sub_11e7be(DAT_0018a9c0,uVar6,s_AppendBottom_00185a2a,2);
        if (pcVar10 != (code *)0x0) {
          (*pcVar10)(uVar1,uVar7,uVar4,uVar8);
        }
        pcVar10 = (code *)overlay_sub_11e7be(DAT_0018a9c0,uVar6,s_AppendBottom_00185a2a,2);
        if (pcVar10 != (code *)0x0) {
          (*pcVar10)(uVar1,uVar5);
        }
        (**(code **)(s__text__ZN4Mono12Set_PropertyIN5L_0018a318._48_8_ + 8))(param_1);
        return;
      }
    }
  }
                    /* WARNING: Could not recover jumptable at 0x0011ad5a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(s__text__ZN4Mono12Set_PropertyIN5L_0018a318._48_8_ + 8))(param_1);
  return;
}

