/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12ce8f
 * address:    0x12ce8f
 * size:       1395 bytes, 350 instructions, 82 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12ce8f @ 0012ce8f
// undefined sub_12ce8f()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong sub_12ce8f(long *param_1,long param_2,int param_3)

{
  uint *puVar1;
  ulong uVar2;
  undefined4 *puVar3;
  uint uVar4;
  uint uVar5;
  long *plVar6;
  int iVar7;
  long lVar8;
  long lVar9;
  ulong uVar10;
  long lVar11;
  int iVar12;
  long lVar13;
  int *piVar14;
  ulong uVar15;
  ulong uVar16;
  int iVar17;
  long lVar18;
  ulong uVar19;
  ulong uVar20;
  ulong local_98;
  ulong local_90;
  ulong local_88;
  ulong local_80;
  ulong local_68;
  long local_60;
  ulong local_50;
  
  uVar15 = 0xffffffffffffffeb;
  lVar8 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)((long)param_3,4);
  if (lVar8 != 0) {
    plVar6 = (long *)param_1[0xd];
    *(undefined4 *)((long)param_1 + 0x14) = 2;
    if ((plVar6[0xe] == 0) ||
       (iVar7 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._27_8_)(plVar6[0xe],0,0),
       iVar7 == 0)) {
      local_90 = 0;
      uVar16 = 0;
      local_98 = 0;
      uVar19 = 0;
      local_60 = 0;
      local_50 = 0;
      while ((int)local_90 < param_3) {
        lVar13 = (long)(int)local_90;
        do {
          iVar7 = (int)lVar13;
          if (*(int *)(param_2 + 8 + lVar13 * 0x20) != 0) break;
          uVar19 = local_50 + *(long *)(param_2 + 0x18 + lVar13 * 0x20);
          iVar7 = iVar7 + 1;
          lVar13 = lVar13 + 1;
          local_50 = uVar19;
        } while ((int)lVar13 < param_3);
        uVar15 = (ulong)iVar7;
        lVar13 = uVar16 - uVar15;
        while( true ) {
          uVar16 = lVar13 + uVar15;
          local_90 = uVar15 & 0xffffffff;
          if (param_3 <= (int)uVar15) break;
          lVar9 = uVar15 * 0x20;
          if (*(int *)(param_2 + 8 + lVar9) != 1) {
            uVar15 = (ulong)(int)uVar15;
            lVar13 = uVar15 * 4;
            goto LAB_0012d0c3;
          }
          *(undefined4 *)(lVar8 + uVar15 * 4) = 1;
          uVar15 = uVar15 + 1;
          lVar9 = *(long *)(param_2 + 0x18 + lVar9);
          local_60 = local_60 + lVar9;
          uVar19 = uVar19 + lVar9;
        }
LAB_0012cf7d:
        uVar15 = 0xffffffffffffffeb;
        lVar13 = param_1[0xd];
        lVar9 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)(1,0x1000);
        if (lVar9 != 0) {
          uVar15 = 0;
          local_88 = local_50;
          local_80 = uVar19;
          for (local_68 = local_98; 0 < (long)local_68; local_68 = local_68 - uVar20) {
            uVar20 = 0x1000;
            if (local_68 < 0x1000) {
              uVar20 = local_68;
            }
            lVar11 = *(long *)(lVar13 + 0x70);
            if (lVar11 != 0) {
              if ((long)uVar20 < 0x1001) {
                iVar7 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._27_8_)
                                  (lVar11,local_80,0);
                if (iVar7 == 0) {
                  uVar10 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._48_8_)
                                     (lVar9,1,uVar20);
                  if (uVar20 != uVar10) {
                    uVar15 = 0xffffffffffffffe4;
                    break;
                  }
                  iVar7 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._27_8_)
                                    (lVar11,local_88,0);
                  if (iVar7 == 0) {
                    uVar10 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._35_8_)
                                       (lVar9,1,uVar20,lVar11);
                    if (uVar20 == uVar10) goto LAB_0012d3d9;
                    uVar15 = 0xffffffffffffffe3;
                    break;
                  }
                }
                uVar15 = 0xffffffffffffffe5;
              }
              else {
                uVar15 = 0xffffffffffffffe6;
              }
              break;
            }
            lVar11 = *(long *)(lVar13 + 0x80);
            if (lVar11 == 0) {
              uVar15 = 0xffffffffffffffed;
              goto LAB_0012d03b;
            }
            uVar10 = local_80;
            if (local_80 <= local_88) {
              uVar10 = local_88;
            }
            uVar2 = lVar11 + *(ulong *)(lVar13 + 0x88);
            if (*(ulong *)(lVar13 + 0x88) < uVar10) {
LAB_0012d1ef:
              uVar15 = 0xfffffffffffffff6;
              break;
            }
            if ((uVar2 < lVar11 + local_88 + uVar20) || (uVar2 < lVar11 + local_80 + uVar20))
            goto LAB_0012d1ef;
            (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._54_8_)
                      (lVar11 + local_88,lVar11 + local_80,uVar20);
LAB_0012d3d9:
            local_88 = local_88 + uVar20;
            uVar15 = uVar15 + uVar20;
            local_80 = local_80 + uVar20;
          }
          (*ram0x0018a690)(lVar9);
        }
