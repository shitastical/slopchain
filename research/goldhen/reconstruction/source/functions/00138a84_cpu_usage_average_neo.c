/*
 * GoldHEN 2.4b18.14 reconstruction -- cpu_usage_average_neo
 * address:    0x138a84
 * size:       129 bytes, 26 instructions, 7 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('CPU Usage Average: %2.0f%%  ( Neo Mode )' is referenced only from this function)
 * evidence:   CPU Usage Average: %2.0f%%  ( Neo Mode ) | CPU Usage Average: %2.0f%% | CPU_USAGE_AVG
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cpu_usage_average_neo @ 00138a84
// undefined cpu_usage_average_neo()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void cpu_usage_average_neo(void)

{
  undefined8 uVar1;
  char *pcVar2;
  undefined4 uVar3;
  
  if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[7] != '\0') {
    s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[3] = '\0';
    if (DAT_0018aa67 != '\0') {
      s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[3] = DAT_0018aa6b;
    }
    uVar3 = sysinfo_sub_119118();
    pcVar2 = s_CPU_Usage_Average___2_0f_____Neo_00185615;
    if (_DAT_001e4cec == 0) {
      pcVar2 = s_CPU_Usage_Average___2_0f___0018563e;
    }
    uVar1 = overlay_sub_11e5a2((double)_DAT_001e4d20,pcVar2);
    overlay_find_widget_name_color(uVar3,0,s_CPU_USAGE_AVG_00185531,uVar1,
                 s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[3]);
    return;
  }
  return;
}

