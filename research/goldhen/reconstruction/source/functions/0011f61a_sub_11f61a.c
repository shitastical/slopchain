/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11f61a
 * address:    0x11f61a
 * size:       99 bytes, 29 instructions, 9 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11f61a @ 0011f61a
// undefined sub_11f61a()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_11f61a(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  
  puVar2 = DAT_0018aa08;
  while (puVar2 != (undefined8 *)0x0) {
    puVar1 = (undefined8 *)*puVar2;
    if ((long *)puVar2[2] != (long *)0x0) {
      if (*(long *)puVar2[2] != 0) {
        (*ram0x0018a690)();
      }
      if (puVar2[2] != 0) {
        sub_11c095();
      }
    }
    sub_11c095(puVar2);
    puVar2 = puVar1;
  }
  DAT_0018aa08 = (undefined8 *)0x0;
  DAT_0018aa10 = 0;
  return param_3;
}

