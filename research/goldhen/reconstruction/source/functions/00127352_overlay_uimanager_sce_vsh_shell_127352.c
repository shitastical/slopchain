/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_uimanager_sce_vsh_shell_127352
 * address:    0x127352
 * size:       113 bytes, 32 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   UIManager | Sce.Vsh.ShellUI.Settings.Core | Instance
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_uimanager_sce_vsh_shell_127352 @ 00127352
// undefined overlay_uimanager_sce_vsh_shell_127352()


void overlay_uimanager_sce_vsh_shell_127352(undefined8 param_1)

{
  undefined8 uVar1;
  long lVar2;
  undefined8 uVar3;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,s_UIManager_00187768);
  lVar2 = overlay_sub_11e84e(uVar1,s_Instance_0018703d);
  if (lVar2 != 0) {
    uVar3 = overlay_sub_11e5a2(param_1);
    overlay_sub_1390bf(DAT_0018a9c0,uVar1,lVar2,s_RemoveMenuItem_00187772,uVar3);
    return;
  }
  return;
}

