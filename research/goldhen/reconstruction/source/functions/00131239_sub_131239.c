/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_131239
 * address:    0x131239
 * size:       912 bytes, 253 instructions, 79 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_131239 @ 00131239
// undefined sub_131239()


undefined8 sub_131239(long param_1,byte *param_2,long param_3,uint param_4,uint *param_5)

{
  ushort uVar1;
  uint uVar2;
  long *plVar3;
  uint uVar4;
  ulong uVar5;
  ulong uVar6;
  int iVar7;
  char cVar8;
  char cVar9;
  byte bVar10;
  byte bVar11;
  long lVar12;
  byte *pbVar13;
  uint uVar14;
  byte *pbVar15;
  ulong uVar16;
  byte *pbVar17;
  long lVar18;
  long lVar19;
  long lVar20;
  
  if (param_5 != (uint *)0x0) {
    *param_5 = 0;
  }
  if (param_1 == 0) {
    return 0;
  }
  plVar3 = *(long **)(param_1 + 0x68);
  if ((param_2 == (byte *)0x0) || (plVar3 == (long *)0x0)) {
LAB_00131280:
    *(undefined4 *)(param_1 + 0x1c) = 0x18;
  }
  else {
    if (((*(byte *)((long)plVar3 + 0x61) & 8) == 0) &&
       ((((*(int *)(param_1 + 0x14) == 1 && ((param_4 & 0x300) == 0)) && (param_3 == 0)) &&
        (plVar3[9] != 0)))) {
      lVar20 = plVar3[8];
      uVar2 = *(uint *)(param_1 + 0x10);
      uVar4 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
      if (param_5 != (uint *)0x0) {
        *param_5 = 0;
      }
      if (uVar2 != 0) {
        lVar19 = (ulong)uVar2 - 1;
        lVar18 = 0;
        do {
          uVar16 = (lVar19 - lVar18 >> 1) + lVar18;
          uVar2 = *(uint *)(lVar20 + (uVar16 & 0xffffffff) * 4);
          lVar12 = (ulong)*(uint *)(plVar3[4] + (ulong)uVar2 * 4) + *plVar3;
          uVar1 = *(ushort *)(lVar12 + 0x1c);
          pbVar13 = (byte *)(lVar12 + 0x2e);
          uVar14 = (uint)uVar1;
          if (uVar4 < uVar1 || uVar4 == uVar1) {
            uVar14 = uVar4;
          }
          bVar10 = 0;
          pbVar15 = pbVar13 + uVar14;
          bVar11 = 0;
          pbVar17 = param_2;
          for (; pbVar13 < pbVar15; pbVar13 = pbVar13 + 1) {
            bVar10 = *pbVar13;
            if ((byte)(bVar10 + 0xbf) < 0x1a) {
              bVar10 = bVar10 + 0x20;
            }
            bVar11 = *pbVar17;
            if ((byte)(bVar11 + 0xbf) < 0x1a) {
              bVar11 = bVar11 + 0x20;
            }
            if (bVar10 != bVar11) goto LAB_0013138a;
            pbVar17 = pbVar17 + 1;
          }
          if (pbVar15 == pbVar13) {
            iVar7 = uVar1 - uVar4;
          }
          else {
LAB_0013138a:
            iVar7 = (uint)bVar10 - (uint)bVar11;
          }
          if (iVar7 == 0) {
            if (param_5 != (uint *)0x0) {
              *param_5 = uVar2;
            }
            return 1;
          }
          if (iVar7 < 0) {
            lVar18 = uVar16 + 1;
          }
          else {
            lVar19 = uVar16 - 1;
          }
        } while (lVar18 <= lVar19);
      }
    }
    else {
      uVar16 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
      if (0xffff < uVar16) goto LAB_00131280;
      if (param_3 == 0) {
        uVar5 = 0;
      }
      else {
        uVar5 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_3);
        if (0xffff < uVar5) goto LAB_00131280;
      }
      for (uVar2 = 0; uVar2 < *(uint *)(param_1 + 0x10); uVar2 = uVar2 + 1) {
        lVar20 = (ulong)*(uint *)((*(long **)(param_1 + 0x68))[4] + (ulong)uVar2 * 4) +
                 **(long **)(param_1 + 0x68);
        uVar1 = *(ushort *)(lVar20 + 0x1c);
        if (uVar16 <= uVar1) {
          lVar18 = lVar20 + 0x2e;
          if (uVar5 == 0) {
LAB_00131451:
            uVar6 = (ulong)uVar1;
            if (((param_4 >> 9 & 1) != 0) && (uVar4 = (uint)uVar1, uVar4 != 0)) {
              uVar6 = (ulong)(uVar4 - 1);
              do {
                iVar7 = (int)uVar6;
                bVar10 = *(char *)(lVar20 + 0x2e + uVar6) - 0x2f;
                if ((bVar10 < 0x2e) && ((-0x200000000802 >> (bVar10 & 0x3f) & 1U) == 0)) break;
                uVar6 = uVar6 - 1;
                iVar7 = (int)uVar6;
              } while (iVar7 != -1);
              uVar6 = (ulong)(uVar4 - (iVar7 + 1));
              lVar18 = lVar18 + (iVar7 + 1);
            }
            if (uVar6 == uVar16) {
              if ((param_4 >> 8 & 1) == 0) {
                lVar20 = 0;
                do {
                  if ((uint)uVar6 <= (uint)lVar20) goto LAB_00131488;
                  bVar10 = param_2[lVar20];
                  if ((byte)(bVar10 + 0xbf) < 0x1a) {
                    bVar10 = bVar10 + 0x20;
                  }
                  bVar11 = *(byte *)(lVar18 + lVar20);
                  if ((byte)(bVar11 + 0xbf) < 0x1a) {
                    bVar11 = bVar11 + 0x20;
                  }
                  lVar20 = lVar20 + 1;
                } while (bVar10 == bVar11);
              }
              else {
                iVar7 = (*(code *)s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587._41_8_)
                                  (param_2,lVar18,uVar16);
                if (iVar7 == 0) {
LAB_00131488:
                  if (param_5 == (uint *)0x0) {
                    return 1;
                  }
                  *param_5 = uVar2;
                  return 1;
                }
              }
            }
          }
          else if (*(ushort *)(lVar20 + 0x20) == uVar5) {
            lVar19 = (ulong)*(ushort *)(lVar20 + 0x1e) + (ulong)uVar1 + lVar18;
            if ((param_4 >> 8 & 1) == 0) {
              lVar12 = 0;
              do {
                if ((uint)*(ushort *)(lVar20 + 0x20) <= (uint)lVar12) goto LAB_00131451;
                cVar8 = *(char *)(param_3 + lVar12);
                if ((byte)(cVar8 + 0xbfU) < 0x1a) {
                  cVar8 = cVar8 + ' ';
                }
                cVar9 = *(char *)(lVar19 + lVar12);
                if ((byte)(cVar9 + 0xbfU) < 0x1a) {
                  cVar9 = cVar9 + ' ';
                }
                lVar12 = lVar12 + 1;
              } while (cVar8 == cVar9);
            }
            else {
              iVar7 = (*(code *)s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587._41_8_)
                                (param_3,lVar19,uVar5);
              if (iVar7 == 0) goto LAB_00131451;
            }
          }
        }
      }
    }
    *(undefined4 *)(param_1 + 0x1c) = 0x1c;
  }
  return 0;
}

