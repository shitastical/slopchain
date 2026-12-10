/*
 * GoldHEN 2.4b18.14 reconstruction -- sysinfo_vram_usage_cpu_avg
 * address:    0x1192e6
 * size:       171 bytes, 32 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   VRAM_USAGE | CPU_USAGE | CPU_USAGE_AVG
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sysinfo_vram_usage_cpu_avg @ 001192e6
// undefined sysinfo_vram_usage_cpu_avg()


undefined8 sysinfo_vram_usage_cpu_avg(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  sub_1190ee();
  sub_125bc8();
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3[0x1d] = '\x01';
  if (DAT_0018aa65 != '\0') {
    sub_1192d2(&DAT_00185518);
    s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[9] = '\0';
  }
  if (DAT_0018aa67 != '\0') {
    sub_1192d2(s_VRAM_USAGE_0018551c + 1);
    sub_1192d2(s_VRAM_USAGE_0018551c);
    sub_1192d2(s_CPU_USAGE_00185527);
    sub_1192d2(s_CPU_USAGE_AVG_00185531);
    sub_1192d2(s_CPU_TEMP_0018553f);
    sub_1192d2(s_SOC_TEMP_00185548);
    sub_1192d2(s_THREAD_COUNT_00185551);
    sub_1192d2(s_IP_ADDRESS_0018555e);
    s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[7] = '\0';
  }
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3[0x1e] = '\0';
  return param_3;
}

