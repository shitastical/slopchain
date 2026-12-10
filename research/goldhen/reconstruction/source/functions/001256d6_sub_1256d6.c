/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1256d6
 * address:    0x1256d6
 * size:       400 bytes, 103 instructions, 21 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1256d6 @ 001256d6
// undefined sub_1256d6()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_1256d6(long param_1,long *param_2,long *param_3,long param_4)

{
  int iVar1;
  long lVar2;
  long lVar3;
  long lVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  long *plVar8;
  long lVar9;
  long lVar10;
  long *plVar11;
  long *plVar12;
  int iVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  long local_a0 [17];
  
  fVar7 = DAT_001887bc;
  fVar6 = DAT_001887b8;
  fVar5 = _DAT_001854d4;
  lVar10 = param_2[2];
  if ((0 < (int)lVar10) && (lVar4 = param_3[2], 0 < (int)lVar4)) {
    lVar2 = *param_3;
    plVar11 = param_2 + 3;
    iVar13 = 0;
    fVar17 = (float)param_3[1] / DAT_001887b4;
    fVar14 = (float)param_2[1] / DAT_001887b4;
    lVar3 = *param_2;
    do {
      iVar1 = *(int *)((long)plVar11 + 4);
      plVar8 = local_a0;
      lVar9 = 0;
      plVar12 = plVar8;
      do {
        if (*(int *)(param_1 + lVar9 * 4) == iVar1) {
          *plVar12 = (long)plVar11;
        }
        lVar9 = lVar9 + 1;
        plVar12 = plVar12 + 2;
      } while (lVar9 != 8);
      iVar13 = iVar13 + 1;
      plVar11 = plVar11 + 5;
    } while ((int)lVar10 != iVar13);
    param_3 = param_3 + 3;
    iVar13 = 0;
    do {
      iVar1 = *(int *)((long)param_3 + 4);
      lVar10 = 0;
      plVar11 = plVar8;
      do {
        if (*(int *)(param_1 + lVar10 * 4) == iVar1) {
          plVar11[1] = (long)param_3;
        }
        lVar10 = lVar10 + 1;
        plVar11 = plVar11 + 2;
      } while (lVar10 != 8);
      iVar13 = iVar13 + 1;
      param_3 = param_3 + 5;
    } while ((int)lVar4 != iVar13);
    lVar10 = 0;
    do {
      lVar4 = plVar8[1];
      lVar9 = *plVar8;
      fVar15 = (((float)*(long *)(lVar4 + 0x10) / fVar6 + (float)*(long *)(lVar4 + 8) +
                (float)*(long *)(lVar4 + 0x20) / fVar6 + (float)*(long *)(lVar4 + 0x18)) -
               ((float)*(long *)(lVar9 + 0x10) / fVar6 + (float)*(long *)(lVar9 + 8) +
               (float)*(long *)(lVar9 + 0x20) / fVar6 + (float)*(long *)(lVar9 + 0x18))) /
               ((fVar17 + (float)lVar2) - (fVar14 + (float)lVar3));
      fVar16 = fVar5;
      if ((fVar15 <= fVar5) && (fVar16 = fVar15, fVar15 < 0.0)) {
        fVar16 = 0.0;
      }
      plVar8 = plVar8 + 2;
      *(float *)(param_4 + lVar10 * 4) = (fVar5 - fVar16) * fVar7;
      lVar10 = lVar10 + 1;
    } while (lVar10 != 8);
  }
  return;
}

