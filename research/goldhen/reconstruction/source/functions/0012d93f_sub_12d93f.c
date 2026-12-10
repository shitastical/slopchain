/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12d93f
 * address:    0x12d93f
 * size:       2525 bytes, 635 instructions, 144 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12d93f @ 0012d93f
// undefined sub_12d93f()


ulong sub_12d93f(long *param_1,byte *param_2,ulong *param_3,long param_4,long *param_5,int param_6
                  )

{
  short *psVar1;
  byte bVar2;
  ushort uVar3;
  uint uVar4;
  char *pcVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  undefined4 uVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  ulong uVar13;
  uint uVar14;
  ulong uVar15;
  ulong uVar16;
  int iVar17;
  uint uVar18;
  uint uVar19;
  int iVar20;
  uint uVar21;
  long lVar22;
  byte *pbVar23;
  byte *pbVar24;
  char local_5a;
  char local_59;
  int local_44;
  
  if (param_1 == (long *)0x0) {
    if (param_3 != (ulong *)0x0) {
      *param_3 = 0;
    }
    if (param_5 != (long *)0x0) {
      *param_5 = 0;
      return 0xfffffffe;
    }
    return 0xfffffffe;
  }
  uVar16 = 0;
  param_1[0x11] = (long)param_2;
  param_1[0x13] = (long)param_3;
  param_1[0x12] = param_4;
  param_1[0x14] = (long)param_5;
  param_1[0x16] = (long)param_2;
  if (param_3 != (ulong *)0x0) {
    uVar16 = *param_3;
  }
  param_1[0x17] = uVar16;
  param_1[0x18] = 0;
  *(int *)(param_1 + 0x15) = param_6;
  if ((((*param_1 != 0) == (param_4 != 0 || param_5 != (long *)0x0)) ||
      (*(int *)((long)param_1 + 0x84) != 0)) || ((param_6 != 4 && (*(uint *)(param_1 + 0x10) != 0)))
     ) {
    if (param_3 != (ulong *)0x0) goto LAB_0012da23;
LAB_0012da2a:
    if (param_5 == (long *)0x0) goto LAB_0012da36;
  }
  else {
    if (((param_3 != (ulong *)0x0) && (*param_3 != 0)) && (param_2 == (byte *)0x0)) {
LAB_0012da23:
      *param_3 = 0;
      goto LAB_0012da2a;
    }
    if (((param_5 == (long *)0x0) || (*param_5 == 0)) || (param_4 != 0)) {
      *(uint *)(param_1 + 0x10) = *(uint *)(param_1 + 0x10) | (uint)(param_6 == 4);
      if ((*(int *)((long)param_1 + 0x74) == 0) && (pbVar23 = param_2, (int)param_1[0xf] == 0)) {
LAB_0012da76:
        if ((uVar16 != 0) || ((param_6 != 0 && ((int)param_1[5] != 0)))) {
          iVar20 = (int)param_1[5];
          uVar12 = *(uint *)((long)param_1 + 0x2c);
          if (iVar20 + uVar12 < 2) {
            while ((uVar21 = *(uint *)(param_1 + 5), uVar16 != 0 && (uVar21 < 0x102))) {
              iVar20 = *(int *)((long)param_1 + 0x24);
              pbVar24 = pbVar23 + 1;
              bVar2 = *pbVar23;
              uVar16 = uVar16 - 1;
              uVar10 = iVar20 + uVar21 & 0x7fff;
              *(byte *)((long)param_1 + (ulong)uVar10 + 200) = bVar2;
              if (uVar10 < 0x101) {
                *(byte *)((long)param_1 + (ulong)(uVar10 + 0x8000) + 200) = bVar2;
              }
              iVar17 = uVar21 + 1;
              *(int *)(param_1 + 5) = iVar17;
              pbVar23 = pbVar24;
              if (2 < uVar12 + iVar17) {
                iVar20 = iVar20 + iVar17;
                uVar21 = iVar20 - 3;
                uVar13 = (ulong)(uVar21 & 0x7fff);
                lVar22 = (ulong)(((uint)*(byte *)((long)param_1 +
                                                 (ulong)(iVar20 - 2U & 0x7fff) + 200) << 5 ^
                                  (uint)*(byte *)((long)param_1 + uVar13 + 200) << 10 ^ (uint)bVar2)
                                & 0x7fff) + 0x14950;
                *(undefined2 *)((long)param_1 + uVar13 * 2 + 0x192aa) =
                     *(undefined2 *)((long)param_1 + lVar22 * 2 + 10);
                *(short *)((long)param_1 + lVar22 * 2 + 10) = (short)uVar21;
              }
            }
          }
          else {
            uVar10 = *(int *)((long)param_1 + 0x24) + iVar20;
            uVar21 = uVar10 - 2;
            uVar6 = (uint)*(byte *)((long)param_1 + (ulong)(uVar21 & 0x7fff) + 200) << 5 ^
                    (uint)*(byte *)((long)param_1 + (ulong)(uVar10 - 1 & 0x7fff) + 200);
            uVar13 = (ulong)(0x102 - iVar20);
            if (uVar16 < 0x102 - iVar20) {
              uVar13 = uVar16;
            }
            pbVar24 = (byte *)0x0;
            if (pbVar23 != (byte *)0x0) {
              pbVar24 = pbVar23 + uVar13;
            }
            uVar16 = uVar16 - uVar13;
            *(int *)(param_1 + 5) = iVar20 + (int)uVar13;
            while (uVar10 = uVar10 & 0x7fff, pbVar23 != pbVar24) {
              bVar2 = *pbVar23;
              pbVar23 = pbVar23 + 1;
              *(byte *)((long)param_1 + (ulong)uVar10 + 200) = bVar2;
              if (uVar10 < 0x101) {
                *(byte *)((long)param_1 + (ulong)(uVar10 + 0x8000) + 200) = bVar2;
              }
              uVar6 = (uVar6 << 5 ^ (uint)bVar2) & 0x7fff;
              uVar10 = uVar10 + 1;
              *(undefined2 *)((long)param_1 + (ulong)(uVar21 & 0x7fff) * 2 + 0x192aa) =
                   *(undefined2 *)((long)param_1 + ((ulong)uVar6 + 0x14950) * 2 + 10);
              *(short *)((long)param_1 + ((ulong)uVar6 + 0x14950) * 2 + 10) = (short)uVar21;
              uVar21 = uVar21 + 1;
            }
          }
          uVar21 = *(uint *)(param_1 + 5);
          if (0x8000 - uVar21 <= uVar12) {
            uVar12 = 0x8000 - uVar21;
          }
          *(uint *)((long)param_1 + 0x2c) = uVar12;
          if ((param_6 == 0) && (uVar21 < 0x102)) goto LAB_0012e245;
          uVar10 = *(uint *)(param_1 + 0xd);
          uVar6 = *(uint *)((long)param_1 + 0x24);
          uVar4 = *(uint *)(param_1 + 2);
          uVar7 = 2;
          if (uVar10 != 0) {
            uVar7 = uVar10;
          }
          uVar18 = uVar6 & 0x7fff;
          uVar13 = (ulong)uVar18;
          if ((uVar4 & 0x90000) == 0) {
            uVar11 = 0;
            if (uVar7 < uVar21) {
              local_44 = *(int *)((long)param_1 + (ulong)(0x1f < uVar7) * 4 + 0x14);
              local_5a = *(char *)((long)param_1 + (ulong)(uVar18 + uVar7) + 200);
              local_59 = *(char *)((long)param_1 + (ulong)((uVar18 + uVar7) - 1) + 200);
              uVar15 = (ulong)uVar18;
              uVar8 = uVar7;
LAB_0012dd09:
              local_44 = local_44 + -1;
              uVar7 = uVar8;
              if ((local_44 != 0) &&
                 (uVar3 = *(ushort *)((long)param_1 + uVar15 * 2 + 0x192aa), uVar3 != 0)) {
                uVar19 = uVar6 - uVar3 & 0xffff;
                if (uVar19 <= uVar12) {
                  uVar14 = uVar3 & 0x7fff;
                  uVar15 = (ulong)uVar14;
                  uVar14 = uVar14 + uVar8;
                  if ((*(char *)((long)param_1 + (ulong)uVar14 + 200) == local_5a) &&
                     (*(char *)((long)param_1 + (ulong)(uVar14 - 1) + 200) == local_59))
                  goto LAB_0012de15;
                  uVar3 = *(ushort *)((long)param_1 + uVar15 * 2 + 0x192aa);
                  if (uVar3 != 0) {
                    uVar19 = uVar6 - uVar3 & 0xffff;
                    if (uVar19 <= uVar12) {
                      uVar14 = uVar3 & 0x7fff;
                      uVar15 = (ulong)uVar14;
                      uVar14 = uVar8 + uVar14;
                      if ((local_5a == *(char *)((long)param_1 + (ulong)uVar14 + 200)) &&
                         (local_59 == *(char *)((long)param_1 + (ulong)(uVar14 - 1) + 200)))
                      goto LAB_0012de15;
                      uVar3 = *(ushort *)((long)param_1 + uVar15 * 2 + 0x192aa);
                      if (uVar3 != 0) {
                        uVar19 = uVar6 - uVar3 & 0xffff;
                        if (uVar19 <= uVar12) goto code_r0x0012dddf;
                      }
                    }
                  }
                }
              }
              goto LAB_0012de8c;
            }
          }
          else {
            uVar11 = 0;
            if (uVar12 != 0) {
              if ((uVar4 & 0x80000) == 0) {
                uVar7 = 0;
                while ((uVar21 != uVar7 &&
                       (*(char *)((long)param_1 + (ulong)(uVar18 - 1 & 0x7fff) + 200) ==
                        *(char *)((long)param_1 + (ulong)(uVar18 + uVar7) + 200)))) {
                  uVar7 = uVar7 + 1;
                }
                if (uVar7 < 3) {
                  uVar7 = 0;
                  uVar11 = 0;
                }
                else {
                  uVar11 = 1;
                }
              }
              else {
                uVar11 = 0;
              }
            }
          }
          goto LAB_0012dea1;
        }
LAB_0012e245:
        param_1[0x16] = (long)pbVar23;
        param_1[0x17] = uVar16;
        goto LAB_0012e253;
      }
      goto LAB_0012e2e7;
    }
    if (param_3 != (ulong *)0x0) goto LAB_0012da23;
  }
  *param_5 = 0;
LAB_0012da36:
  *(undefined4 *)((long)param_1 + 0x84) = 0xfffffffe;
  return 0xfffffffe;
code_r0x0012dddf:
  uVar14 = uVar3 & 0x7fff;
  uVar15 = (ulong)uVar14;
  uVar14 = uVar8 + uVar14;
  if ((local_5a == *(char *)((long)param_1 + (ulong)uVar14 + 200)) &&
     (local_59 == *(char *)((long)param_1 + (ulong)(uVar14 - 1) + 200))) {
LAB_0012de15:
    if (uVar19 == 0) goto LAB_0012de8c;
    lVar22 = 0;
    do {
      uVar7 = (uint)lVar22;
      if (*(char *)((long)param_1 + lVar22 + uVar13 + 200) !=
          *(char *)((long)param_1 + lVar22 + uVar15 + 200)) break;
      uVar7 = uVar7 + 1;
      lVar22 = lVar22 + 1;
    } while ((uint)lVar22 < uVar21);
    if (uVar8 < uVar7) {
      uVar11 = uVar19;
      if (uVar7 == uVar21) goto LAB_0012de8c;
      local_5a = *(char *)((long)param_1 + (ulong)(uVar7 + uVar18) + 200);
      local_59 = *(char *)((long)param_1 + (ulong)((uVar7 + uVar18) - 1) + 200);
      uVar8 = uVar7;
    }
  }
  goto LAB_0012dd09;
LAB_0012de8c:
  if ((uVar7 == 3) && (0x1fff < uVar11)) {
LAB_0012dfd1:
    if (uVar10 == 0) {
LAB_0012e098:
      pbVar24 = (byte *)param_1[6];
      bVar2 = *(byte *)((long)param_1 + uVar13 + 200);
      *(int *)((long)param_1 + 0x54) = *(int *)((long)param_1 + 0x54) + 1;
      param_1[6] = (long)(pbVar24 + 1);
      *pbVar24 = bVar2;
      *(byte *)param_1[7] = *(byte *)param_1[7] >> 1;
      iVar20 = (int)param_1[10] + -1;
      if (iVar20 == 0) {
        *(undefined4 *)(param_1 + 10) = 8;
        param_1[7] = param_1[6];
        param_1[6] = param_1[6] + 1;
      }
      else {
        *(int *)(param_1 + 10) = iVar20;
      }
      psVar1 = (short *)((long)param_1 + (long)(int)(uint)bVar2 * 2 + 0x81ca);
      *psVar1 = *psVar1 + 1;
LAB_0012e1b7:
      uVar7 = 1;
    }
    else {
LAB_0012dfda:
      *(int *)((long)param_1 + 0x54) = *(int *)((long)param_1 + 0x54) + uVar10;
      iVar20 = *(int *)((long)param_1 + 100);
      *(char *)param_1[6] = (char)uVar10 + -3;
      uVar12 = iVar20 - 1;
      *(char *)(param_1[6] + 1) = (char)uVar12;
      *(char *)(param_1[6] + 2) = (char)(uVar12 >> 8);
      param_1[6] = param_1[6] + 3;
      *(byte *)param_1[7] = *(byte *)param_1[7] >> 1 | 0x80;
      iVar20 = (int)param_1[10] + -1;
      if (iVar20 == 0) {
        *(undefined4 *)(param_1 + 10) = 8;
        param_1[7] = param_1[6];
        param_1[6] = param_1[6] + 1;
      }
      else {
        *(int *)(param_1 + 10) = iVar20;
      }
      bVar2 = (&DAT_00184148)[uVar12 >> 8 & 0x7f];
      if (uVar12 < 0x200) {
        bVar2 = (&DAT_001843c8)[uVar12 & 0x1ff];
      }
      psVar1 = (short *)((long)param_1 + (ulong)bVar2 * 2 + 0x840a);
      *psVar1 = *psVar1 + 1;
      psVar1 = (short *)((long)param_1 +
                        (ulong)*(ushort *)(&DAT_001846c8 + (ulong)(uVar10 - 3) * 2) * 2 + 0x81ca);
      *psVar1 = *psVar1 + 1;
      uVar7 = (int)param_1[0xd] - 1;
LAB_0012e088:
      *(undefined4 *)(param_1 + 0xd) = 0;
    }
  }
  else {
LAB_0012dea1:
    if ((uVar18 == uVar11) || (((uVar4 >> 0x11 & 1) != 0 && (uVar7 < 6)))) goto LAB_0012dfd1;
    pcVar5 = (char *)param_1[6];
    if (uVar10 != 0) {
      if (uVar7 <= uVar10) goto LAB_0012dfda;
      uVar12 = *(uint *)((long)param_1 + 0x6c);
      *(int *)((long)param_1 + 0x54) = *(int *)((long)param_1 + 0x54) + 1;
      param_1[6] = (long)(pcVar5 + 1);
      *pcVar5 = (char)uVar12;
      *(byte *)param_1[7] = *(byte *)param_1[7] >> 1;
      iVar20 = (int)param_1[10] + -1;
      if (iVar20 == 0) {
        *(undefined4 *)(param_1 + 10) = 8;
        param_1[7] = param_1[6];
        param_1[6] = param_1[6] + 1;
      }
      else {
        *(int *)(param_1 + 10) = iVar20;
      }
      psVar1 = (short *)((long)param_1 + (ulong)(uVar12 & 0xff) * 2 + 0x81ca);
      *psVar1 = *psVar1 + 1;
      if (uVar7 < 0x80) goto LAB_0012e1a6;
      *(int *)((long)param_1 + 0x54) = *(int *)((long)param_1 + 0x54) + uVar7;
      uVar11 = uVar11 - 1;
      *(char *)param_1[6] = (char)uVar7 + -3;
      *(char *)(param_1[6] + 1) = (char)uVar11;
      *(char *)(param_1[6] + 2) = (char)(uVar11 >> 8);
      param_1[6] = param_1[6] + 3;
      *(byte *)param_1[7] = *(byte *)param_1[7] >> 1 | 0x80;
      iVar20 = (int)param_1[10] + -1;
      if (iVar20 == 0) {
        *(undefined4 *)(param_1 + 10) = 8;
        param_1[7] = param_1[6];
        param_1[6] = param_1[6] + 1;
      }
      else {
        *(int *)(param_1 + 10) = iVar20;
      }
      bVar2 = (&DAT_00184148)[uVar11 >> 8 & 0x7f];
      if (uVar11 < 0x200) {
        bVar2 = (&DAT_001843c8)[uVar11 & 0x1ff];
      }
      psVar1 = (short *)((long)param_1 + (ulong)bVar2 * 2 + 0x840a);
      *psVar1 = *psVar1 + 1;
      psVar1 = (short *)((long)param_1 +
                        (ulong)*(ushort *)(&DAT_001846c8 + (ulong)(uVar7 - 3) * 2) * 2 + 0x81ca);
      *psVar1 = *psVar1 + 1;
      goto LAB_0012e088;
    }
    if (uVar11 == 0) goto LAB_0012e098;
    if (((uVar4 & 0x10000) == 0 && *(int *)((long)param_1 + 0x1c) == 0) && (uVar7 < 0x80)) {
LAB_0012e1a6:
      bVar2 = *(byte *)((long)param_1 + uVar13 + 200);
      *(uint *)((long)param_1 + 100) = uVar11;
      *(uint *)(param_1 + 0xd) = uVar7;
      *(uint *)((long)param_1 + 0x6c) = (uint)bVar2;
      goto LAB_0012e1b7;
    }
    *(int *)((long)param_1 + 0x54) = *(int *)((long)param_1 + 0x54) + uVar7;
    uVar11 = uVar11 - 1;
    *pcVar5 = (char)uVar7 + -3;
    *(char *)(param_1[6] + 1) = (char)uVar11;
    *(char *)(param_1[6] + 2) = (char)(uVar11 >> 8);
    param_1[6] = param_1[6] + 3;
    *(byte *)param_1[7] = *(byte *)param_1[7] >> 1 | 0x80;
    iVar20 = (int)param_1[10] + -1;
    if (iVar20 == 0) {
      *(undefined4 *)(param_1 + 10) = 8;
      param_1[7] = param_1[6];
      param_1[6] = param_1[6] + 1;
    }
    else {
      *(int *)(param_1 + 10) = iVar20;
    }
    bVar2 = (&DAT_00184148)[uVar11 >> 8 & 0x7f];
    if (uVar11 < 0x200) {
      bVar2 = (&DAT_001843c8)[uVar11 & 0x1ff];
    }
    psVar1 = (short *)((long)param_1 + (ulong)bVar2 * 2 + 0x840a);
    *psVar1 = *psVar1 + 1;
    psVar1 = (short *)((long)param_1 +
                      (ulong)*(ushort *)(&DAT_001846c8 + (ulong)(uVar7 - 3) * 2) * 2 + 0x81ca);
    *psVar1 = *psVar1 + 1;
  }
  *(int *)((long)param_1 + 0x2c) = *(int *)((long)param_1 + 0x2c) + uVar7;
  *(int *)((long)param_1 + 0x24) = *(int *)((long)param_1 + 0x24) + uVar7;
  *(uint *)(param_1 + 5) = (int)param_1[5] - uVar7;
  uVar12 = *(uint *)((long)param_1 + 0x2c);
  if (0x8000 < uVar12) {
    uVar12 = 0x8000;
  }
  *(uint *)((long)param_1 + 0x2c) = uVar12;
  if (((ulong)param_1[6] <= (long)param_1 + 0x192a2U) &&
     ((*(uint *)((long)param_1 + 0x54) < 0x7c01 ||
      (((uint)(((int)param_1[6] - ((int)param_1 + 0x92aa)) * 0x73) >> 7 <
        *(uint *)((long)param_1 + 0x54) && ((*(byte *)((long)param_1 + 0x12) & 8) == 0))))))
  goto LAB_0012da76;
  param_1[0x16] = (long)pbVar23;
  param_1[0x17] = uVar16;
  iVar20 = sub_12b21c(param_1,0);
  if (iVar20 == 0) goto LAB_0012da76;
  if (-1 < iVar20) {
LAB_0012e253:
    if (((*(uint *)(param_1 + 2) & 0x3000) != 0) && (param_2 != (byte *)0x0)) {
      uVar9 = sub_12d58e((int)param_1[4],param_2,param_1[0x16] - (long)param_2);
      *(undefined4 *)(param_1 + 4) = uVar9;
    }
    if ((((param_6 != 0) && ((int)param_1[5] == 0)) && (param_1[0x17] == 0)) &&
       (*(int *)((long)param_1 + 0x74) == 0)) {
      iVar20 = sub_12b21c(param_1,param_6);
      if (iVar20 < 0) goto LAB_0012e2a3;
      *(uint *)(param_1 + 0xf) = (uint)(param_6 == 4);
      if (param_6 == 3) {
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)
                  ((long)param_1 + 0x292aa,0,0x10000);
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)
                  ((long)param_1 + 0x192aa,0,0x10000);
        *(undefined4 *)((long)param_1 + 0x2c) = 0;
      }
    }
LAB_0012e2e7:
    uVar16 = sub_12b7b3(param_1);
    *(int *)((long)param_1 + 0x84) = (int)uVar16;
    return uVar16;
  }
LAB_0012e2a3:
  return (ulong)*(uint *)((long)param_1 + 0x84);
}

