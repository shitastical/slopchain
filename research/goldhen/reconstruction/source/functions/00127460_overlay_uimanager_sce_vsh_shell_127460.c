/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_uimanager_sce_vsh_shell_127460
 * address:    0x127460
 * size:       139 bytes, 43 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   UIManager | Sce.Vsh.ShellUI.Settings.Core | Instance
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_uimanager_sce_vsh_shell_127460 @ 00127460
// undefined overlay_uimanager_sce_vsh_shell_127460()


undefined8 overlay_uimanager_sce_vsh_shell_127460(undefined8 param_1,undefined *param_2)

{
  undefined8 uVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 in_R11;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,s_UIManager_00187768);
  lVar2 = overlay_sub_11e84e(uVar1,s_Instance_0018703d);
  if (lVar2 != 0) {
    if (param_2 == (undefined *)0x0) {
      param_2 = &DAT_00188e82;
    }
    uVar3 = overlay_sub_11e5a2(param_2);
    uVar1 = overlay_sub_138fb3(DAT_0018a9c0,uVar1,lVar2,s_InsertMenuItem_00187781,param_1,uVar3);
    return uVar1;
  }
  return in_R11;
}

