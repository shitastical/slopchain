/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12a4e0
 * address:    0x12a4e0
 * size:       1126 bytes, 320 instructions, 76 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12a4e0 @ 0012a4e0
// undefined sub_12a4e0()


/* WARNING: Type propagation algorithm not settling */

void sub_12a4e0(long param_1,int param_2,int param_3,int param_4,int param_5)

{
  int *piVar1;
  int *piVar2;
  byte *pbVar3;
  ushort uVar4;
  char cVar5;
  ushort *puVar6;
  long lVar7;
  long lVar8;
  ushort *puVar9;
  ulong uVar10;
  uint uVar11;
  int iVar12;
  long lVar13;
  uint *puVar14;
  ushort *puVar15;
  int iVar16;
  uint uVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  ulong uVar21;
  uint uVar22;
  int iStack_15c0;
  int local_15bc [33];
  uint auStack_1538 [256];
  ushort local_1138 [576];
  ushort local_cb8 [576];
  uint local_838 [256];
  uint local_438 [258];
  
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_15bc,0,0x84);
  lVar7 = (long)param_2;
  if (param_5 == 0) {
    uVar17 = 0;
    lVar8 = 0;
    do {
      uVar4 = *(ushort *)(param_1 + 0x81ca + lVar7 * 0x240 + lVar8 * 2);
      if (uVar4 != 0) {
        lVar13 = (long)(int)uVar17;
        uVar17 = uVar17 + 1;
        local_1138[lVar13 * 2] = uVar4;
        local_1138[lVar13 * 2 + 1] = (ushort)lVar8;
      }
      lVar8 = lVar8 + 1;
    } while ((int)lVar8 < param_3);
    puVar14 = local_838;
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(puVar14,0,0x800);
    for (lVar8 = 0; (uint)lVar8 < uVar17; lVar8 = lVar8 + 1) {
      uVar4 = local_1138[lVar8 * 2];
      local_838[(byte)uVar4] = local_838[(byte)uVar4] + 1;
      local_838[(uVar4 >> 8) + 0x100] = local_838[(uVar4 >> 8) + 0x100] + 1;
    }
    iVar20 = 0;
    puVar6 = local_1138;
    puVar9 = local_cb8;
    do {
      puVar15 = puVar9;
      puVar9 = puVar6;
      lVar8 = 0;
      iVar18 = 0;
      do {
        *(int *)((long)auStack_1538 + lVar8) = iVar18;
        iVar18 = iVar18 + *(int *)((long)puVar14 + lVar8);
        lVar8 = lVar8 + 4;
      } while (lVar8 != 0x400);
      for (lVar8 = 0; (uint)lVar8 < uVar17; lVar8 = lVar8 + 1) {
        uVar22 = (int)(uint)puVar9[lVar8 * 2] >> ((char)iVar20 * '\b' & 0x1fU) & 0xff;
        uVar11 = auStack_1538[uVar22];
        auStack_1538[uVar22] = uVar11 + 1;
        *(undefined4 *)(puVar15 + (ulong)uVar11 * 2) = *(undefined4 *)(puVar9 + lVar8 * 2);
      }
      iVar20 = iVar20 + 1;
      puVar14 = puVar14 + 0x100;
      puVar6 = puVar15;
    } while (iVar20 != (uVar17 != local_438[0]) + 1);
    if (uVar17 != 0) {
      if (uVar17 == 1) {
        *puVar15 = 1;
      }
      else {
        iVar18 = 0;
        *puVar15 = *puVar15 + puVar15[2];
        iVar20 = 2;
        lVar8 = 1;
        while( true ) {
          iVar12 = uVar17 - 1;
          if (iVar12 <= (int)lVar8) break;
          lVar13 = (long)iVar18;
          uVar4 = puVar15[lVar13 * 2];
          if ((iVar20 < (int)uVar17) && (puVar15[(long)iVar20 * 2] <= uVar4)) {
            puVar15[lVar8 * 2] = puVar15[(long)iVar20 * 2];
            iVar20 = iVar20 + 1;
          }
          else {
            puVar15[lVar8 * 2] = uVar4;
            iVar18 = iVar18 + 1;
            puVar15[lVar13 * 2] = (ushort)lVar8;
          }
          if ((iVar20 < (int)uVar17) &&
             (((int)lVar8 <= iVar18 || (puVar15[(long)iVar20 * 2] <= puVar15[(long)iVar18 * 2])))) {
            puVar15[lVar8 * 2] = puVar15[lVar8 * 2] + puVar15[(long)iVar20 * 2];
            iVar20 = iVar20 + 1;
          }
          else {
            lVar13 = (long)iVar18;
            iVar18 = iVar18 + 1;
            puVar15[lVar8 * 2] = puVar15[lVar8 * 2] + puVar15[lVar13 * 2];
            puVar15[lVar13 * 2] = (ushort)lVar8;
          }
          lVar8 = lVar8 + 1;
        }
        puVar15[(long)(int)uVar17 * 2 + -4] = 0;
        for (lVar8 = (long)(int)(uVar17 - 3); (int)lVar8 != -1; lVar8 = lVar8 + -1) {
          puVar15[lVar8 * 2] = puVar15[(ulong)puVar15[lVar8 * 2] * 2] + 1;
        }
        uVar10 = (ulong)(uVar17 - 2);
        iVar20 = 1;
        uVar11 = 0;
        do {
          iVar18 = (int)uVar10;
          uVar21 = (ulong)iVar18;
          while( true ) {
            iVar19 = (int)uVar21;
            iVar16 = iVar18 - iVar19;
            uVar10 = uVar21 & 0xffffffff;
            if ((iVar19 == -1) || (puVar15[uVar21 * 2] != uVar11)) break;
            uVar21 = uVar21 - 1;
          }
          for (lVar8 = (long)iVar12; iVar16 < (iVar20 - iVar12) + (int)lVar8; lVar8 = lVar8 + -1) {
            puVar15[lVar8 * 2] = (ushort)uVar11;
          }
          iVar18 = (iVar18 - iVar19) - iVar20;
          if (iVar20 < iVar16) {
            iVar18 = 0;
          }
          uVar11 = uVar11 + 1;
          iVar12 = iVar12 + iVar18;
          iVar20 = iVar16 * 2;
        } while (iVar16 != 0);
      }
      for (lVar8 = 0; (int)lVar8 < (int)uVar17; lVar8 = lVar8 + 1) {
        local_15bc[puVar15[lVar8 * 2]] = local_15bc[puVar15[lVar8 * 2]] + 1;
      }
      if (uVar17 != 1) {
        lVar13 = (long)param_4;
        piVar1 = local_15bc + lVar13;
        lVar8 = (long)(param_4 + 1);
        do {
          piVar2 = local_15bc + lVar8;
          lVar8 = lVar8 + 1;
          *piVar1 = *piVar1 + *piVar2;
        } while ((int)lVar8 < 0x21);
        uVar11 = 0;
        do {
          piVar2 = local_15bc + lVar13;
          cVar5 = (char)lVar13;
          lVar13 = lVar13 + -1;
          uVar11 = uVar11 + (*piVar2 << ((byte)param_4 - cVar5 & 0x1f));
        } while (0 < (int)lVar13);
        for (; (ulong)uVar11 != 1L << ((byte)param_4 & 0x3f); uVar11 = uVar11 - 1) {
          *piVar1 = *piVar1 + -1;
          lVar8 = (long)(param_4 + -1);
          do {
            if (local_15bc[lVar8] != 0) {
              local_15bc[lVar8] = local_15bc[lVar8] + -1;
              local_15bc[lVar8 + 1] = local_15bc[lVar8 + 1] + 2;
              break;
            }
            lVar8 = lVar8 + -1;
          } while (lVar8 != 0);
        }
      }
    }
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)
              (param_1 + 0x8f4a + lVar7 * 0x120,0,0x120);
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)
              (param_1 + 0x888a + lVar7 * 0x240,0,0x240);
    lVar7 = 1;
    do {
      iVar20 = local_15bc[lVar7];
      for (lVar8 = (long)(int)uVar17; 0 < (int)((iVar20 - uVar17) + (int)lVar8); lVar8 = lVar8 + -1)
      {
        *(char *)((ulong)puVar15[lVar8 * 2 + -1] + 0x8f4a + (long)param_2 * 0x120 + param_1) =
             (char)lVar7;
      }
      if (iVar20 < 0) {
        iVar20 = 0;
      }
      lVar7 = lVar7 + 1;
      uVar17 = uVar17 - iVar20;
    } while ((int)lVar7 <= param_4);
  }
  else {
    lVar8 = 0;
    do {
      pbVar3 = (byte *)(lVar7 * 0x120 + param_1 + 0x8f4a + lVar8);
      lVar8 = lVar8 + 1;
      local_15bc[*pbVar3] = local_15bc[*pbVar3] + 1;
    } while ((int)lVar8 < param_3);
  }
  local_838[1] = 0;
  lVar7 = 2;
  uVar17 = 0;
  do {
    uVar17 = (uVar17 + (&iStack_15c0)[lVar7]) * 2;
    local_838[lVar7] = uVar17;
    lVar7 = lVar7 + 1;
  } while ((int)lVar7 <= param_4);
  iVar20 = 0;
  lVar7 = (long)param_2 * 0x120 + param_1;
  do {
    uVar10 = (ulong)*(byte *)(lVar7 + 0x8f4a);
    if (*(byte *)(lVar7 + 0x8f4a) != 0) {
      uVar17 = local_838[uVar10];
      local_838[uVar10] = uVar17 + 1;
      uVar11 = 0;
      do {
        uVar22 = uVar17 & 1;
        uVar17 = uVar17 >> 1;
        uVar11 = uVar11 * 2 | uVar22;
        uVar22 = (int)uVar10 - 1;
        uVar10 = (ulong)uVar22;
      } while (uVar22 != 0);
      *(short *)((0x888a - param_1) + lVar7 * 2) = (short)uVar11;
    }
    iVar20 = iVar20 + 1;
    lVar7 = lVar7 + 1;
  } while (param_3 != iVar20);
  return;
}

