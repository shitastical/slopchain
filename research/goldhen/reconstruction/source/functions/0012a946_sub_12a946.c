/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12a946
 * address:    0x12a946
 * size:       1409 bytes, 384 instructions, 102 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12a946 @ 0012a946
// undefined sub_12a946()


void sub_12a946(long param_1)

{
  short *psVar1;
  byte bVar2;
  char cVar3;
  undefined1 *puVar4;
  ulong uVar5;
  byte bVar6;
  byte bVar7;
  int iVar8;
  uint uVar9;
  long lVar10;
  ulong uVar11;
  byte *pbVar12;
  uint uVar13;
  uint uVar14;
  int iVar15;
  int iVar16;
  uint uVar17;
  bool bVar18;
  byte local_2a8 [320];
  byte local_168 [320];
  
  *(undefined2 *)(param_1 + 0x83ca) = 1;
  sub_12a4e0(param_1,0,0x120,0xf,0);
  sub_12a4e0(param_1,1,0x20,0xf,0);
  lVar10 = 0x11e;
  do {
    iVar16 = (int)lVar10;
    if (*(char *)(param_1 + 0x8f49 + lVar10) != '\0') goto LAB_0012a9b2;
    lVar10 = lVar10 + -1;
  } while (lVar10 != 0x101);
  iVar16 = 0x101;
LAB_0012a9b2:
  lVar10 = 0x1e;
  do {
    iVar15 = (int)lVar10;
    if (*(char *)(param_1 + 0x9069 + lVar10) != '\0') goto LAB_0012a9d1;
    lVar10 = lVar10 + -1;
  } while (lVar10 != 1);
  iVar15 = 1;
LAB_0012a9d1:
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
            (local_2a8,param_1 + 0x8f4a,(long)iVar16);
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
            (local_2a8 + iVar16,param_1 + 0x906a,(long)iVar15);
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(param_1 + 0x864a,0,0x26);
  lVar10 = 0;
  uVar14 = 0;
  uVar13 = 0;
  uVar11 = 0;
  bVar7 = 0xff;
  do {
    bVar2 = local_2a8[lVar10];
    iVar8 = (int)uVar11;
    if (bVar2 == 0) {
      if (uVar14 != 0) {
        if (uVar14 < 3) {
          psVar1 = (short *)(param_1 + 0x864a + (ulong)bVar7 * 2);
          *psVar1 = *psVar1 + (short)uVar14;
          for (; (int)uVar11 != uVar14 + iVar8; uVar11 = (ulong)((int)uVar11 + 1)) {
            local_168[uVar11] = bVar7;
          }
        }
        else {
          local_168[uVar11] = 0x10;
          *(short *)(param_1 + 0x866a) = *(short *)(param_1 + 0x866a) + 1;
          local_168[iVar8 + 1] = (char)uVar14 - 3;
          uVar11 = (ulong)(iVar8 + 2);
        }
      }
      uVar13 = uVar13 + 1;
      uVar14 = 0;
      if (uVar13 == 0x8a) {
        iVar8 = (int)uVar11;
        local_168[uVar11] = 0x12;
        *(short *)(param_1 + 0x866e) = *(short *)(param_1 + 0x866e) + 1;
        uVar11 = (ulong)(iVar8 + 2);
        local_168[iVar8 + 1] = 0x7f;
        goto LAB_0012aba5;
      }
    }
    else {
      uVar5 = uVar11;
      if (uVar13 != 0) {
        if (uVar13 < 3) {
          *(short *)(param_1 + 0x864a) = *(short *)(param_1 + 0x864a) + (short)uVar13;
          for (; uVar5 = (ulong)(iVar8 + uVar13), (uint)uVar11 != iVar8 + uVar13;
              uVar11 = (ulong)((uint)uVar11 + 1)) {
            local_168[uVar11] = 0;
          }
        }
        else {
          if (uVar13 < 0xb) {
            local_168[uVar11] = 0x11;
            *(short *)(param_1 + 0x866c) = *(short *)(param_1 + 0x866c) + 1;
            bVar6 = (char)uVar13 - 3;
          }
          else {
            *(short *)(param_1 + 0x866e) = *(short *)(param_1 + 0x866e) + 1;
            local_168[uVar11] = 0x12;
            bVar6 = (char)uVar13 - 0xb;
          }
          local_168[iVar8 + 1] = bVar6;
          uVar5 = (ulong)(iVar8 + 2);
        }
      }
      uVar11 = uVar5;
      iVar8 = (int)uVar11;
      if (bVar2 == bVar7) {
        uVar14 = uVar14 + 1;
        if (uVar14 != 6) goto LAB_0012aba5;
        local_168[uVar11] = 0x10;
        *(short *)(param_1 + 0x866a) = *(short *)(param_1 + 0x866a) + 1;
        uVar13 = iVar8 + 2;
        local_168[iVar8 + 1] = 3;
      }
      else {
        if (uVar14 != 0) {
          if (uVar14 < 3) {
            psVar1 = (short *)(param_1 + 0x864a + (ulong)bVar7 * 2);
            *psVar1 = *psVar1 + (short)uVar14;
            for (; (int)uVar11 != uVar14 + iVar8; uVar11 = (ulong)((int)uVar11 + 1)) {
              local_168[uVar11] = bVar7;
            }
          }
          else {
            local_168[uVar11] = 0x10;
            *(short *)(param_1 + 0x866a) = *(short *)(param_1 + 0x866a) + 1;
            local_168[iVar8 + 1] = (char)uVar14 - 3;
            uVar11 = (ulong)(iVar8 + 2);
          }
        }
        local_168[uVar11] = bVar2;
        psVar1 = (short *)(param_1 + 0x864a + (ulong)bVar2 * 2);
        *psVar1 = *psVar1 + 1;
        uVar13 = (int)uVar11 + 1;
      }
      uVar11 = (ulong)uVar13;
      uVar14 = 0;
LAB_0012aba5:
      uVar13 = 0;
    }
    lVar10 = lVar10 + 1;
    bVar7 = bVar2;
  } while ((uint)lVar10 < (uint)(iVar16 + iVar15));
  uVar9 = (uint)uVar11;
  if (uVar14 == 0) {
    uVar17 = uVar9;
    if (uVar13 != 0) {
      if (uVar13 < 3) {
        *(short *)(param_1 + 0x864a) = *(short *)(param_1 + 0x864a) + (short)uVar13;
        uVar17 = uVar9 + uVar13;
        for (; (uint)uVar11 != uVar17; uVar11 = (ulong)((uint)uVar11 + 1)) {
          local_168[uVar11] = 0;
        }
      }
      else {
        uVar17 = uVar9 + 2;
        if (uVar13 < 0xb) {
          local_168[uVar11] = 0x11;
          *(short *)(param_1 + 0x866c) = *(short *)(param_1 + 0x866c) + 1;
          bVar7 = (char)uVar13 - 3;
        }
        else {
          *(short *)(param_1 + 0x866e) = *(short *)(param_1 + 0x866e) + 1;
          local_168[uVar11] = 0x12;
          bVar7 = (char)uVar13 - 0xb;
        }
        local_168[uVar9 + 1] = bVar7;
      }
    }
  }
  else if (uVar14 < 3) {
    psVar1 = (short *)(param_1 + 0x864a + (ulong)bVar2 * 2);
    *psVar1 = *psVar1 + (short)uVar14;
    for (; uVar17 = uVar9 + uVar14, (uint)uVar11 != uVar9 + uVar14;
        uVar11 = (ulong)((uint)uVar11 + 1)) {
      local_168[uVar11] = bVar2;
    }
  }
  else {
    local_168[uVar11] = 0x10;
    *(short *)(param_1 + 0x866a) = *(short *)(param_1 + 0x866a) + 1;
    local_168[uVar9 + 1] = (char)uVar14 - 3;
    uVar17 = uVar9 + 2;
  }
  sub_12a4e0(param_1,2,0x13,7,0);
  *(uint *)(param_1 + 0x60) =
       *(uint *)(param_1 + 0x60) | 2 << ((byte)*(int *)(param_1 + 0x5c) & 0x1f);
  uVar13 = *(int *)(param_1 + 0x5c) + 2;
  while( true ) {
    *(uint *)(param_1 + 0x5c) = uVar13;
    if (uVar13 < 8) break;
    puVar4 = *(undefined1 **)(param_1 + 0x40);
    if (puVar4 < *(undefined1 **)(param_1 + 0x48)) {
      *(undefined1 **)(param_1 + 0x40) = puVar4 + 1;
      *puVar4 = (char)*(uint *)(param_1 + 0x60);
    }
    *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) >> 8;
    uVar13 = *(int *)(param_1 + 0x5c) - 8;
  }
  uVar14 = uVar13 + 5;
  *(uint *)(param_1 + 0x60) = iVar16 + -0x101 << ((byte)uVar13 & 0x1f) | *(uint *)(param_1 + 0x60);
  while( true ) {
    *(uint *)(param_1 + 0x5c) = uVar14;
    if (uVar14 < 8) break;
    puVar4 = *(undefined1 **)(param_1 + 0x40);
    if (puVar4 < *(undefined1 **)(param_1 + 0x48)) {
      *(undefined1 **)(param_1 + 0x40) = puVar4 + 1;
      *puVar4 = (char)*(uint *)(param_1 + 0x60);
    }
    *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) >> 8;
    uVar14 = *(int *)(param_1 + 0x5c) - 8;
  }
  uVar13 = uVar14 + 5;
  *(uint *)(param_1 + 0x60) = iVar15 + -1 << ((byte)uVar14 & 0x1f) | *(uint *)(param_1 + 0x60);
  while( true ) {
    *(uint *)(param_1 + 0x5c) = uVar13;
    if (uVar13 < 8) break;
    puVar4 = *(undefined1 **)(param_1 + 0x40);
    if (puVar4 < *(undefined1 **)(param_1 + 0x48)) {
      *(undefined1 **)(param_1 + 0x40) = puVar4 + 1;
      *puVar4 = (char)*(uint *)(param_1 + 0x60);
    }
    *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) >> 8;
    uVar13 = *(int *)(param_1 + 0x5c) - 8;
  }
  lVar10 = 0x12;
  do {
    iVar16 = (int)lVar10;
    if (*(char *)(param_1 + 0x918a + (ulong)(byte)(&DAT_00184098)[lVar10]) != '\0')
    goto LAB_0012ad5c;
    bVar18 = lVar10 != 0;
    lVar10 = lVar10 + -1;
  } while (bVar18);
  iVar16 = -1;
