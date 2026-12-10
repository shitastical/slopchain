/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12b7b3
 * address:    0x12b7b3
 * size:       148 bytes, 40 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12b7b3 @ 0012b7b3
// undefined sub_12b7b3()


bool sub_12b7b3(long param_1)

{
  ulong uVar1;
  long lVar2;
  bool bVar3;
  
  if (*(long **)(param_1 + 0x98) != (long *)0x0) {
    **(long **)(param_1 + 0x98) = *(long *)(param_1 + 0xb0) - *(long *)(param_1 + 0x88);
  }
  if (*(long **)(param_1 + 0xa0) != (long *)0x0) {
    uVar1 = **(long **)(param_1 + 0xa0) - *(long *)(param_1 + 0xc0);
    if (*(uint *)(param_1 + 0x74) < uVar1) {
      uVar1 = (ulong)*(uint *)(param_1 + 0x74);
    }
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
              (*(long *)(param_1 + 0xc0) + *(long *)(param_1 + 0x90),
               param_1 + 0x392aa + (ulong)*(uint *)(param_1 + 0x70),uVar1);
    *(int *)(param_1 + 0x70) = *(int *)(param_1 + 0x70) + (int)uVar1;
    *(int *)(param_1 + 0x74) = *(int *)(param_1 + 0x74) - (int)uVar1;
    lVar2 = uVar1 + *(long *)(param_1 + 0xc0);
    *(long *)(param_1 + 0xc0) = lVar2;
    **(long **)(param_1 + 0xa0) = lVar2;
  }
  bVar3 = false;
  if (*(int *)(param_1 + 0x78) != 0) {
    bVar3 = *(int *)(param_1 + 0x74) == 0;
  }
  return bVar3;
}

