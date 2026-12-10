/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sce_vsh_shell_top
 * address:    0x11e94c
 * size:       83 bytes, 18 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   Sce.Vsh.ShellUI.TopMenu | SystemAreaManager | ContentsAreaManager
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sce_vsh_shell_top @ 0011e94c
// undefined overlay_sce_vsh_shell_top()


void overlay_sce_vsh_shell_top(void)

{
  undefined8 uVar1;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,s_SystemAreaManager_00187046)
  ;
  overlay_sub_11e90e(uVar1,10);
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,
                       s_ContentsAreaManager_00185393);
  overlay_sub_11e90e(uVar1,10);
  return;
}

