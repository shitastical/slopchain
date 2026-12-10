/*
 * GoldHEN 2.4b18.14 reconstruction -- zn4_mono6_invoke_ip10_125b7e
 * address:    0x125b7e
 * size:       49 bytes, 11 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   .text._ZN4Mono6InvokeIP10MonoObjectJEEET_PvP10_MonoClassS2_PKcDpT0_
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// zn4_mono6_invoke_ip10_125b7e @ 00125b7e
// undefined zn4_mono6_invoke_ip10_125b7e()


void zn4_mono6_invoke_ip10_125b7e(void)

{
  if (DAT_0018974c != '\0') {
    sub_125b58();
  }
  DAT_001899b0 = 1;
                    /* WARNING: Could not recover jumptable at 0x00125ba9. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0._0_8_)(&LAB_00125b6e,0,&DAT_001e4ce8);
  return;
}

