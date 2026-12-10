/*
 * GoldHEN 2.4b18.14 reconstruction -- exec_end
 * address:    0x103306
 * size:       53 bytes, 14 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('process_exec_end' is referenced only from this function)
 * evidence:   process_exec_end
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// exec_end @ 00103306
// undefined exec_end()


void exec_end(void)

{
  install_testkit_fake_activation_patches();
  sub_1032f2();
  sub_1136ca(0,s_process_exec_end_0019ae5e,&LAB_001031d9,0,0,20000);
  return;
}

