/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_127bea
 * address:    0x127bea
 * size:       72 bytes, 24 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_127bea @ 00127bea
// undefined sub_127bea()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool sub_127bea(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  int iVar1;
  
  iVar1 = (*ram0x0018a8b8)(param_1,0x202,0x1ff);
  if (-1 < iVar1) {
    (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._78_8_)(iVar1,param_2,param_3);
    (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._70_8_)(iVar1);
  }
  return -1 < iVar1;
}

