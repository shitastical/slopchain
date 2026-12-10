/*
 * GoldHEN 2.4b18.14 reconstruction -- monitor_sce_vsh_shell
 * address:    0x126794
 * size:       169 bytes, 48 instructions, 7 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('GetBigAppId' is referenced only from this function)
 * evidence:   ApplicationMonitor | Sce.Vsh.ShellUI.AppSystem | GetBigAppId
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// monitor_sce_vsh_shell @ 00126794
// undefined monitor_sce_vsh_shell()


undefined8 monitor_sce_vsh_shell(void)

{
  long lVar1;
  long lVar2;
  undefined8 uVar3;
  int *piVar4;
  undefined8 uVar5;
  int local_24;
  int *local_20 [2];
  
  lVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,
                       s_ApplicationMonitor_001883ef);
  if ((lVar1 != 0) &&
     (lVar2 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._37_8_)
                        (lVar1,s_GetBigAppId_00188a58,0),
     uVar5 = s__text__ZN12Game_Overlay26Update__0018a46f._9_8_, lVar2 != 0)) {
    uVar3 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._17_8_)(lVar2,0,0,0);
    piVar4 = (int *)(*(code *)uVar5)(uVar3);
    local_24 = *piVar4;
    if ((0 < local_24) &&
       (lVar1 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._37_8_)
                          (lVar1,s_GetTitleId_00188a64,1), lVar1 != 0)) {
      local_20[0] = &local_24;
      uVar5 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._17_8_)(lVar1,0,local_20,0);
      return uVar5;
    }
  }
  return 0;
}

