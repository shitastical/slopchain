/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_105c68
 * address:    0x105c68
 * size:       94 bytes, 25 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_105c68 @ 00105c68
// undefined sub_105c68()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long sub_105c68(int param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,long param_5)

{
  int iVar1;
  long lVar2;
  long *in_GS_OFFSET;
  long local_28;
  undefined8 local_20;
  undefined8 local_18;
  undefined8 local_10;
  
  local_28 = (long)param_1;
  if (param_5 == 0) {
    param_5 = *in_GS_OFFSET;
  }
  *(undefined8 *)(param_5 + 0x398) = 0;
  local_20 = param_2;
  local_18 = param_3;
  local_10 = param_4;
  iVar1 = (*_DAT_0019c6d8)(param_5,&local_28);
  if (iVar1 == 0) {
    lVar2 = *(long *)(param_5 + 0x398);
  }
  else {
    lVar2 = (long)-iVar1;
  }
  return lVar2;
}

