/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12c58a
 * address:    0x12c58a
 * size:       2221 bytes, 591 instructions, 159 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12c58a @ 0012c58a
// undefined sub_12c58a()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_12c58a(ulong *param_1,uint param_2)

{
  ushort *puVar1;
  uint *puVar2;
  ushort uVar3;
  ushort uVar4;
  ushort uVar5;
  undefined4 uVar6;
  uint uVar7;
  undefined8 *puVar8;
  long *plVar9;
  undefined4 *puVar10;
  int iVar11;
  uint uVar12;
  ulong uVar13;
  long lVar14;
  short *psVar15;
  ulong uVar16;
  uint uVar17;
  long lVar18;
  byte *pbVar19;
  long lVar20;
  byte *pbVar21;
  uint uVar22;
  uint uVar23;
  byte *pbVar24;
  ulong uVar25;
  long lVar26;
  ulong uVar27;
  long lVar28;
  byte bVar29;
  short *psVar30;
  byte bVar31;
  ulong uVar32;
  int *piVar33;
  bool bVar34;
  bool bVar35;
  ulong local_10b0;
  int local_1084 [2];
  ulong local_107c;
  int local_1074;
  int local_1070;
  ulong local_106c;
  uint local_1060;
  uint local_105c;
  ulong local_1058;
  ulong local_1050;
  ulong local_1048;
  ulong local_1040;
  undefined4 local_1038;
  uint local_1034;
  undefined8 local_1030;
  uint local_1028;
  
  uVar25 = *param_1;
  if (uVar25 < 0x16) {
LAB_0012c5b3:
    *(undefined4 *)((long)param_1 + 0x1c) = 8;
  }
  else {
    if ((long)uVar25 < 0x1000) {
      uVar25 = 0x1000;
    }
    lVar26 = uVar25 - 0x1000;
    while( true ) {
      uVar25 = *param_1 - lVar26;
      if (0x1000 < uVar25) {
        uVar25 = 0x1000;
      }
      uVar13 = (*(code *)param_1[9])(param_1[0xc],lVar26,&local_1038,uVar25);
      if (uVar25 != uVar13) break;
      for (lVar14 = (long)((int)uVar25 + -4); -1 < (int)lVar14; lVar14 = lVar14 + -1) {
        if ((((uint)*(byte *)((long)&local_1038 + lVar14 + 1) << 8 |
              (uint)*(byte *)((long)&local_1038 + lVar14 + 2) << 0x10 |
              (uint)*(byte *)((long)&local_1038 + lVar14) |
             (uint)*(byte *)((long)&local_1038 + lVar14 + 3) << 0x18) == 0x6054b50) &&
           (lVar18 = lVar14 + lVar26, 0x15 < *param_1 - lVar18)) {
          lVar26 = (*(code *)param_1[9])(param_1[0xc],lVar18,&local_1038,0x16);
          if (lVar26 != 0x16) goto LAB_0012ca2e;
          if (local_1038 != 0x6054b50) goto LAB_0012c5b3;
          if (((0x4b < lVar18) &&
              (lVar26 = (*(code *)param_1[9])(param_1[0xc],lVar18 + -0x14,local_1084,0x14),
              lVar26 == 0x14)) && (local_1084[0] == 0x7064b50)) {
            if (*param_1 - 0x38 < local_107c) goto LAB_0012c5b3;
            lVar26 = (*(code *)param_1[9])(param_1[0xc],local_107c,&local_1070,0x38);
            if ((lVar26 == 0x38) && (local_1070 == 0x6064b50)) {
              *(undefined4 *)(param_1[0xd] + 100) = 1;
            }
          }
          uVar25 = param_1[0xd];
          iVar11 = *(int *)(uVar25 + 100);
          *(uint *)(param_1 + 2) = (uint)local_1030._2_2_;
          if (iVar11 == 0) {
            local_1058 = local_1030 & 0xffff;
            uVar13 = local_1030 >> 0x20;
            uVar27 = (ulong)local_1028;
            local_105c = local_1034 >> 0x10;
            uVar7 = local_1034 & 0xffff;
          }
          else {
            if (local_106c < 0x2c) goto LAB_0012ca56;
            if (local_1074 != 1) goto LAB_0012c7ad;
            if ((0xffffffff < local_1050) ||
               (*(int *)(param_1 + 2) = (int)local_1050, 0xffffffff < local_1058)) {
              *(undefined4 *)((long)param_1 + 0x1c) = 2;
              return 0;
            }
            uVar13 = local_1048;
            uVar27 = local_1040;
            uVar7 = local_1060;
            if (0xffffffff < local_1048) {
              *(undefined4 *)((long)param_1 + 0x1c) = 0xf;
              return 0;
            }
          }
          uVar23 = (uint)param_1[2];
          if ((uVar23 != (uint)local_1058) ||
             ((uVar7 != 0 || local_105c != 0 && ((uVar7 != 1 || (local_105c != 1))))))
          goto LAB_0012c7ad;
          uVar32 = uVar13 & 0xffffffff;
          if ((uVar32 < (ulong)uVar23 * 0x2e) || (*param_1 < uVar32 + uVar27)) goto LAB_0012ca56;
          param_2 = param_2 & 0x800;
          param_1[1] = uVar27;
          if (uVar23 == 0) goto LAB_0012c84b;
          if ((*(ulong *)(uVar25 + 0x10) < uVar32) &&
             (iVar11 = sub_12b8c7(param_1,uVar25,uVar32,0), iVar11 == 0)) goto LAB_0012c8ce;
          *(ulong *)(uVar25 + 8) = uVar32;
          uVar25 = param_1[0xd];
          uVar16 = (ulong)(uint)param_1[2];
          if ((*(ulong *)(uVar25 + 0x30) < uVar16) &&
             (iVar11 = sub_12b8c7(param_1,uVar25 + 0x20,uVar16,0), iVar11 == 0))
          goto LAB_0012c8ce;
          *(ulong *)(uVar25 + 0x28) = uVar16;
          uVar25 = param_1[0xd];
          if (param_2 == 0) {
            uVar16 = (ulong)(uint)param_1[2];
            if ((*(ulong *)(uVar25 + 0x50) < uVar16) &&
               (iVar11 = sub_12b8c7(param_1,uVar25 + 0x40,uVar16,0), iVar11 == 0))
            goto LAB_0012c8ce;
            *(ulong *)(uVar25 + 0x48) = uVar16;
          }
          uVar25 = (*(code *)param_1[9])(param_1[0xc],uVar27,*(undefined8 *)param_1[0xd],uVar32);
          if (uVar32 != uVar25) goto LAB_0012ca2e;
          uVar23 = 0;
          piVar33 = *(int **)param_1[0xd];
          goto LAB_0012c934;
        }
      }
      if ((lVar26 == 0) || (0x10014 < *param_1 - lVar26)) break;
      if (lVar26 == 0xffd) {
        lVar26 = 0;
      }
      else {
        lVar26 = lVar26 + -0xffd;
      }
    }
    *(undefined4 *)((long)param_1 + 0x1c) = 7;
  }
  return 0;
LAB_0012c934:
  if ((uint)param_1[2] <= uVar23) goto LAB_0012c84b;
  uVar22 = (uint)uVar13;
  if ((uVar22 < 0x2e) || (*piVar33 != 0x2014b50)) {
LAB_0012ca56:
    *(undefined4 *)((long)param_1 + 0x1c) = 9;
    return 0;
  }
  puVar8 = (undefined8 *)param_1[0xd];
  *(int *)(puVar8[4] + (ulong)uVar23 * 4) = (int)piVar33 - (int)*puVar8;
  if (param_2 == 0) {
    *(uint *)(puVar8[8] + (ulong)uVar23 * 4) = uVar23;
  }
  uVar25 = (ulong)(uint)piVar33[6];
  uVar3 = *(ushort *)((long)piVar33 + 0x1e);
  uVar13 = (ulong)uVar3;
  uVar32 = (ulong)(uint)piVar33[5];
  uVar4 = *(ushort *)(piVar33 + 7);
  if ((*(int *)(puVar8 + 0xd) == 0) && (uVar3 != 0)) {
    uVar16 = uVar25;
    if (uVar25 <= uVar32) {
      uVar16 = uVar32;
    }
    if (uVar16 < *(uint *)((long)piVar33 + 0x2a)) {
      uVar16 = (ulong)*(uint *)((long)piVar33 + 0x2a);
    }
    if (uVar16 == 0xffffffff) {
      if (uVar22 < uVar3 + 0x2e + (uint)uVar4) {
        psVar15 = (short *)(*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(uVar13);
        if (psVar15 == (short *)0x0) {
LAB_0012c8ce:
          *(undefined4 *)((long)param_1 + 0x1c) = 0x10;
          return 0;
        }
        uVar16 = (*(code *)param_1[9])(param_1[0xc],uVar27 + 0x2e + (ulong)uVar4,psVar15,uVar13);
        psVar30 = psVar15;
        if (uVar13 != uVar16) {
          (*ram0x0018a690)();
LAB_0012ca2e:
          *(undefined4 *)((long)param_1 + 0x1c) = 0x14;
          return 0;
        }
      }
      else {
        psVar15 = (short *)0x0;
        psVar30 = (short *)((ulong)(uVar4 + 0x2e) + (long)piVar33);
      }
      uVar12 = (uint)uVar3;
      do {
        if (uVar12 < 4) {
LAB_0012ca50:
          (*ram0x0018a690)();
          goto LAB_0012ca56;
        }
        puVar1 = (ushort *)(psVar30 + 1);
        uVar17 = *puVar1 + 4;
        if (uVar12 < uVar17) goto LAB_0012ca50;
        if (*psVar30 == 1) {
          *(undefined8 *)(param_1[0xd] + 100) = 0x100000001;
          break;
        }
        psVar30 = (short *)((long)psVar30 + (ulong)uVar17);
        uVar12 = uVar12 + (-4 - (uint)*puVar1);
      } while (uVar12 != 0);
      (*ram0x0018a690)(psVar15);
    }
  }
  if (((uVar32 != 0xffffffff) && (uVar25 != 0xffffffff)) &&
     (((*(int *)((long)piVar33 + 10) == 0 && (uVar32 != uVar25)) || ((uVar25 != 0 && (uVar32 == 0)))
      ))) goto LAB_0012ca56;
  uVar3 = *(ushort *)((long)piVar33 + 0x22);
  if ((uVar3 == 0xffff) || ((uVar7 != uVar3 && (uVar3 != 1)))) {
LAB_0012c7ad:
    *(undefined4 *)((long)param_1 + 0x1c) = 10;
    return 0;
  }
  if ((uVar32 != 0xffffffff) && (*param_1 < uVar32 + 0x1e + (ulong)*(uint *)((long)piVar33 + 0x2a)))
  goto LAB_0012ca56;
  if ((*(byte *)((long)piVar33 + 9) & 0x20) != 0) {
    *(undefined4 *)((long)param_1 + 0x1c) = 5;
    return 0;
  }
  uVar12 = *(ushort *)(piVar33 + 7) + 0x2e + (uint)*(ushort *)((long)piVar33 + 0x1e) +
           (uint)*(ushort *)(piVar33 + 8);
  if (uVar22 < uVar12) goto LAB_0012ca56;
  uVar23 = uVar23 + 1;
  uVar13 = (ulong)(uVar22 - uVar12);
  piVar33 = (int *)((long)piVar33 + (ulong)uVar12);
  goto LAB_0012c934;
LAB_0012c84b:
  if ((param_2 == 0) && (uVar7 = (uint)param_1[2], 1 < uVar7)) {
    plVar9 = (long *)param_1[0xd];
    uVar25 = (ulong)(uVar7 - 2 >> 1);
    puVar10 = (undefined4 *)plVar9[8];
    local_10b0 = uVar25;
    do {
      while( true ) {
        lVar26 = uVar25 * 2;
        uVar13 = lVar26 + 1;
        if (uVar7 <= uVar13) break;
        lVar14 = plVar9[4];
        bVar34 = false;
        lVar18 = *plVar9;
        lVar28 = (ulong)*(uint *)(lVar14 + (ulong)(uint)puVar10[uVar13] * 4) + lVar18;
        uVar3 = *(ushort *)(lVar28 + 0x1c);
        if (lVar26 + 2U < (ulong)uVar7) {
          pbVar19 = (byte *)(lVar28 + 0x2e);
          lVar26 = (ulong)*(uint *)(lVar14 + (ulong)(uint)puVar10[lVar26 + 2] * 4) + lVar18;
          uVar4 = *(ushort *)(lVar26 + 0x1c);
          pbVar21 = (byte *)(lVar26 + 0x2e);
          uVar22 = (uint)uVar4;
          uVar23 = (uint)uVar3;
          uVar27 = (ulong)(uint)uVar3;
          if (uVar22 < uVar3 || uVar22 == uVar23) {
            uVar27 = (ulong)uVar4;
          }
          bVar31 = 0;
          pbVar24 = pbVar19 + uVar27;
          bVar29 = 0;
          for (; pbVar19 < pbVar24; pbVar19 = pbVar19 + 1) {
            bVar29 = *pbVar19;
            if ((byte)(bVar29 + 0xbf) < 0x1a) {
              bVar29 = bVar29 + 0x20;
            }
            bVar31 = *pbVar21;
            if ((byte)(bVar31 + 0xbf) < 0x1a) {
              bVar31 = bVar31 + 0x20;
            }
            if (bVar29 != bVar31) goto LAB_0012cc28;
            pbVar21 = pbVar21 + 1;
          }
          if (pbVar24 == pbVar19) {
            bVar34 = uVar22 < uVar23;
            bVar35 = uVar22 == uVar23;
          }
          else {
LAB_0012cc28:
            bVar34 = bVar31 < bVar29;
            bVar35 = bVar31 == bVar29;
          }
          bVar34 = !bVar34 && !bVar35;
        }
        puVar2 = puVar10 + uVar25;
        uVar25 = uVar13 + bVar34;
        uVar23 = *puVar2;
        uVar22 = puVar10[uVar25];
        lVar26 = (ulong)*(uint *)(lVar14 + (ulong)uVar23 * 4) + lVar18;
        uVar3 = *(ushort *)(lVar26 + 0x1c);
        pbVar21 = (byte *)(lVar26 + 0x2e);
        lVar18 = (ulong)*(uint *)(lVar14 + (ulong)uVar22 * 4) + lVar18;
        uVar4 = *(ushort *)(lVar18 + 0x1c);
        pbVar19 = (byte *)(lVar18 + 0x2e);
        uVar5 = uVar4;
        if (uVar3 <= uVar4) {
          uVar5 = uVar3;
        }
        bVar31 = 0;
        pbVar24 = pbVar21 + uVar5;
        bVar29 = 0;
        for (; pbVar21 < pbVar24; pbVar21 = pbVar21 + 1) {
          bVar29 = *pbVar21;
          if ((byte)(bVar29 + 0xbf) < 0x1a) {
            bVar29 = bVar29 + 0x20;
          }
          bVar31 = *pbVar19;
          if ((byte)(bVar31 + 0xbf) < 0x1a) {
            bVar31 = bVar31 + 0x20;
          }
          if (bVar29 != bVar31) goto LAB_0012ccc7;
          pbVar19 = pbVar19 + 1;
        }
        if (pbVar24 == pbVar21) {
          if (uVar4 <= uVar3) break;
        }
        else {
LAB_0012ccc7:
          if (bVar31 <= bVar29) break;
        }
        *puVar2 = uVar22;
        puVar10[uVar25] = uVar23;
      }
      uVar25 = local_10b0 - 1;
      local_10b0 = uVar25;
    } while (uVar25 != 0xffffffffffffffff);
    uVar25 = (ulong)(uVar7 - 1);
    do {
      uVar6 = puVar10[uVar25];
      lVar26 = 0;
      puVar10[uVar25] = *puVar10;
      *puVar10 = uVar6;
      while( true ) {
        lVar14 = lVar26 * 2;
        uVar13 = lVar14 + 1;
        if (uVar25 <= uVar13) break;
        lVar18 = plVar9[4];
        bVar34 = false;
        lVar28 = *plVar9;
        lVar20 = (ulong)*(uint *)(lVar18 + (ulong)(uint)puVar10[uVar13] * 4) + lVar28;
        uVar3 = *(ushort *)(lVar20 + 0x1c);
        if (lVar14 + 2U < uVar25) {
          pbVar21 = (byte *)(lVar20 + 0x2e);
          lVar14 = (ulong)*(uint *)(lVar18 + (ulong)(uint)puVar10[lVar14 + 2] * 4) + lVar28;
          uVar4 = *(ushort *)(lVar14 + 0x1c);
          pbVar19 = (byte *)(lVar14 + 0x2e);
          uVar5 = uVar3;
          if (uVar4 <= uVar3) {
            uVar5 = uVar4;
          }
          bVar31 = 0;
          pbVar24 = pbVar21 + uVar5;
          bVar29 = 0;
          for (; pbVar21 < pbVar24; pbVar21 = pbVar21 + 1) {
            bVar29 = *pbVar21;
            if ((byte)(bVar29 + 0xbf) < 0x1a) {
              bVar29 = bVar29 + 0x20;
            }
            bVar31 = *pbVar19;
            if ((byte)(bVar31 + 0xbf) < 0x1a) {
              bVar31 = bVar31 + 0x20;
            }
            if (bVar29 != bVar31) goto LAB_0012cd6c;
            pbVar19 = pbVar19 + 1;
          }
          if (pbVar24 == pbVar21) {
            bVar34 = uVar4 < uVar3;
            bVar35 = uVar4 == uVar3;
          }
          else {
LAB_0012cd6c:
            bVar34 = bVar31 < bVar29;
            bVar35 = bVar31 == bVar29;
          }
          bVar34 = !bVar34 && !bVar35;
        }
        puVar2 = puVar10 + lVar26;
        lVar26 = bVar34 + uVar13;
        uVar7 = *puVar2;
        uVar23 = puVar10[lVar26];
        lVar14 = (ulong)*(uint *)(lVar18 + (ulong)uVar7 * 4) + lVar28;
        uVar3 = *(ushort *)(lVar14 + 0x1c);
        pbVar19 = (byte *)(lVar14 + 0x2e);
        lVar28 = (ulong)*(uint *)(lVar18 + (ulong)uVar23 * 4) + lVar28;
        uVar4 = *(ushort *)(lVar28 + 0x1c);
        pbVar21 = (byte *)(lVar28 + 0x2e);
        uVar5 = uVar4;
        if (uVar3 <= uVar4) {
          uVar5 = uVar3;
        }
        bVar31 = 0;
        pbVar24 = pbVar19 + uVar5;
        bVar29 = 0;
        for (; pbVar19 < pbVar24; pbVar19 = pbVar19 + 1) {
          bVar29 = *pbVar19;
          if ((byte)(bVar29 + 0xbf) < 0x1a) {
            bVar29 = bVar29 + 0x20;
          }
          bVar31 = *pbVar21;
          if ((byte)(bVar31 + 0xbf) < 0x1a) {
            bVar31 = bVar31 + 0x20;
          }
          if (bVar29 != bVar31) goto LAB_0012ce0c;
          pbVar21 = pbVar21 + 1;
        }
        if (pbVar24 == pbVar19) {
          if (uVar4 <= uVar3) break;
        }
        else {
LAB_0012ce0c:
          if (bVar31 <= bVar29) break;
        }
        *puVar2 = uVar23;
        puVar10[lVar26] = uVar7;
      }
      uVar25 = uVar25 - 1;
    } while (uVar25 != 0);
  }
  return 1;
}

