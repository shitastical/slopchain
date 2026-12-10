/*
 * GoldHEN 2.4b18.14 reconstruction -- sysinfo_soc
 * address:    0x1389a4
 * size:       111 bytes, 23 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   SOC_TEMP
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sysinfo_soc @ 001389a4
// undefined sysinfo_soc()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sysinfo_soc(void)

{
  undefined8 uVar1;
  undefined4 uVar2;
  
  if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[7] != '\0') {
    s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[1] = '\0';
    if (DAT_0018aa67 != '\0') {
      s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[1] = DAT_0018aa6d;
    }
    uVar2 = sysinfo_sub_119118();
    uVar1 = overlay_sub_11e5a2(&DAT_001855f3,_DAT_001e4d18);
    overlay_find_widget_name_color(uVar2,0,s_SOC_TEMP_00185548,uVar1,s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[1]);
    return;
  }
  return;
}

