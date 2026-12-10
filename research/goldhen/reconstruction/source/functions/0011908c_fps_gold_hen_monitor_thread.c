/*
 * GoldHEN 2.4b18.14 reconstruction -- fps_gold_hen_monitor_thread
 * address:    0x11908c
 * size:       98 bytes, 22 instructions, 3 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('GoldHEN FPS Monitor Thread' is referenced only from this function)
 * evidence:   GoldHEN FPS Monitor Thread
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// fps_gold_hen_monitor_thread @ 0011908c
// undefined fps_gold_hen_monitor_thread()


void fps_gold_hen_monitor_thread(void)

{
  undefined1 auStack_18 [8];
  undefined1 local_10 [8];
  
  DAT_00189730 = 0;
  DAT_0018972c = 1;
  (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._62_8_)(auStack_18);
  (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._54_8_)(auStack_18,0x80000);
  if (DAT_0018aa65 != '\0') {
    (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._46_8_)
              (local_10,auStack_18,&LAB_00118f98,0,s_GoldHEN_FPS_Monitor_Thread_001854f2);
  }
  return;
}

