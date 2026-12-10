/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_125668
 * address:    0x125668
 * size:       109 bytes, 34 instructions, 8 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_125668 @ 00125668
// undefined sub_125668()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_125668(undefined8 param_1,int param_2,int *param_3,int *param_4,int *param_5)

{
  int iVar1;
  int local_20;
  int local_1c;
  
  local_20 = 0;
  local_1c = 0;
  iVar1 = (*ram0x0018a810)(param_1,(long)param_2,&local_20,&local_1c);
  if (iVar1 != -1) {
    if (param_3 != (int *)0x0) {
      *param_3 = local_20 - local_1c;
    }
    if (param_4 != (int *)0x0) {
      *param_4 = local_1c;
    }
    if (param_5 != (int *)0x0) {
      *param_5 = local_20;
    }
  }
  return;
}

