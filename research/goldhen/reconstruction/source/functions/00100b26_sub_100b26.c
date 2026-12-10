/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_100b26
 * address:    0x100b26
 * size:       61 bytes, 19 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_100b26 @ 00100b26
// undefined sub_100b26()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool sub_100b26(int *param_1)

{
  int iVar1;
  bool bVar2;
  long local_10;
  
  bVar2 = false;
  if ((param_1 != (int *)0x0) && (*param_1 == 2)) {
    iVar1 = (*_DAT_0019c820)(param_1,&local_10);
    if (iVar1 == 0) {
      bVar2 = *(long *)(local_10 + 8) == 1;
    }
  }
  return bVar2;
}

