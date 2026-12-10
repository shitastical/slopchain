/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_104a23
 * address:    0x104a23
 * size:       70 bytes, 25 instructions, 9 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_104a23 @ 00104a23
// undefined sub_104a23()


int sub_104a23(int *param_1,ulong param_2)

{
  int iVar1;
  int iVar2;
  
  if ((param_1 == (int *)0x0) || (param_2 < 5)) {
    iVar1 = -1;
  }
  else {
    iVar1 = 1;
    if ((((*param_1 != 0x464c457f) && (iVar1 = 0, *param_1 != -0x1a76b7ab)) &&
        (iVar1 = -1, (char)*param_1 == -0x17)) &&
       (iVar2 = *(int *)((long)param_1 + 1) + 5, -1 < iVar2)) {
      return -(uint)((int)param_2 < iVar2);
    }
  }
  return iVar1;
}

