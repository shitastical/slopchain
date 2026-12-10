/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_uimanager_sce_vsh_shell
 * address:    0x126694
 * size:       130 bytes, 38 instructions, 4 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('GetElement' is referenced only from this function)
 * evidence:   UIManager | Sce.Vsh.ShellUI.Settings.Core | Instance
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_uimanager_sce_vsh_shell @ 00126694
// undefined overlay_uimanager_sce_vsh_shell()


undefined8 overlay_uimanager_sce_vsh_shell(undefined8 param_1)

{
  undefined8 uVar1;
  long lVar2;
  undefined8 uVar3;
  code *UNRECOVERED_JUMPTABLE;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,s_UIManager_00187768);
  lVar2 = overlay_sub_11e84e(uVar1,s_Instance_0018703d);
  if (lVar2 != 0) {
    uVar3 = overlay_sub_11e5a2(param_1);
    UNRECOVERED_JUMPTABLE = (code *)overlay_sub_11e7be(DAT_0018a9c0,uVar1,s_GetElement_00188a41,1);
    if (UNRECOVERED_JUMPTABLE != (code *)0x0) {
                    /* WARNING: Could not recover jumptable at 0x0012670c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      uVar1 = (*UNRECOVERED_JUMPTABLE)(lVar2,uVar3);
      return uVar1;
    }
  }
  return 0;
}

