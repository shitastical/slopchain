/*
 * GoldHEN 2.4b18.14 reconstruction -- vram_usage
 * address:    0x138bb8
 * size:       129 bytes, 26 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('VRAM: %2.0f%%  ( %u MB / %u MB )' is referenced only from this function)
 * evidence:   VRAM: %2.0f%%  ( %u MB / %u MB ) | VRAM_USAGE
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// vram_usage @ 00138bb8
// undefined vram_usage()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void vram_usage(void)

{
  undefined8 uVar1;
  undefined4 uVar2;
  
  if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[7] != '\0') {
    s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[5] = '\0';
    if (DAT_0018aa67 != '\0') {
      s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[5] = DAT_0018aa69;
    }
    uVar2 = sysinfo_sub_119118();
    uVar1 = overlay_sub_11e5a2((double)_DAT_001e4d04,s_VRAM___2_0f______u_MB____u_MB___001856a8,
                         _DAT_001e4cf8,_DAT_001e4d00);
    overlay_find_widget_name_color(uVar2,0,s_VRAM_USAGE_0018551c,uVar1,s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[5])
    ;
    return;
  }
  return;
}

