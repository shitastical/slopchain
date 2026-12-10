/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12aec7
 * address:    0x12aec7
 * size:       853 bytes, 237 instructions, 55 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12aec7 @ 0012aec7
// undefined sub_12aec7()


bool sub_12aec7(long param_1,int param_2)

{
  byte bVar1;
  ushort uVar2;
  int iVar3;
  undefined1 *puVar4;
  long lVar5;
  byte *pbVar6;
  byte *pbVar7;
  byte bVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  ulong uVar13;
  
  if (param_2 == 0) {
    sub_12a946();
  }
  else {
    lVar5 = 0;
    do {
      *(undefined1 *)(param_1 + 0x8f4a + lVar5) = 8;
      lVar5 = lVar5 + 1;
    } while (lVar5 != 0x90);
    lVar5 = 0;
    do {
      *(undefined1 *)(param_1 + 0x8fda + lVar5) = 9;
      lVar5 = lVar5 + 1;
    } while (lVar5 != 0x70);
    lVar5 = 0;
    do {
      *(undefined1 *)(param_1 + 0x904a + lVar5) = 7;
      lVar5 = lVar5 + 1;
    } while (lVar5 != 0x18);
    lVar5 = 0;
    do {
      *(undefined1 *)(param_1 + 0x9062 + lVar5) = 8;
      lVar5 = lVar5 + 1;
    } while (lVar5 != 8);
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(param_1 + 0x906a,5,0x20);
    sub_12a4e0(param_1,0,0x120,0xf,1);
    sub_12a4e0(param_1,1,0x20,0xf,1);
    *(uint *)(param_1 + 0x60) =
         *(uint *)(param_1 + 0x60) | 1 << ((byte)*(int *)(param_1 + 0x5c) & 0x1f);
    uVar9 = *(int *)(param_1 + 0x5c) + 2;
    while (*(uint *)(param_1 + 0x5c) = uVar9, 7 < uVar9) {
      puVar4 = *(undefined1 **)(param_1 + 0x40);
      if (puVar4 < *(undefined1 **)(param_1 + 0x48)) {
        *(undefined1 **)(param_1 + 0x40) = puVar4 + 1;
        *puVar4 = (char)*(undefined4 *)(param_1 + 0x60);
      }
      *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) >> 8;
      uVar9 = *(int *)(param_1 + 0x5c) - 8;
    }
  }
  pbVar7 = (byte *)(param_1 + 0x92aa);
  uVar9 = 1;
  while( true ) {
    iVar3 = *(int *)(param_1 + 0x5c);
    bVar8 = (byte)iVar3;
    if (*(byte **)(param_1 + 0x30) <= pbVar7) break;
    pbVar6 = pbVar7;
    if (uVar9 == 1) {
      pbVar6 = pbVar7 + 1;
      uVar9 = *pbVar7 | 0x100;
    }
    bVar1 = *pbVar6;
    uVar13 = (ulong)bVar1;
    if ((uVar9 & 1) == 0) {
      pbVar7 = pbVar6 + 1;
      bVar1 = *(byte *)(param_1 + 0x8f4a + uVar13);
      *(uint *)(param_1 + 0x60) =
           (uint)*(ushort *)(param_1 + 0x888a + uVar13 * 2) << (bVar8 & 0x1f) |
           *(uint *)(param_1 + 0x60);
      uVar10 = (uint)bVar1 + iVar3;
      while (*(uint *)(param_1 + 0x5c) = uVar10, 7 < uVar10) {
        puVar4 = *(undefined1 **)(param_1 + 0x40);
        if (puVar4 < *(undefined1 **)(param_1 + 0x48)) {
          *(undefined1 **)(param_1 + 0x40) = puVar4 + 1;
          *puVar4 = (char)*(undefined4 *)(param_1 + 0x60);
        }
        *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) >> 8;
        uVar10 = *(int *)(param_1 + 0x5c) - 8;
      }
    }
    else {
      pbVar7 = pbVar6 + 3;
      uVar2 = *(ushort *)(pbVar6 + 1);
      uVar10 = iVar3 + (uint)*(byte *)(param_1 + 0x8f4a +
                                      (ulong)*(ushort *)(&DAT_001846c8 + uVar13 * 2));
      *(uint *)(param_1 + 0x60) =
           (uint)*(ushort *)(param_1 + 0x888a + (ulong)*(ushort *)(&DAT_001846c8 + uVar13 * 2) * 2)
           << (bVar8 & 0x1f) | *(uint *)(param_1 + 0x60);
      while( true ) {
        *(uint *)(param_1 + 0x5c) = uVar10;
        if (uVar10 < 8) break;
        puVar4 = *(undefined1 **)(param_1 + 0x40);
        if (puVar4 < *(undefined1 **)(param_1 + 0x48)) {
          *(undefined1 **)(param_1 + 0x40) = puVar4 + 1;
          *puVar4 = (char)*(uint *)(param_1 + 0x60);
        }
        *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) >> 8;
        uVar10 = *(int *)(param_1 + 0x5c) - 8;
      }
      uVar11 = uVar10 + (byte)(&DAT_001845c8)[uVar13];
      *(uint *)(param_1 + 0x60) =
           ((uint)bVar1 & *(uint *)(&DAT_00184048 + (ulong)(byte)(&DAT_001845c8)[uVar13] * 4)) <<
           ((byte)uVar10 & 0x1f) | *(uint *)(param_1 + 0x60);
      while( true ) {
        *(uint *)(param_1 + 0x5c) = uVar11;
        if (uVar11 < 8) break;
        puVar4 = *(undefined1 **)(param_1 + 0x40);
        if (puVar4 < *(undefined1 **)(param_1 + 0x48)) {
          *(undefined1 **)(param_1 + 0x40) = puVar4 + 1;
          *puVar4 = (char)*(uint *)(param_1 + 0x60);
        }
        *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) >> 8;
        uVar11 = *(int *)(param_1 + 0x5c) - 8;
      }
      uVar10 = (uint)uVar2;
      if (uVar2 < 0x200) {
        bVar8 = (&DAT_001843c8)[uVar10];
        bVar1 = (&DAT_001841c8)[uVar10];
      }
      else {
        bVar8 = (&DAT_00184148)[uVar2 >> 8];
        bVar1 = (&DAT_001840c8)[uVar2 >> 8];
      }
      uVar12 = uVar11 + *(byte *)(param_1 + 0x906a + (ulong)bVar8);
      *(uint *)(param_1 + 0x60) =
           (uint)*(ushort *)(param_1 + 0x8aca + (ulong)bVar8 * 2) << ((byte)uVar11 & 0x1f) |
           *(uint *)(param_1 + 0x60);
      while( true ) {
        *(uint *)(param_1 + 0x5c) = uVar12;
        if (uVar12 < 8) break;
        puVar4 = *(undefined1 **)(param_1 + 0x40);
        if (puVar4 < *(undefined1 **)(param_1 + 0x48)) {
          *(undefined1 **)(param_1 + 0x40) = puVar4 + 1;
          *puVar4 = (char)*(uint *)(param_1 + 0x60);
        }
        *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) >> 8;
        uVar12 = *(int *)(param_1 + 0x5c) - 8;
      }
      *(uint *)(param_1 + 0x60) =
           (uVar10 & *(uint *)(&DAT_00184048 + (ulong)(uint)bVar1 * 4)) << ((byte)uVar12 & 0x1f) |
           *(uint *)(param_1 + 0x60);
      uVar12 = bVar1 + uVar12;
      while (*(uint *)(param_1 + 0x5c) = uVar12, 7 < uVar12) {
        puVar4 = *(undefined1 **)(param_1 + 0x40);
        if (puVar4 < *(undefined1 **)(param_1 + 0x48)) {
          *(undefined1 **)(param_1 + 0x40) = puVar4 + 1;
          *puVar4 = (char)*(undefined4 *)(param_1 + 0x60);
        }
        *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) >> 8;
        uVar12 = *(int *)(param_1 + 0x5c) - 8;
      }
    }
    uVar9 = uVar9 >> 1;
  }
  *(uint *)(param_1 + 0x60) =
       *(uint *)(param_1 + 0x60) | (uint)*(ushort *)(param_1 + 0x8a8a) << (bVar8 & 0x1f);
  uVar9 = (uint)*(byte *)(param_1 + 0x904a) + iVar3;
  while( true ) {
    *(uint *)(param_1 + 0x5c) = uVar9;
    puVar4 = *(undefined1 **)(param_1 + 0x40);
    if (uVar9 < 8) break;
    if (puVar4 < *(undefined1 **)(param_1 + 0x48)) {
      *(undefined1 **)(param_1 + 0x40) = puVar4 + 1;
      *puVar4 = (char)*(undefined4 *)(param_1 + 0x60);
    }
    *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) >> 8;
    uVar9 = *(int *)(param_1 + 0x5c) - 8;
  }
  return puVar4 < *(undefined1 **)(param_1 + 0x48);
}

