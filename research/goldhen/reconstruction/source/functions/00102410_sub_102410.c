/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_102410
 * address:    0x102410
 * size:       62 bytes, 20 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_102410 @ 00102410
// undefined sub_102410()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_102410(ulong param_1,undefined8 param_2,undefined4 param_3)

{
  undefined4 *puVar1;
  
  puVar1 = (undefined4 *)((param_1 & 0xffffffff) * 0x30 + _DAT_0019c780);
  (*_DAT_0019c968)(puVar1,0,0x30);
  *puVar1 = param_3;
  *(undefined8 *)(puVar1 + 2) = param_2;
  puVar1[0xb] = 1;
  return;
}

