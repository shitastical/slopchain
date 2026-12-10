/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_129aca
 * address:    0x129aca
 * size:       32 bytes, 10 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_129aca @ 00129aca
// undefined sub_129aca()


undefined8 sub_129aca(long param_1,ulong param_2)

{
  ulong uVar1;
  undefined8 uVar2;
  
  uVar1 = sub_129a94();
  uVar2 = 0;
  if (param_2 < uVar1) {
    uVar2 = *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x10) + param_2 * 8) + 8);
  }
  return uVar2;
}

