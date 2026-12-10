/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_sub_127894
 * address:    0x127894
 * size:       163 bytes, 53 instructions, 6 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   cheat
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_sub_127894 @ 00127894
// undefined cheat_sub_127894()


byte * cheat_sub_127894(byte *param_1,ulong *param_2)

{
  uint uVar1;
  uint uVar2;
  byte *pbVar3;
  uint uVar4;
  long lVar5;
  undefined4 *puVar6;
  byte abStack_128 [256];
  
  puVar6 = &DAT_00183648;
  pbVar3 = abStack_128;
  for (lVar5 = 0x40; lVar5 != 0; lVar5 = lVar5 + -1) {
    *(undefined4 *)pbVar3 = *puVar6;
    puVar6 = puVar6 + 1;
    pbVar3 = (byte *)((long)pbVar3 + 4);
  }
  uVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_1);
  *param_2 = (ulong)uVar1;
  pbVar3 = (byte *)(*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)();
  uVar2 = uVar1 & 1;
  uVar4 = uVar2;
  if ((uVar1 & 1) != 0) {
    *pbVar3 = abStack_128[*param_1];
  }
  for (; uVar2 < uVar1; uVar2 = uVar2 + 2) {
    pbVar3[uVar4] = abStack_128[param_1[uVar2]] << 4 | abStack_128[param_1[uVar2 + 1]];
    uVar4 = uVar4 + 1;
  }
  *param_2 = (ulong)(uVar1 + 1 >> 1);
  return pbVar3;
}

