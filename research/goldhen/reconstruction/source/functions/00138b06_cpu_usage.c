/*
 * GoldHEN 2.4b18.14 reconstruction -- cpu_usage
 * address:    0x138b06
 * size:       177 bytes, 31 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('CPU Usage: %2.0f%%  (%2.0f%% %2.0f%% %2.0f%% %2.0f%% %2.0f%% %2.0f%% %2.0f%% )' is referenced only from this function)
 * evidence:   CPU Usage: %2.0f%%  (%2.0f%% %2.0f%% %2.0f%% %2.0f%% %2.0f%% %2.0f%% %2.0f%% ) | CPU_USAGE
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cpu_usage @ 00138b06
// undefined cpu_usage()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void cpu_usage(void)

{
  undefined8 uVar1;
  undefined4 uVar2;
  
  if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[7] != '\0') {
    s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[4] = '\0';
    if (DAT_0018aa67 != '\0') {
      s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[4] = DAT_0018aa6a;
    }
    uVar2 = sysinfo_sub_119118();
    uVar1 = overlay_sub_11e5a2((double)_DAT_001e4d28,(double)_DAT_001e4d2c,(double)_DAT_001e4d30,
                         (double)_DAT_001e4d34,(double)_DAT_001e4d38,(double)_DAT_001e4d3c,
                         (double)_DAT_001e4d40,(double)_DAT_001e4d44,
                         s_CPU_Usage___2_0f_____2_0f____2_0_00185659);
    overlay_find_widget_name_color(uVar2,0,s_CPU_USAGE_00185527,uVar1,s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[4]);
    return;
  }
  return;
}

