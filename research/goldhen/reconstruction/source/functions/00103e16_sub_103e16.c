/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_103e16
 * address:    0x103e16
 * size:       95 bytes, 24 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_103e16 @ 00103e16
// undefined sub_103e16()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 sub_103e16(long param_1,long param_2,long param_3)

{
  undefined8 uVar1;
  undefined4 uVar2;
  
  uVar1 = *(undefined8 *)(param_1 + 0x168);
  (*_DAT_0019c8e8)(uVar1);
  uVar2 = (*_DAT_0019c908)(uVar1,param_2,(param_3 + 0x3fffU & 0xffffffffffffc000) + param_2);
  (*_DAT_0019c8e0)(uVar1);
  return uVar2;
}

