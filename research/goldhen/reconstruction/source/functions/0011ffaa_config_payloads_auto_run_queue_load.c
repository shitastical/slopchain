/*
 * GoldHEN 2.4b18.14 reconstruction -- config_payloads_auto_run_queue_load
 * address:    0x11ffaa
 * size:       46 bytes, 12 instructions, 1 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('No payloads in AutoRun queue' is referenced only from this function)
 * evidence:   No payloads in AutoRun queue | id_goldhen_autorun_empty
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// config_payloads_auto_run_queue_load @ 0011ffaa
// undefined config_payloads_auto_run_queue_load()


void config_payloads_auto_run_queue_load(undefined8 param_1)

{
  undefined8 uVar1;
  
  uVar1 = message_element_sce_vsh(s_id_goldhen_autorun_empty_00187715,s_No_payloads_in_AutoRun_queue_001876f8);
  sub_127450(uVar1);
  overlay_frame_scene_square_remove(param_1,0);
  return;
}

