/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_100384
 * address:    0x100384
 * size:       29 bytes, 10 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_100384 @ 00100384
// undefined sub_100384()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long * sub_100384(long param_1)

{
  long *plVar1;
  long *plVar2;
  
  plVar1 = (long *)0x0;
  plVar2 = _DAT_0019c758;
  if (param_1 != 0) {
    do {
      plVar1 = (long *)*plVar2;
      if (plVar1 == (long *)0x0) {
        return (long *)0;
      }
      plVar2 = plVar1;
    } while (plVar1[4] != param_1);
  }
  return plVar1;
}