LAB_0012ad5c:
  if (iVar16 < 3) {
    iVar16 = 3;
  }
  *(uint *)(param_1 + 0x60) = iVar16 + -3 << ((byte)uVar13 & 0x1f) | *(uint *)(param_1 + 0x60);
  uVar13 = uVar13 + 4;
  while (*(uint *)(param_1 + 0x5c) = uVar13, 7 < uVar13) {
    puVar4 = *(undefined1 **)(param_1 + 0x40);
    if (puVar4 < *(undefined1 **)(param_1 + 0x48)) {
      *(undefined1 **)(param_1 + 0x40) = puVar4 + 1;
      *puVar4 = (char)*(undefined4 *)(param_1 + 0x60);
    }
    *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) >> 8;
    uVar13 = *(int *)(param_1 + 0x5c) - 8;
  }
  lVar10 = 0;
  do {
    *(uint *)(param_1 + 0x60) =
         *(uint *)(param_1 + 0x60) |
         (uint)*(byte *)(param_1 + 0x918a + (ulong)(byte)(&DAT_00184098)[lVar10]) <<
         ((byte)*(int *)(param_1 + 0x5c) & 0x1f);
    uVar13 = *(int *)(param_1 + 0x5c) + 3;
    while (*(uint *)(param_1 + 0x5c) = uVar13, 7 < uVar13) {
      puVar4 = *(undefined1 **)(param_1 + 0x40);
      if (puVar4 < *(undefined1 **)(param_1 + 0x48)) {
        *(undefined1 **)(param_1 + 0x40) = puVar4 + 1;
        *puVar4 = (char)*(undefined4 *)(param_1 + 0x60);
      }
      *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) >> 8;
      uVar13 = *(int *)(param_1 + 0x5c) - 8;
    }
    lVar10 = lVar10 + 1;
  } while ((int)lVar10 <= iVar16);
  uVar11 = 0;
  do {
    pbVar12 = local_168 + uVar11;
    do {
      uVar13 = (uint)uVar11;
      if (uVar17 <= uVar13) {
        return;
      }
      bVar7 = *pbVar12;
      uVar11 = (ulong)(uVar13 + 1);
      bVar2 = *(byte *)(param_1 + 0x918a + (ulong)bVar7);
      *(uint *)(param_1 + 0x60) =
           *(uint *)(param_1 + 0x60) |
           (uint)*(ushort *)(param_1 + 0x8d0a + (ulong)bVar7 * 2) <<
           ((byte)*(int *)(param_1 + 0x5c) & 0x1f);
      uVar14 = *(int *)(param_1 + 0x5c) + (uint)bVar2;
      while (*(uint *)(param_1 + 0x5c) = uVar14, 7 < uVar14) {
        puVar4 = *(undefined1 **)(param_1 + 0x40);
        if (puVar4 < *(undefined1 **)(param_1 + 0x48)) {
          *(undefined1 **)(param_1 + 0x40) = puVar4 + 1;
          *puVar4 = (char)*(undefined4 *)(param_1 + 0x60);
        }
        *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) >> 8;
        uVar14 = *(int *)(param_1 + 0x5c) - 8;
      }
      pbVar12 = pbVar12 + 1;
    } while (bVar7 < 0x10);
    pbVar12 = local_168 + uVar11;
    cVar3 = (&DAT_00188e74)[bVar7 - 0x10];
    uVar11 = (ulong)(uVar13 + 2);
    *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) | (uint)*pbVar12 << ((byte)uVar14 & 0x1f);
    uVar14 = (int)cVar3 + uVar14;
    while (*(uint *)(param_1 + 0x5c) = uVar14, 7 < uVar14) {
      puVar4 = *(undefined1 **)(param_1 + 0x40);
      if (puVar4 < *(undefined1 **)(param_1 + 0x48)) {
        *(undefined1 **)(param_1 + 0x40) = puVar4 + 1;
        *puVar4 = (char)*(undefined4 *)(param_1 + 0x60);
      }
      *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) >> 8;
      uVar14 = *(int *)(param_1 + 0x5c) - 8;
    }
  } while( true );
}

