/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_125bb0
 * address:    0x125bb0
 * size:       23 bytes, 8 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_125bb0 @ 00125bb0
// undefined sub_125bb0()


void sub_125bb0(undefined8 param_1,undefined8 param_2)

{
  undefined8 in_RAX;
  
  if (DAT_0018aa67 != '\0') {
    thread_gold_hen_monitor();
    zn4_mono6_invoke_ip10_125b7e(param_1,param_2,in_RAX);
    return;
  }
  return;
}

