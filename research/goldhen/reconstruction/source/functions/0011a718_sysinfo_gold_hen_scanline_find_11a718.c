/*
 * GoldHEN 2.4b18.14 reconstruction -- sysinfo_gold_hen_scanline_find_11a718
 * address:    0x11a718
 * size:       126 bytes, 27 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   GoldHEN.Scanline | FindWidgetByName
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sysinfo_gold_hen_scanline_find_11a718 @ 0011a718
// undefined sysinfo_gold_hen_scanline_find_11a718()


void sysinfo_gold_hen_scanline_find_11a718(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  
  if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[0x24] == '\0') {
    overlay_layer_manager_sce_vsh();
    return;
  }
  if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4._20_8_ != 0) {
    uVar1 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a958,s_m_baseWidget_00188844 + 6);
    uVar2 = overlay_sub_11e5a2(s_GoldHEN_Scanline_0018586b);
    uVar1 = overlay_sub_138cbb(DAT_0018a9c0,uVar1,s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4._20_8_,
                         s_FindWidgetByName_00185371,uVar2);
    sysinfo_sub_1386e0(uVar1,s_SysInfos_CPU_Usage_AVG_Visible_00187e28 + 0x17,1);
    return;
  }
  return;
}

