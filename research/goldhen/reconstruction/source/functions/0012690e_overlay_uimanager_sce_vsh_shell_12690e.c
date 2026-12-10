/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_uimanager_sce_vsh_shell_12690e
 * address:    0x12690e
 * size:       383 bytes, 100 instructions, 18 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('CurrentScene' is referenced only from this function)
 * evidence:   UIManager | Sce.Vsh.ShellUI.Settings.Core | Instance
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_uimanager_sce_vsh_shell_12690e @ 0012690e
// undefined overlay_uimanager_sce_vsh_shell_12690e()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 overlay_uimanager_sce_vsh_shell_12690e(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  int iVar1;
  undefined8 uVar2;
  long *plVar3;
  long lVar4;
  code *pcVar5;
  long *plVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  
  uVar2 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,s_UIManager_00187768);
  plVar3 = (long *)overlay_sub_11e84e(uVar2,s_Instance_0018703d);
  if (((plVar3 != (long *)0x0) && ((long *)*plVar3 != (long *)0x0)) &&
     (lVar4 = *(long *)*plVar3, lVar4 != 0)) {
    lVar4 = (*ram0x0018a4a0)(lVar4,s_CurrentScene_00188a88);
    if (lVar4 != 0) {
      lVar4 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._33_8_)(lVar4);
      if (lVar4 != 0) {
        pcVar5 = (code *)(*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._34_8_)
                                   (DAT_0018a9d0,lVar4);
        if (pcVar5 != (code *)0x0) {
          plVar6 = (long *)(*pcVar5)(plVar3);
          if (((plVar6 != (long *)0x0) && ((long *)*plVar6 != (long *)0x0)) &&
             (lVar4 = *(long *)*plVar6, lVar4 != 0)) {
            lVar4 = (*ram0x0018a4a0)(lVar4,s_sceKernelGetThreadName_00185d27 + 0x12);
            if (lVar4 != 0) {
              lVar4 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._33_8_)(lVar4);
              if (lVar4 != 0) {
                pcVar5 = (code *)(*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._34_8_)
                                           (DAT_0018a9d0,lVar4);
                if (pcVar5 != (code *)0x0) {
                  lVar4 = (*pcVar5)(plVar6);
                  if (lVar4 != 0) {
                    uVar7 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(lVar4);
                    iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                                      (param_1,uVar7);
                    if (iVar1 == 0) {
                      uVar8 = overlay_sub_11e5a2(&DAT_00188e82);
                      pcVar5 = (code *)overlay_sub_11e7be(DAT_0018a9c0,uVar2,s_PopTo_00188a95,2);
                      if (pcVar5 != (code *)0x0) {
                        (*pcVar5)(plVar3,uVar8,0);
                      }
                    }
                    /* WARNING: Could not recover jumptable at 0x00126a7e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
                    uVar2 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(uVar7);
                    return uVar2;
                  }
                }
              }
            }
          }
        }
      }
    }
  }
  return param_4;
}

