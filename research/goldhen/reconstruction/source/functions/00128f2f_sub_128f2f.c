/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_128f2f
 * address:    0x128f2f
 * size:       42 bytes, 14 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_128f2f @ 00128f2f
// undefined sub_128f2f()


void sub_128f2f(long param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 in_RAX;
  
  sub_128a8e();
                    /* WARNING: Could not recover jumptable at 0x00128f53. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(param_1 + 0xf0,param_3,0x10,in_RAX);
  return;
}

