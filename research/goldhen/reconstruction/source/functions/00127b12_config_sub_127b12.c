/*
 * GoldHEN 2.4b18.14 reconstruction -- config_sub_127b12
 * address:    0x127b12
 * size:       39 bytes, 13 instructions, 3 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   config
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// config_sub_127b12 @ 00127b12
// undefined config_sub_127b12()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool config_sub_127b12(undefined8 param_1)

{
  int iVar1;
  
  iVar1 = (*ram0x0018a8b8)(param_1,0,0x1ff);
  if (-1 < iVar1) {
    (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._70_8_)();
  }
  return -1 < iVar1;
}

