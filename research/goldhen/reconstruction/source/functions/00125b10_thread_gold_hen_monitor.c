/*
 * GoldHEN 2.4b18.14 reconstruction -- thread_gold_hen_monitor
 * address:    0x125b10
 * size:       71 bytes, 18 instructions, 1 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('GoldHEN System Monitor Thread' is referenced only from this function)
 * evidence:   GoldHEN System Monitor Thread
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// thread_gold_hen_monitor @ 00125b10
// undefined thread_gold_hen_monitor()


void thread_gold_hen_monitor(void)

{
  undefined1 auStack_18 [8];
  undefined1 local_10 [8];
  
  (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._62_8_)(auStack_18);
  (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._54_8_)(auStack_18,0x80000);
  (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._46_8_)
            (local_10,auStack_18,zn4_mono12_set_property,0,s_GoldHEN_System_Monitor_Thread_00188795);
  return;
}

