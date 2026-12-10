/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_105c09
 * address:    0x105c09
 * size:       95 bytes, 25 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_105c09 @ 00105c09
// undefined sub_105c09()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long sub_105c09(int param_1,undefined8 param_2,int param_3,long param_4)

{
  int iVar1;
  long lVar2;
  long *in_GS_OFFSET;
  long local_20;
  undefined8 local_18;
  long local_10;
  
  local_20 = (long)param_1;
  local_10 = (long)param_3;
  if (param_4 == 0) {
    param_4 = *in_GS_OFFSET;
  }
  *(undefined8 *)(param_4 + 0x398) = 0;
  local_18 = param_2;
  iVar1 = (*_DAT_0019c6e0)(param_4,&local_20);
  if (iVar1 == 0) {
    lVar2 = *(long *)(param_4 + 0x398);
  }
  else {
    lVar2 = (long)-iVar1;
  }
  return lVar2;
}

