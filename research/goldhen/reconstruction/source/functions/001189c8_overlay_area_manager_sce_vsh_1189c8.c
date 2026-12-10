/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_area_manager_sce_vsh_1189c8
 * address:    0x1189c8
 * size:       151 bytes, 37 instructions, 4 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   ContentsAreaManager | Sce.Vsh.ShellUI.TopMenu | m_scene
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_area_manager_sce_vsh_1189c8 @ 001189c8
// undefined overlay_area_manager_sce_vsh_1189c8()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void overlay_area_manager_sce_vsh_1189c8(void)

{
  undefined8 uVar1;
  long lVar2;
  ulong uVar3;
  undefined8 *puVar4;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,
                       s_ContentsAreaManager_00185393);
  lVar2 = overlay_sub_11e90e(uVar1,10);
  if (lVar2 != 0) {
    uVar1 = overlay_sub_13850a(lVar2,s_m_scene_001853bf);
    uVar1 = overlay_sub_138475(uVar1,s_m_contentsGridList_001853c7);
    uVar3 = (*ram0x0018a438)(uVar1);
    if (1 < uVar3) {
      puVar4 = (undefined8 *)
               (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._29_8_)(uVar1,8,0);
      active_items_read_only_118924(*puVar4);
      puVar4 = (undefined8 *)
               (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._29_8_)(uVar1,8,1);
      active_items_read_only_118924(*puVar4);
      return;
    }
  }
  return;
}

