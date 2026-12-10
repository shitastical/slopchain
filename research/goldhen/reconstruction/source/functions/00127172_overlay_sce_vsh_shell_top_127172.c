/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sce_vsh_shell_top_127172
 * address:    0x127172
 * size:       314 bytes, 81 instructions, 13 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('ContentsList' is referenced only from this function)
 * evidence:   Sce.Vsh.ShellUI.TopMenu | ContentsAreaManager | ContentsList
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sce_vsh_shell_top_127172 @ 00127172
// undefined overlay_sce_vsh_shell_top_127172()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void overlay_sce_vsh_shell_top_127172(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  long *plVar3;
  long lVar4;
  long *local_20;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,
                       s_ContentsAreaManager_00185393);
  uVar2 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,s_ContentsList_00188bde);
  plVar3 = (long *)overlay_sub_11e90e(uVar1,10);
  if (((plVar3 != (long *)0x0) && ((long *)*plVar3 != (long *)0x0)) &&
     (lVar4 = *(long *)*plVar3, lVar4 != 0)) {
    lVar4 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._41_8_)(lVar4,s_m_scene_001853bf);
    if (lVar4 != 0) {
      (*ram0x0018a408)(plVar3,lVar4,&local_20);
      plVar3 = local_20;
      if (((local_20 != (long *)0x0) && ((long *)*local_20 != (long *)0x0)) &&
         (lVar4 = *(long *)*local_20, lVar4 != 0)) {
        lVar4 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._41_8_)
                          (lVar4,s_m_contentsList_00188beb);
        if (lVar4 != 0) {
          (*ram0x0018a408)(plVar3,lVar4,&local_20);
          if (local_20 != (long *)0x0) {
            lVar4 = (*ram0x0018a438)(local_20);
            if (lVar4 != 0) {
              plVar3 = (long *)(*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._29_8_)
                                         (local_20,8,0);
              if (*plVar3 != 0) {
                overlay_sub_139098(DAT_0018a9c0,uVar2,*plVar3,s_ReloadItemSource_00188bfa);
                return;
              }
            }
          }
        }
      }
    }
  }
  return;
}

