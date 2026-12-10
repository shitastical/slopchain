/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_sub_127da2
 * address:    0x127da2
 * size:       58 bytes, 25 instructions, 6 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   cheat
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_sub_127da2 @ 00127da2
// undefined cheat_sub_127da2()


undefined8 cheat_sub_127da2(long param_1,char param_2,undefined8 param_3)

{
  int iVar1;
  long lVar2;
  int iVar3;
  
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)();
  iVar3 = 0;
  for (lVar2 = 0; (int)lVar2 < iVar1; lVar2 = lVar2 + 1) {
    if (*(char *)(param_1 + lVar2) != param_2) {
      *(char *)(iVar3 + param_1) = *(char *)(param_1 + lVar2);
      iVar3 = iVar3 + 1;
    }
  }
  *(char *)(iVar3 + param_1) = '\0';
  return param_3;
}

