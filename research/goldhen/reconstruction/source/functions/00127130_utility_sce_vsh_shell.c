/*
 * GoldHEN 2.4b18.14 reconstruction -- utility_sce_vsh_shell
 * address:    0x127130
 * size:       65 bytes, 16 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('EjectDisc' is referenced only from this function)
 * evidence:   Utility | Sce.Vsh.ShellUI.AppSystem | EjectDisc
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// utility_sce_vsh_shell @ 00127130
// undefined utility_sce_vsh_shell()


undefined8 utility_sce_vsh_shell(void)

{
  long lVar1;
  undefined8 uVar2;
  undefined8 in_R9;
  
  lVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,s_Utility_00188a78);
  if (lVar1 != 0) {
    uVar2 = overlay_sub_139098(DAT_0018a9c0,lVar1,0,s_EjectDisc_00188bd4,in_R9);
    return uVar2;
  }
  return in_R9;
}

