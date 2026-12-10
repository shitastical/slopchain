/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_105e89
 * address:    0x105e89
 * size:       78 bytes, 23 instructions, 4 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_105e89 @ 00105e89
// undefined sub_105e89()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_105e89(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  long in_stack_00000008;
  long in_stack_00000018;
  ulong in_stack_00000020;
  
  if ((in_stack_00000008 != 0 && in_stack_00000018 != 0) && (0xe < in_stack_00000020)) {
    (*_DAT_0019c970)(in_stack_00000008,in_stack_00000018,in_stack_00000020 - 0xe);
  }
  return param_3;
}

