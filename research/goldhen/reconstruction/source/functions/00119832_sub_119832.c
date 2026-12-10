/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_119832
 * address:    0x119832
 * size:       44 bytes, 14 instructions, 4 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_119832 @ 00119832
// undefined sub_119832()


undefined8 sub_119832(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  long lVar1;
  undefined8 uVar2;
  
  lVar1 = monitor_sce_vsh_shell();
  if ((lVar1 != 0) && (s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3[0x1e] == '\0')) {
    uVar2 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(lVar1);
    uVar2 = sysinfo_layer_manager_sce_vsh(uVar2,param_2,param_4);
    return uVar2;
  }
  return param_4;
}

