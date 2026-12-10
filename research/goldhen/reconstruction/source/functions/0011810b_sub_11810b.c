/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11810b
 * address:    0x11810b
 * size:       44 bytes, 16 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11810b @ 0011810b
// undefined sub_11810b()


undefined8 sub_11810b(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  long lVar1;
  
  lVar1 = sub_117a5b();
  if ((lVar1 != 0) && (lVar1 = sub_117aa0(lVar1,param_3), lVar1 != 0)) {
    return *(undefined8 *)(lVar1 + 8);
  }
  return 0;
}

