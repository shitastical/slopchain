/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_top_menu_plugin_sce
 * address:    0x125d52
 * size:       190 bytes, 54 instructions, 9 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('file://%s' is referenced only from this function)
 * evidence:   TopMenuPlugin | Sce.Vsh.ShellUI.TopMenu | /user/data/cache0001/cache.dat
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_top_menu_plugin_sce @ 00125d52
// undefined overlay_top_menu_plugin_sce()


void overlay_top_menu_plugin_sce(long *param_1,long param_2)

{
  long lVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  code *UNRECOVERED_JUMPTABLE;
  
  if (param_1 == (long *)0x0) {
    return;
  }
  uVar2 = overlay_sub_11e5a2(&DAT_001887ec);
  if (((long *)*param_1 != (long *)0x0) && (lVar1 = *(long *)*param_1, lVar1 != 0)) {
    shellui_sub_1381ec(lVar1,param_1,s_System_Text_00188dbc + 7,uVar2);
  }
  if (param_2 != 0) {
    uVar2 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,s_TopMenuPlugin_001887fe);
    uVar3 = overlay_sub_11e5a2(s_file____s_001887e2,s__user_data_cache0001_cache_dat_00187cca);
    UNRECOVERED_JUMPTABLE =
         (code *)overlay_sub_11e7be(DAT_0018a9c0,uVar2,s_SetImageForSystemArea_0018880c,5);
    if (UNRECOVERED_JUMPTABLE != (code *)0x0) {
                    /* WARNING: Could not recover jumptable at 0x00125e07. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (*UNRECOVERED_JUMPTABLE)(param_2,uVar3,0,0,0);
      return;
    }
  }
  return;
}

