/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_uimanager_sce_vsh_shell_1270de
 * address:    0x1270de
 * size:       82 bytes, 20 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('ResetAllPages' is referenced only from this function)
 * evidence:   UIManager | Sce.Vsh.ShellUI.Settings.Core | Instance
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_uimanager_sce_vsh_shell_1270de @ 001270de
// undefined overlay_uimanager_sce_vsh_shell_1270de()


void overlay_uimanager_sce_vsh_shell_1270de(void)

{
  undefined8 uVar1;
  long lVar2;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,s_UIManager_00187768);
  lVar2 = overlay_sub_11e84e(uVar1,s_Instance_0018703d);
  if (lVar2 != 0) {
    overlay_sub_139098(DAT_0018a9c0,uVar1,lVar2,s_ResetAllPages_00188bc6);
    return;
  }
  return;
}

