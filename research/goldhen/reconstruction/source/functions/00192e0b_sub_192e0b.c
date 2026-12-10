/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_192e0b
 * address:    0x192e0b
 * size:       46 bytes, 14 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_192e0b @ 00192e0b
// undefined sub_192e0b()


/* WARNING: Removing unreachable block (ram,0x00192e16) */
/* WARNING: Removing unreachable block (ram,0x00192e20) */
/* WARNING: Removing unreachable block (ram,0x00192e38) */

undefined1  [16] sub_192e0b(undefined8 param_1,undefined8 param_2,ulong param_3)

{
  undefined1 auVar1 [16];
  
  syscall();
  auVar1._8_8_ = 0;
  auVar1._0_8_ = param_3;
  return auVar1 << 0x40;
}