LAB_0012d03b:
        if (local_98 != uVar15) goto LAB_0012d3ce;
        local_50 = local_50 + local_98;
        uVar19 = uVar19 + local_98;
      }
      iVar7 = 0;
      *param_1 = *param_1 - local_60;
      *(int *)(param_1 + 2) = param_3 - (int)uVar16;
      while (iVar7 < param_3) {
        lVar13 = (long)iVar7;
        do {
          iVar17 = (int)lVar13;
          if (param_3 <= iVar17) break;
          lVar13 = lVar13 + 1;
        } while (*(int *)(lVar8 + -4 + lVar13 * 4) == 0);
        uVar15 = (long)iVar17;
        do {
          uVar19 = uVar15;
          iVar7 = (int)uVar19;
          if (param_3 <= iVar7) break;
          uVar15 = uVar19 + 1;
        } while (*(int *)(lVar8 + -4 + (uVar19 + 1) * 4) != 0);
        if (param_3 != iVar17) {
          lVar13 = 0;
          uVar4 = *(uint *)(plVar6[4] + (long)iVar17 * 4);
          uVar15 = (ulong)uVar4;
          if (param_3 != iVar7) {
            lVar11 = *plVar6;
            uVar5 = *(uint *)(plVar6[4] + (long)iVar7 * 4);
            lVar9 = (long)iVar7 * 4;
            lVar13 = plVar6[1] - (ulong)uVar5;
            lVar18 = (ulong)uVar5 + lVar11;
            if (lVar18 != 0) {
              if (uVar15 == 0) {
                (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._54_8_)(lVar11,lVar18,lVar13);
                lVar11 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._19_8_)
                                   (*plVar6,lVar13);
                *plVar6 = lVar11;
                for (uVar19 = uVar19 & 0xffffffff; (int)uVar19 < param_3;
                    uVar19 = (ulong)((int)uVar19 + 1)) {
                  piVar14 = (int *)(plVar6[4] + lVar9);
                  lVar9 = lVar9 + 4;
                  *piVar14 = *piVar14 - uVar5;
                }
              }
              else if ((lVar18 != 0) && (uVar15 * lVar13 != 0)) {
                (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._54_8_)
                          (lVar11 + uVar15,lVar18,lVar13);
                for (uVar19 = uVar19 & 0xffffffff; (int)uVar19 < param_3;
                    uVar19 = (ulong)((int)uVar19 + 1)) {
                  piVar14 = (int *)(plVar6[4] + lVar9);
                  lVar9 = lVar9 + 4;
                  *piVar14 = *piVar14 + (uVar4 - uVar5);
                }
              }
            }
          }
          plVar6[1] = uVar15 + lVar13;
        }
      }
      iVar7 = 0;
      lVar13 = 0;
      while ((int)lVar13 < param_3) {
        do {
          iVar17 = (int)lVar13;
          if (*(int *)(lVar8 + lVar13 * 4) != 0) goto LAB_0012d36f;
          iVar17 = iVar17 + 1;
          lVar13 = lVar13 + 1;
        } while ((int)lVar13 < param_3);
        if (param_3 == iVar17) break;
LAB_0012d36f:
        uVar15 = (long)iVar17;
        do {
          uVar19 = uVar15;
          iVar12 = (int)uVar19;
          lVar13 = (long)iVar12;
          if (param_3 <= iVar12) break;
          uVar15 = uVar19 + 1;
        } while (*(int *)(lVar8 + -4 + (uVar19 + 1) * 4) != 0);
        lVar11 = (long)iVar17 << 2;
        lVar9 = (long)iVar12 << 2;
        for (uVar19 = uVar19 & 0xffffffff; (int)uVar19 < param_3; uVar19 = (ulong)((int)uVar19 + 1))
        {
          puVar3 = (undefined4 *)(plVar6[4] + lVar9);
          lVar9 = lVar9 + 4;
          *(undefined4 *)(plVar6[4] + lVar11) = *puVar3;
          lVar11 = lVar11 + 4;
        }
        iVar7 = iVar7 + (iVar12 - iVar17);
      }
      plVar6[5] = (long)(param_3 - iVar7) << 2;
      uVar15 = uVar16;
LAB_0012d3ce:
      (*ram0x0018a690)(lVar8);
    }
    else {
LAB_0012cf18:
      uVar15 = 0xfffffffffffffffd;
      (*ram0x0018a690)(lVar8);
    }
  }
  return uVar15;
LAB_0012d0c3:
  local_90 = uVar15 & 0xffffffff;
  if ((param_3 <= (int)uVar15) || (*(int *)(param_2 + 8 + lVar13 * 8) != 2)) goto LAB_0012cf7d;
  uVar15 = uVar15 + 1;
  local_98 = local_98 + *(long *)(param_2 + 0x18 + lVar13 * 8);
  puVar1 = (uint *)(plVar6[4] + lVar13);
  lVar13 = lVar13 + 4;
  lVar9 = (ulong)*puVar1 + *plVar6;
  if (lVar9 == 0) goto LAB_0012cf18;
  piVar14 = (int *)(lVar9 + 0x2a);
  *piVar14 = *piVar14 - (int)local_60;
  goto LAB_0012d0c3;
}

