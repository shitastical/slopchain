/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_138c3a
 * address:    0x138c3a
 * size:       129 bytes, 26 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_138c3a @ 00138c3a
// undefined sub_138c3a()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_138c3a(void)

{
  undefined8 uVar1;
  undefined4 uVar2;
  
  if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[7] != '\0') {
    s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[6] = '\0';
    if (DAT_0018aa67 != '\0') {
      s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[6] = DAT_0018aa68;
    }
    uVar2 = sysinfo_sub_119118();
    uVar1 = overlay_sub_11e5a2((double)_DAT_001e4d14,s_VRAM___2_0f______u_MB____u_MB___001856a8 + 1,
                         _DAT_001e4d08,_DAT_001e4d10);
    overlay_find_widget_name_color(uVar2,0,s_VRAM_USAGE_0018551c + 1,uVar1,
                 s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[6]);
    return;
  }
  return;
}

