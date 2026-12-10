/*
 * GoldHEN 2.4b18.14 reconstruction -- fit_width_height_shadow
 * address:    0x11d518
 * size:       514 bytes, 134 instructions, 9 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('FitWidthToText' is referenced only from this function)
 * evidence:   FitWidthToText | FitHeightToText | TextShadow
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// fit_width_height_shadow @ 0011d518
// undefined fit_width_height_shadow()


void fit_width_height_shadow(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
                 undefined4 param_5,undefined4 param_6,long *param_7,undefined8 param_8,
                 undefined8 param_9,undefined4 param_10,undefined4 param_11,undefined4 param_12,
                 undefined4 param_13,undefined4 param_14)

{
  long *plVar1;
  long lVar2;
  undefined8 uVar3;
  
  sub_1288ac();
  lVar2 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a958,s_TitleIdLabel_0018540d + 7);
  param_7[7] = lVar2;
  lVar2 = shellui_sub_11e56c(lVar2);
  *param_7 = lVar2;
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(lVar2);
  uVar3 = overlay_sub_11e5a2(param_8);
  overlay_sub_138534(*param_7,s_sceKernelGetThreadName_00185d27 + 0x12,uVar3);
  sub_11d3b0(param_1,param_2,param_7);
  uVar3 = overlay_sub_11e5a2(param_9);
  shellui_sub_1381ec(param_7[7],*param_7,s_System_Text_00188dbc + 7,uVar3);
  sub_11d3b0((int)param_7[3],*(undefined4 *)((long)param_7 + 0x1c),param_7);
  sub_11d276(param_7,param_10,param_11,param_12);
  vertical_alignment_horizontal(param_7,param_13,param_14);
  overlay_color(param_3,param_4,param_5,param_6,param_7);
  sysinfo_sub_1386e0(*param_7,s_FitWidthToText_001866b8,1);
  sysinfo_sub_1386e0(*param_7,s_FitHeightToText_0018542f,1);
  uVar3 = config_shadow_settings(0,0);
  plVar1 = (long *)*param_7;
  if (((plVar1 != (long *)0x0) && ((long *)*plVar1 != (long *)0x0)) &&
     (lVar2 = *(long *)*plVar1, lVar2 != 0)) {
    sub_1385f1(lVar2,plVar1,s_TextShadow_00185424,uVar3);
  }
  sysinfo_sub_1386e0(*param_7,s_EnableThemedColor_0018543f,0);
  sysinfo_sub_1386e0(*param_7,s_EnableThemedShadowColor_00185451,0);
  param_7 = (long *)*param_7;
  if (((param_7 != (long *)0x0) && ((long *)*param_7 != (long *)0x0)) &&
     (lVar2 = *(long *)*param_7, lVar2 != 0)) {
    sub_13870b(lVar2,param_7,s_MaxLineCount_00185469,1);
    return;
  }
  return;
}

