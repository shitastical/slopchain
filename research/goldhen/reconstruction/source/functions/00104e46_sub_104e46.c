/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_104e46
 * address:    0x104e46
 * size:       203 bytes, 66 instructions, 13 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_104e46 @ 00104e46
// undefined sub_104e46()


undefined8 sub_104e46(undefined8 param_1,long param_2,long param_3)

{
  code *pcVar1;
  long lVar2;
  long *plVar3;
  ulong uVar4;
  int iVar5;
  long local_40 [2];
  
  iVar5 = 0;
  while( true ) {
    if ((int)(uint)*(ushort *)(param_2 + 0x3c) <= iVar5) {
      return 0;
    }
    if ((*(long *)(param_2 + 0x28) == 0) ||
       (lVar2 = *(long *)(param_2 + 0x28) + param_2, lVar2 == 0)) break;
    lVar2 = (int)((uint)*(ushort *)(param_2 + 0x3a) * iVar5) + lVar2;
    if (*(int *)(lVar2 + 4) == 4) {
      for (uVar4 = 0; uVar4 < *(ulong *)(lVar2 + 0x20) / *(ulong *)(lVar2 + 0x38); uVar4 = uVar4 + 1
          ) {
        plVar3 = (long *)(*(long *)(lVar2 + 0x18) + param_2 + uVar4 * 0x18);
        if ((int)plVar3[1] == 8) {
          local_40[0] = plVar3[2] + param_3;
          sub_103d36(param_1,*plVar3 + param_3,8,local_40,0);
        }
      }
    }
    iVar5 = iVar5 + 1;
  }
                    /* WARNING: Does not return */
  pcVar1 = (code *)invalidInstructionException();
  (*pcVar1)();
}

