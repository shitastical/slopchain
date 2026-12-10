/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_119990
 * address:    0x119990
 * size:       154 bytes, 44 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_119990 @ 00119990
// undefined sub_119990()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_119990(undefined8 param_1,undefined8 param_2,undefined8 param_3,long param_4,
                 undefined8 param_5)

{
  int iVar1;
  long lVar2;
  undefined4 *puVar3;
  undefined8 local_128;
  undefined4 local_120 [62];
  
  local_128 = 0;
  puVar3 = local_120;
  for (lVar2 = 0x3e; lVar2 != 0; lVar2 = lVar2 + -1) {
    *puVar3 = 0;
    puVar3 = puVar3 + 1;
  }
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)(param_4,s__user__00185706,6)
  ;
  if (iVar1 == 0) {
    param_4 = param_4 + 5;
  }
  (*ram0x0018a668)(&local_128,0x100,s__s_s_s_s_s_0018570d,param_1,param_2,param_3,param_4,param_5);
  sub_11bc08(&local_128);
  return;
}

