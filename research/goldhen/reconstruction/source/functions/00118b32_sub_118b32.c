/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_118b32
 * address:    0x118b32
 * size:       61 bytes, 20 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_118b32 @ 00118b32
// undefined sub_118b32()


void sub_118b32(long param_1,undefined8 param_2,int param_3)

{
  undefined8 in_RAX;
  
  *(int *)(param_1 + 0x37) = (param_3 + -5) - (int)param_2;
  (*(code *)s__data_rel_ro_local_0018a8f8._8_8_)(param_2,5,7);
                    /* WARNING: Could not recover jumptable at 0x00118b69. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(param_2,param_1 + 0x36,5,in_RAX);
  return;
}

