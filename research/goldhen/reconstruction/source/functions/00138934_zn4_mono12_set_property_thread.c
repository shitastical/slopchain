/*
 * GoldHEN 2.4b18.14 reconstruction -- zn4_mono12_set_property_thread
 * address:    0x138934
 * size:       111 bytes, 23 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('Thread Count: %i' is referenced only from this function)
 * evidence:   .text._ZN4Mono12Set_PropertyIiEEvP10MonoObjectPKcT_ | Thread Count: %i | THREAD_COUNT
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// zn4_mono12_set_property_thread @ 00138934
// undefined zn4_mono12_set_property_thread()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void zn4_mono12_set_property_thread(void)

{
  undefined8 uVar1;
  undefined4 uVar2;
  
  if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[7] != '\0') {
    s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[0] = '\0';
    if (DAT_0018aa67 != '\0') {
      s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[0] = DAT_0018aa6e;
    }
    uVar2 = sysinfo_sub_119118();
    uVar1 = overlay_sub_11e5a2(s_Thread_Count___i_001855e2,_DAT_001e4d48);
    overlay_find_widget_name_color(uVar2,0,s_THREAD_COUNT_00185551,uVar1,
                 s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[0]);
    return;
  }
  return;
}

