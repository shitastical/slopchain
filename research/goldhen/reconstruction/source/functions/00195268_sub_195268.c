/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_195268
 * address:    0x195268
 * size:       48 bytes, 12 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_195268 @ 00195268
// undefined sub_195268()


undefined8 * sub_195268(void)

{
  undefined8 *puVar1;
  undefined8 uVar2;
  
  puVar1 = (undefined8 *)(*DAT_00196ab4)(0x10);
  *(undefined4 *)(puVar1 + 1) = 0;
  uVar2 = (*DAT_00196ab4)(0xf0);
  *puVar1 = uVar2;
  return puVar1;
}

