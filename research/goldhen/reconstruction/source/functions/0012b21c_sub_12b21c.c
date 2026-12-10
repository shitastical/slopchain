/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12b21c
 * address:    0x12b21c
 * size:       1431 bytes, 429 instructions, 112 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12b21c @ 0012b21c
// undefined sub_12b21c()


undefined4 sub_12b21c(long *param_1,int param_2)

{
  undefined4 uVar1;
  undefined1 *puVar2;
  code *pcVar3;
  byte bVar4;
  int iVar5;
  long lVar6;
  ulong uVar7;
  uint uVar8;
  bool bVar9;
  long lVar10;
  uint uVar11;
  int iVar12;
  ulong uVar13;
  
  bVar9 = false;
  if ((*(byte *)((long)param_1 + 0x12) & 8) != 0) {
    bVar9 = (uint)(*(int *)((long)param_1 + 0x24) - (int)param_1[0xb]) <=
            *(uint *)((long)param_1 + 0x2c);
  }
  if ((*param_1 == 0) && (0x14ccb < (ulong)(*(long *)param_1[0x14] - param_1[0x18]))) {
    lVar10 = param_1[0x18] + param_1[0x12];
  }
  else {
    lVar10 = (long)param_1 + 0x392aa;
  }
  param_1[8] = lVar10;
  param_1[9] = lVar10 + 0x14cbc;
  param_1[0xe] = 0;
  *(byte *)param_1[7] = (byte)((int)(uint)*(byte *)param_1[7] >> ((byte)(int)param_1[10] & 0x1f));
  param_1[6] = param_1[6] - (ulong)((int)param_1[10] == 8);
  if (((*(uint *)(param_1 + 2) >> 0xc & 1) != 0) && (*(int *)((long)param_1 + 0x7c) == 0)) {
    lVar6 = 0;
    do {
      if ((&DAT_00184008)[lVar6] == (*(uint *)(param_1 + 2) & 0xfff)) {
        bVar4 = 0;
        uVar11 = (uint)lVar6;
        if ((1 < uVar11) && (bVar4 = 1, 5 < uVar11)) {
          bVar4 = (uVar11 != 6) + 2;
        }
        goto LAB_0012b308;
      }
      lVar6 = lVar6 + 1;
    } while (lVar6 != 0xb);
    bVar4 = 3;
LAB_0012b308:
    uVar7 = (ulong)bVar4 << 6 | 0x7800;
    *(uint *)(param_1 + 0xc) =
         *(uint *)(param_1 + 0xc) | 0x78 << ((byte)*(int *)((long)param_1 + 0x5c) & 0x1f);
    uVar11 = *(int *)((long)param_1 + 0x5c) + 8;
    while( true ) {
      *(uint *)((long)param_1 + 0x5c) = uVar11;
      puVar2 = (undefined1 *)param_1[8];
      if (uVar11 < 8) break;
      if (puVar2 < (undefined1 *)param_1[9]) {
        param_1[8] = (long)(puVar2 + 1);
        *puVar2 = (char)*(uint *)(param_1 + 0xc);
      }
      *(uint *)(param_1 + 0xc) = *(uint *)(param_1 + 0xc) >> 8;
      uVar11 = *(int *)((long)param_1 + 0x5c) - 8;
    }
    *(uint *)((long)param_1 + 0x5c) = uVar11 + 8;
    *(uint *)(param_1 + 0xc) =
         (((int)uVar7 + 0x1f) - (int)(uVar7 % 0x1f) & 0xffU) << ((byte)uVar11 & 0x1f) |
         *(uint *)(param_1 + 0xc);
    do {
      puVar2 = (undefined1 *)param_1[8];
      if (puVar2 < (undefined1 *)param_1[9]) {
        param_1[8] = (long)(puVar2 + 1);
        *puVar2 = (char)(int)param_1[0xc];
      }
      *(uint *)(param_1 + 0xc) = *(uint *)(param_1 + 0xc) >> 8;
      uVar11 = *(int *)((long)param_1 + 0x5c) - 8;
      *(uint *)((long)param_1 + 0x5c) = uVar11;
    } while (7 < uVar11);
  }
  uVar11 = *(int *)((long)param_1 + 0x5c) + 1;
  *(uint *)(param_1 + 0xc) =
       *(uint *)(param_1 + 0xc) |
       (uint)(param_2 == 4) << ((byte)*(int *)((long)param_1 + 0x5c) & 0x1f);
  while( true ) {
    *(uint *)((long)param_1 + 0x5c) = uVar11;
    puVar2 = (undefined1 *)param_1[8];
    uVar1 = (undefined4)param_1[0xc];
    if (uVar11 < 8) break;
    if (puVar2 < (undefined1 *)param_1[9]) {
      param_1[8] = (long)(puVar2 + 1);
      *puVar2 = (char)uVar1;
    }
    *(uint *)(param_1 + 0xc) = *(uint *)(param_1 + 0xc) >> 8;
    uVar11 = *(int *)((long)param_1 + 0x5c) - 8;
  }
  if (bVar9) {
    iVar5 = 0;
LAB_0012b410:
    if ((uint)(*(int *)((long)param_1 + 0x24) - (int)param_1[0xb]) <=
        *(uint *)((long)param_1 + 0x2c)) {
      param_1[8] = (long)puVar2;
      uVar11 = uVar11 + 2;
      *(undefined4 *)(param_1 + 0xc) = uVar1;
      while( true ) {
        *(uint *)((long)param_1 + 0x5c) = uVar11;
        if (uVar11 < 8) break;
        puVar2 = (undefined1 *)param_1[8];
        if (puVar2 < (undefined1 *)param_1[9]) {
          param_1[8] = (long)(puVar2 + 1);
          *puVar2 = (char)(int)param_1[0xc];
        }
        *(uint *)(param_1 + 0xc) = *(uint *)(param_1 + 0xc) >> 8;
        uVar11 = *(int *)((long)param_1 + 0x5c) - 8;
      }
      if (uVar11 != 0) {
        *(undefined4 *)((long)param_1 + 0x5c) = 8;
        do {
          puVar2 = (undefined1 *)param_1[8];
          if (puVar2 < (undefined1 *)param_1[9]) {
            param_1[8] = (long)(puVar2 + 1);
            *puVar2 = (char)(int)param_1[0xc];
          }
          *(uint *)(param_1 + 0xc) = *(uint *)(param_1 + 0xc) >> 8;
          uVar11 = *(int *)((long)param_1 + 0x5c) - 8;
          *(uint *)((long)param_1 + 0x5c) = uVar11;
        } while (7 < uVar11);
      }
      iVar5 = 2;
      while( true ) {
        *(uint *)(param_1 + 0xc) =
             *(uint *)(param_1 + 0xc) |
             (uint)*(ushort *)((long)param_1 + 0x54) <<
             ((byte)*(int *)((long)param_1 + 0x5c) & 0x1f);
        uVar11 = *(int *)((long)param_1 + 0x5c) + 0x10;
        while (*(uint *)((long)param_1 + 0x5c) = uVar11, 7 < uVar11) {
          puVar2 = (undefined1 *)param_1[8];
          if (puVar2 < (undefined1 *)param_1[9]) {
            param_1[8] = (long)(puVar2 + 1);
            *puVar2 = (char)(int)param_1[0xc];
          }
          *(uint *)(param_1 + 0xc) = *(uint *)(param_1 + 0xc) >> 8;
          uVar11 = *(int *)((long)param_1 + 0x5c) - 8;
        }
        *(uint *)((long)param_1 + 0x54) = *(uint *)((long)param_1 + 0x54) ^ 0xffff;
        if (iVar5 == 1) break;
        iVar5 = 1;
      }
      for (uVar11 = 0; uVar11 < *(uint *)((long)param_1 + 0x54); uVar11 = uVar11 + 1) {
        *(uint *)(param_1 + 0xc) =
             *(uint *)(param_1 + 0xc) |
             (uint)*(byte *)((long)param_1 + (ulong)((int)param_1[0xb] + uVar11 & 0x7fff) + 200) <<
             ((byte)*(int *)((long)param_1 + 0x5c) & 0x1f);
        uVar8 = *(int *)((long)param_1 + 0x5c) + 8;
        while (*(uint *)((long)param_1 + 0x5c) = uVar8, 7 < uVar8) {
          puVar2 = (undefined1 *)param_1[8];
          if (puVar2 < (undefined1 *)param_1[9]) {
            param_1[8] = (long)(puVar2 + 1);
            *puVar2 = (char)(int)param_1[0xc];
          }
          *(uint *)(param_1 + 0xc) = *(uint *)(param_1 + 0xc) >> 8;
          uVar8 = *(int *)((long)param_1 + 0x5c) - 8;
        }
      }
      goto LAB_0012b552;
    }
  }
  else {
    bVar9 = true;
    if ((*(byte *)((long)param_1 + 0x12) & 4) == 0) {
      bVar9 = *(uint *)((long)param_1 + 0x54) < 0x30;
    }
    iVar5 = sub_12aec7(param_1,bVar9);
    if ((*(uint *)((long)param_1 + 0x54) != 0) &&
       ((long)(ulong)*(uint *)((long)param_1 + 0x54) <= (param_1[8] - (long)puVar2) + 1))
    goto LAB_0012b410;
  }
  if (iVar5 == 0) {
    param_1[8] = (long)puVar2;
    *(undefined4 *)(param_1 + 0xc) = uVar1;
    *(uint *)((long)param_1 + 0x5c) = uVar11;
    sub_12aec7(param_1,1);
  }
LAB_0012b552:
  if (param_2 != 0) {
    uVar11 = *(int *)((long)param_1 + 0x5c) + 3;
    if (param_2 == 4) {
      if (*(int *)((long)param_1 + 0x5c) != 0) {
        *(undefined4 *)((long)param_1 + 0x5c) = 8;
        do {
          puVar2 = (undefined1 *)param_1[8];
          if (puVar2 < (undefined1 *)param_1[9]) {
            param_1[8] = (long)(puVar2 + 1);
            *puVar2 = (char)(int)param_1[0xc];
          }
          *(uint *)(param_1 + 0xc) = *(uint *)(param_1 + 0xc) >> 8;
          uVar11 = *(int *)((long)param_1 + 0x5c) - 8;
          *(uint *)((long)param_1 + 0x5c) = uVar11;
        } while (7 < uVar11);
      }
      if ((*(byte *)((long)param_1 + 0x11) & 0x10) != 0) {
        uVar11 = *(uint *)(param_1 + 4);
        iVar5 = 4;
        do {
          *(uint *)(param_1 + 0xc) =
               *(uint *)(param_1 + 0xc) |
               (uVar11 >> 0x18) << ((byte)*(int *)((long)param_1 + 0x5c) & 0x1f);
          uVar8 = *(int *)((long)param_1 + 0x5c) + 8;
          while (*(uint *)((long)param_1 + 0x5c) = uVar8, 7 < uVar8) {
            puVar2 = (undefined1 *)param_1[8];
            if (puVar2 < (undefined1 *)param_1[9]) {
              param_1[8] = (long)(puVar2 + 1);
              *puVar2 = (char)(int)param_1[0xc];
            }
            *(uint *)(param_1 + 0xc) = *(uint *)(param_1 + 0xc) >> 8;
            uVar8 = *(int *)((long)param_1 + 0x5c) - 8;
          }
          uVar11 = uVar11 << 8;
          iVar5 = iVar5 + -1;
        } while (iVar5 != 0);
      }
    }
    else {
      while( true ) {
        *(uint *)((long)param_1 + 0x5c) = uVar11;
        if (uVar11 < 8) break;
        puVar2 = (undefined1 *)param_1[8];
        if (puVar2 < (undefined1 *)param_1[9]) {
          param_1[8] = (long)(puVar2 + 1);
          *puVar2 = (char)(int)param_1[0xc];
        }
        *(uint *)(param_1 + 0xc) = *(uint *)(param_1 + 0xc) >> 8;
        uVar11 = *(int *)((long)param_1 + 0x5c) - 8;
      }
      if (uVar11 != 0) {
        *(undefined4 *)((long)param_1 + 0x5c) = 8;
        do {
          puVar2 = (undefined1 *)param_1[8];
          if (puVar2 < (undefined1 *)param_1[9]) {
            param_1[8] = (long)(puVar2 + 1);
            *puVar2 = (char)(int)param_1[0xc];
          }
          *(uint *)(param_1 + 0xc) = *(uint *)(param_1 + 0xc) >> 8;
          uVar11 = *(int *)((long)param_1 + 0x5c) - 8;
          *(uint *)((long)param_1 + 0x5c) = uVar11;
        } while (7 < uVar11);
      }
      iVar5 = 2;
      uVar11 = 0;
      while( true ) {
        *(uint *)(param_1 + 0xc) =
             *(uint *)(param_1 + 0xc) | uVar11 << ((byte)*(int *)((long)param_1 + 0x5c) & 0x1f);
        uVar8 = *(int *)((long)param_1 + 0x5c) + 0x10;
        while (*(uint *)((long)param_1 + 0x5c) = uVar8, 7 < uVar8) {
          puVar2 = (undefined1 *)param_1[8];
          if (puVar2 < (undefined1 *)param_1[9]) {
            param_1[8] = (long)(puVar2 + 1);
            *puVar2 = (char)(int)param_1[0xc];
          }
          *(uint *)(param_1 + 0xc) = *(uint *)(param_1 + 0xc) >> 8;
          uVar8 = *(int *)((long)param_1 + 0x5c) - 8;
        }
        uVar11 = uVar11 ^ 0xffff;
        if (iVar5 == 1) break;
        iVar5 = 1;
      }
    }
  }
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)((long)param_1 + 0x81ca,0,0x240);
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)((long)param_1 + 0x840a,0,0x40);
  lVar6 = param_1[8];
  param_1[6] = (long)param_1 + 0x92ab;
  *(int *)((long)param_1 + 0x7c) = *(int *)((long)param_1 + 0x7c) + 1;
  param_1[7] = (long)param_1 + 0x92aa;
  *(int *)(param_1 + 0xb) = (int)param_1[0xb] + *(int *)((long)param_1 + 0x54);
  iVar5 = (int)(lVar6 - lVar10);
  param_1[10] = 8;
  if (iVar5 != 0) {
    pcVar3 = (code *)*param_1;
    if (pcVar3 == (code *)0x0) {
      lVar6 = param_1[0x18];
      uVar7 = (ulong)iVar5;
      if (lVar10 == (long)param_1 + 0x392aa) {
        uVar13 = *(long *)param_1[0x14] - lVar6;
        if (uVar7 < (ulong)(*(long *)param_1[0x14] - lVar6)) {
          uVar13 = uVar7;
        }
        iVar12 = (int)uVar13;
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                  (lVar6 + param_1[0x12],lVar10,(long)iVar12);
        param_1[0x18] = param_1[0x18] + (long)iVar12;
        if (iVar5 - iVar12 != 0) {
          *(int *)(param_1 + 0xe) = iVar12;
          *(int *)((long)param_1 + 0x74) = iVar5 - iVar12;
        }
      }
      else {
        param_1[0x18] = lVar6 + uVar7;
      }
    }
    else {
      *(long *)param_1[0x13] = param_1[0x16] - param_1[0x11];
      iVar5 = (*pcVar3)((long)param_1 + 0x392aa,lVar6 - lVar10 & 0xffffffff,param_1[1]);
      if (iVar5 == 0) {
        *(undefined4 *)((long)param_1 + 0x84) = 0xffffffff;
        return 0xffffffff;
      }
    }
  }
  return *(undefined4 *)((long)param_1 + 0x74);
}

