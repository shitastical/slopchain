/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12e31c
 * address:    0x12e31c
 * size:       312 bytes, 94 instructions, 23 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12e31c @ 0012e31c
// undefined sub_12e31c()


undefined8 sub_12e31c(long *param_1,uint param_2)

{
  uint uVar1;
  long lVar2;
  long lVar3;
  int iVar4;
  long lVar5;
  long lVar6;
  int iVar7;
  int iVar8;
  ulong local_38;
  ulong local_30;
  
  if (param_1 == (long *)0x0) {
    return 0xfffffffe;
  }
  if (((param_1[7] == 0) || (4 < param_2)) || (param_1[3] == 0)) {
    return 0xfffffffe;
  }
  if ((int)param_1[4] != 0) {
    if (param_2 == 1) {
      param_2 = 2;
    }
    if (*(int *)(param_1[7] + 0x84) == 1) {
      if (param_2 == 4) {
        return 1;
      }
    }
    else {
      lVar2 = param_1[2];
      lVar3 = param_1[5];
      do {
        local_38 = (ulong)*(uint *)(param_1 + 1);
        local_30 = (ulong)*(uint *)(param_1 + 4);
        iVar4 = sub_12d93f(param_1[7],*param_1,&local_38,param_1[3],&local_30,param_2);
        *param_1 = *param_1 + (local_38 & 0xffffffff);
        iVar7 = (int)param_1[1] - (int)local_38;
        *(int *)(param_1 + 1) = iVar7;
        lVar6 = (local_38 & 0xffffffff) + param_1[2];
        uVar1 = *(uint *)(param_1[7] + 0x20);
        param_1[3] = param_1[3] + (local_30 & 0xffffffff);
        param_1[2] = lVar6;
        lVar5 = (local_30 & 0xffffffff) + param_1[5];
        param_1[0xc] = (ulong)uVar1;
        param_1[5] = lVar5;
        iVar8 = (int)param_1[4] - (int)local_30;
        *(int *)(param_1 + 4) = iVar8;
        if (iVar4 < 0) {
          return 0xfffffffe;
        }
        if (iVar4 == 1) {
          return 1;
        }
        if (iVar8 == 0) {
          return 0;
        }
      } while ((param_2 == 4) || (iVar7 != 0));
      if ((lVar5 != lVar3 || lVar6 != lVar2) || (param_2 != 0)) {
        return 0;
      }
    }
  }
  return 0xfffffffb;
}

