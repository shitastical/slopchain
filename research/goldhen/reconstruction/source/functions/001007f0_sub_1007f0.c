/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1007f0
 * address:    0x1007f0
 * size:       115 bytes, 28 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1007f0 @ 001007f0
// undefined sub_1007f0()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_1007f0(long param_1)

{
  undefined8 uVar1;
  int iVar2;
  undefined8 uVar3;
  undefined8 *in_GS_OFFSET;
  
  uVar3 = 0x800f0a25;
  uVar1 = *in_GS_OFFSET;
  (*_DAT_0019c8d0)(uVar1,_DAT_0019c778,0);
  iVar2 = (*_DAT_0019c850)(param_1 + 0x10,param_1 + 0x10,0x90,&LAB_0019a7a0,0x80);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  (*_DAT_0019c8c8)(uVar1,_DAT_0019c778);
  return uVar3;
}

