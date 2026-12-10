/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_114e4e
 * address:    0x114e4e
 * size:       78 bytes, 19 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_114e4e @ 00114e4e
// undefined sub_114e4e()


bool sub_114e4e(byte param_1)

{
  int iVar1;
  char local_9 [9];
  
  local_9[0] = '\0';
  iVar1 = sub_11b1bb((long)(int)s__text__ZN10LinkedListI11CheatOff_00189d46._34_4_,
                       s__text__ZN10LinkedListI11CheatCre_00189d19._31_8_ + 1 + (ulong)param_1,
                       local_9,1,0);
  if (iVar1 != 0) {
    local_9[0] = '\0';
  }
  return local_9[0] == '\0';
}

