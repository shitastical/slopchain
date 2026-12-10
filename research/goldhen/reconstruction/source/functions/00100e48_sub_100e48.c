/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_100e48
 * address:    0x100e48
 * size:       39 bytes, 14 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_100e48 @ 00100e48
// undefined sub_100e48()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_100e48(long param_1)

{
  undefined8 uVar1;
  long *plVar2;
  
  uVar1 = 0;
  plVar2 = _DAT_0019c758;
  if (param_1 != 0) {
    do {
      plVar2 = (long *)*plVar2;
      if (plVar2 == (long *)0x0) {
        return 0;
      }
    } while (param_1 != plVar2[4]);
    uVar1 = plVar2[2];
  }
  return uVar1;
}

