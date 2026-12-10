/*
 * GoldHEN 2.4b18.14 reconstruction -- plugin_gold_hen_update_plugins_thread
 * address:    0x121094
 * size:       80 bytes, 17 instructions, 3 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('GoldHEN Update Plugins Thread' is referenced only from this function)
 * evidence:   GoldHEN Update Plugins Thread
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// plugin_gold_hen_update_plugins_thread @ 00121094
// undefined plugin_gold_hen_update_plugins_thread()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void plugin_gold_hen_update_plugins_thread(void)

{
  undefined1 local_10 [16];
  
  if (DAT_0018aa20 == '\0') {
    DAT_0018aa20 = 1;
    _DAT_0018aa18 = 0x100000000;
    (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._46_8_)
              (local_10,0,mount_gold_hen_plugins_zip,&DAT_0018aa18,s_GoldHEN_Update_Plugins_Thread_00187aca);
    return;
  }
  return;
}

