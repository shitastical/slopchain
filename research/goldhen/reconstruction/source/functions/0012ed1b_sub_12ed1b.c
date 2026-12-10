/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12ed1b
 * address:    0x12ed1b
 * size:       5576 bytes, 1480 instructions, 344 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12ed1b @ 0012ed1b
// undefined sub_12ed1b()


int sub_12ed1b(uint *param_1,uint *param_2,long *param_3,byte *param_4,byte *param_5,
                ulong *param_6,uint param_7)

{
  ushort *puVar1;
  uint *puVar2;
  short sVar3;
  uint *puVar4;
  uint *puVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  uint uVar11;
  uint *puVar12;
  long lVar13;
  ulong uVar14;
  byte *pbVar15;
  byte bVar16;
  uint uVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  int iVar22;
  int iVar23;
  undefined8 uVar24;
  byte *pbVar25;
  uint uVar26;
  uint uVar27;
  int iVar28;
  uint *puVar29;
  uint *puVar30;
  undefined1 uVar31;
  uint uVar32;
  uint *puVar33;
  uint uVar34;
  short *psVar35;
  int iVar36;
  uint uVar37;
  byte *pbVar38;
  ulong uVar39;
  bool bVar40;
  uint local_190;
  uint local_18c;
  byte *local_188;
  ulong local_180;
  byte *local_178;
  uint local_fc;
  uint *local_f0 [4];
  uint *local_d0;
  uint *local_c8;
  int local_bc [16];
  uint local_7c [19];
  
  puVar12 = (uint *)(*param_3 + (long)param_2);
  local_188 = (byte *)0x0;
  if (param_5 != (byte *)0x0) {
    local_188 = param_5 + *param_6;
  }
  local_178 = (byte *)0xffffffffffffffff;
  uVar7 = param_7 & 4;
  if (uVar7 == 0) {
    local_178 = param_5 + ((*param_6 - 1) - (long)param_4);
  }
  if ((((ulong)local_178 & (ulong)(local_178 + 1)) != 0) || (param_5 < param_4)) {
    *param_6 = 0;
    *param_3 = 0;
    return -3;
  }
  uVar27 = param_1[1];
  uVar39 = *(ulong *)(param_1 + 0xe);
  local_f0[0] = param_1 + 0x612;
  uVar37 = param_1[9];
  local_f0[1] = param_1 + 0x732;
  local_f0[2] = param_1 + 0x752;
  local_f0[3] = param_1 + 0x765;
  puVar2 = param_1 + 0x7ad;
  local_d0 = puVar2;
  local_c8 = param_1 + 0x7b5;
  local_18c = param_1[8];
  local_190 = param_1[10];
  local_180 = *(ulong *)(param_1 + 0x10);
  uVar26 = *param_1;
  puVar30 = param_2;
  puVar29 = param_2;
  pbVar38 = param_5;
  pbVar15 = param_5;
  switch(uVar26) {
  case 0:
    param_1[7] = 1;
    param_1[2] = 0;
    param_1[3] = 0;
    param_1[4] = 1;
    if ((param_7 & 1) != 0) {
      uVar39 = 0;
      uVar27 = uVar26;
      uVar37 = uVar26;
      local_190 = uVar26;
      local_18c = uVar26;
      goto switchD_0012eea2_caseD_1;
    }
    local_190 = 0;
    local_18c = 0;
    uVar37 = 0;
    uVar39 = 0;
    uVar27 = 0;
    goto LAB_0012f001;
  case 1:
switchD_0012eea2_caseD_1:
    if (puVar12 <= param_2) {
      *param_1 = 1;
      iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
      goto LAB_00130161;
    }
    puVar30 = (uint *)((long)param_2 + 1);
    param_1[2] = (uint)(byte)*param_2;
    goto LAB_0012ef3f;
  case 2:
LAB_0012ef3f:
    if (puVar12 <= puVar30) {
      *param_1 = 2;
      iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
      goto LAB_00130161;
    }
    puVar29 = (uint *)((long)puVar30 + 1);
    uVar26 = *puVar30;
    uVar37 = 1;
    param_1[3] = (uint)(byte)uVar26;
    if ((param_1[2] * 0x100 + (uint)(byte)uVar26) % 0x1f == 0) {
      uVar37 = (uint)((*(ulong *)(param_1 + 2) & 0x200000000f) != 8);
    }
    if (uVar7 == 0) {
      bVar16 = (char)(param_1[2] >> 4) + 8;
      uVar26 = 1;
      if ((uint)(1 << (bVar16 & 0x1f)) < 0x8001) {
        uVar26 = (uint)((ulong)(local_178 + 1) >> (bVar16 & 0x3f) == 0);
      }
      uVar37 = uVar37 | uVar26;
    }
    if (uVar37 == 0) goto LAB_0012f03d;
LAB_0012efeb:
    *param_1 = 0x24;
    break;
  case 3:
LAB_0012f001:
    while (puVar30 < puVar12) {
      puVar29 = (uint *)((long)puVar30 + 1);
      uVar39 = uVar39 | (ulong)(byte)*puVar30 << ((byte)uVar27 & 0x3f);
      uVar27 = uVar27 + 8;
LAB_0012f03d:
      while (puVar30 = puVar29, 2 < uVar27) {
        uVar27 = uVar27 - 3;
        uVar26 = (uint)uVar39 & 7;
        uVar39 = uVar39 >> 3;
        param_1[5] = uVar26;
        uVar26 = uVar26 >> 1;
        param_1[6] = uVar26;
        if (uVar26 == 0) {
          for (; puVar30 = puVar29, uVar27 < (uVar27 & 7); uVar27 = uVar27 + 8) {
LAB_0012f069:
            if (puVar12 <= puVar30) {
              *param_1 = 5;
              iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
              goto LAB_00130161;
            }
            puVar29 = (uint *)((long)puVar30 + 1);
            uVar39 = uVar39 | (ulong)(byte)*puVar30 << ((byte)uVar27 & 0x3f);
          }
          uVar37 = 0;
          bVar16 = (byte)uVar27;
          uVar27 = uVar27 & 0xfffffff8;
          uVar39 = uVar39 >> (bVar16 & 7);
          do {
            puVar30 = puVar29;
            if (uVar27 == 0) {
LAB_0012f123:
              if (puVar12 <= puVar30) {
                *param_1 = 7;
                iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
                goto LAB_00130161;
              }
              puVar29 = (uint *)((long)puVar30 + 1);
              *(byte *)((long)param_1 + (ulong)uVar37 + 0x1ee7) = (byte)*puVar30;
            }
            else {
              for (; puVar30 = puVar29, uVar27 < 8; uVar27 = uVar27 + 8) {
LAB_0012f0c8:
                if (puVar12 <= puVar30) {
                  *param_1 = 6;
                  iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
                  goto LAB_00130161;
                }
                puVar29 = (uint *)((long)puVar30 + 1);
                uVar39 = uVar39 | (ulong)(byte)*puVar30 << ((byte)uVar27 & 0x3f);
              }
              uVar27 = uVar27 - 8;
              *(char *)((long)param_1 + (ulong)uVar37 + 0x1ee7) = (char)uVar39;
              uVar39 = uVar39 >> 8;
            }
            uVar37 = uVar37 + 1;
          } while (uVar37 < 4);
          uVar37 = (uint)*(ushort *)((long)param_1 + 0x1ee7);
          if (*(ushort *)((long)param_1 + 0x1ee7) != (ushort)~*(ushort *)((long)param_1 + 0x1ee9))
          goto LAB_0012f191;
          for (; uVar37 != 0; uVar37 = uVar37 - 1) {
            if (uVar27 == 0) goto LAB_0012f2d0;
            for (; puVar30 = puVar29, uVar27 < 8; uVar27 = uVar27 + 8) {
LAB_0012f1a4:
              if (puVar12 <= puVar30) {
                *param_1 = 0x33;
                iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
                goto LAB_00130161;
              }
              puVar29 = (uint *)((long)puVar30 + 1);
              uVar39 = uVar39 | (ulong)(byte)*puVar30 << ((byte)uVar27 & 0x3f);
            }
            local_18c = (uint)uVar39 & 0xff;
            uVar27 = uVar27 - 8;
            uVar39 = uVar39 >> 8;
            pbVar15 = pbVar38;
LAB_0012f1fc:
            if (local_188 <= pbVar15) {
              *param_1 = 0x34;
              goto LAB_0012f242;
            }
            pbVar38 = pbVar15 + 1;
            *pbVar15 = (byte)local_18c;
          }
        }
        else {
          if (uVar26 == 3) goto LAB_0012f2eb;
          if (uVar26 == 1) {
            param_1[0xb] = 0x120;
            param_1[0xc] = 0x20;
            (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(puVar2,5,0x20);
            lVar13 = 0;
            do {
              *(undefined1 *)((long)param_1 + lVar13 + 0x1d94) = 8;
              lVar13 = lVar13 + 1;
            } while (lVar13 != 0x90);
            lVar13 = 0;
            do {
              *(undefined1 *)((long)param_1 + lVar13 + 0x1e24) = 9;
              lVar13 = lVar13 + 1;
            } while (lVar13 != 0x70);
            lVar13 = 0;
            do {
              *(undefined1 *)((long)param_1 + lVar13 + 0x1e94) = 7;
              lVar13 = lVar13 + 1;
            } while (lVar13 != 0x18);
            lVar13 = 0;
            do {
              *(undefined1 *)((long)param_1 + lVar13 + 0x1eac) = 8;
              lVar13 = lVar13 + 1;
            } while (lVar13 != 8);
          }
          else {
            uVar37 = 0;
            do {
              if (uVar27 < (uint)(int)(char)(&DAT_00188e7f)[uVar37]) {
LAB_0012f3ac:
                do {
                  if (puVar12 <= puVar29) {
                    *param_1 = 0xb;
                    iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
                    puVar30 = puVar29;
                    goto LAB_00130161;
                  }
                  uVar26 = *puVar29;
                  uVar11 = uVar27 + 8;
                  puVar29 = (uint *)((long)puVar29 + 1);
                  uVar39 = uVar39 | (ulong)(byte)uVar26 << ((byte)uVar27 & 0x3f);
                  uVar27 = uVar11;
                } while (uVar11 < (uint)(int)(char)(&DAT_00188e7f)[uVar37]);
              }
              bVar16 = (&DAT_00188e7f)[uVar37];
              uVar11 = uVar37 + 1;
              uVar27 = uVar27 - (int)(char)bVar16;
              uVar26 = (uint)uVar39;
              uVar39 = uVar39 >> (bVar16 & 0x3f);
              param_1[(ulong)uVar37 + 0xb] =
                   ((1 << (bVar16 & 0x1f)) - 1U & uVar26) + (uint)(ushort)(&DAT_00183f1e)[uVar37];
              uVar37 = uVar11;
            } while (uVar11 < 3);
            (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(param_1 + 0x7b5,0,0x13);
            for (uVar37 = 0; uVar37 < param_1[0xd]; uVar37 = uVar37 + 1) {
              for (; puVar30 = puVar29, uVar27 < 3; uVar27 = uVar27 + 8) {
LAB_0012f46e:
                if (puVar12 <= puVar30) {
                  *param_1 = 0xe;
                  iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
                  goto LAB_00130161;
                }
                puVar29 = (uint *)((long)puVar30 + 1);
                uVar39 = uVar39 | (ulong)(byte)*puVar30 << ((byte)uVar27 & 0x3f);
              }
              bVar16 = (byte)uVar39;
              uVar39 = uVar39 >> 3;
              uVar27 = uVar27 - 3;
              *(byte *)((long)param_1 + (ulong)(byte)(&DAT_00184098)[uVar37] + 0x1ed4) = bVar16 & 7;
            }
            param_1[0xd] = 0x13;
          }
          while (uVar14 = (ulong)param_1[6], -1 < (int)param_1[6]) {
            puVar30 = param_1 + uVar14 * 0x200 + 0x12;
            puVar4 = local_f0[uVar14];
            puVar5 = local_f0[uVar14 + 3];
            (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_bc,0,0x40);
            (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(puVar30,0,0x800);
            if (param_1[6] == 0) {
              uVar24 = 0x480;
              puVar33 = param_1 + 0x612;
            }
            else if (param_1[6] == 1) {
              uVar24 = 0x80;
              puVar33 = param_1 + 0x732;
            }
            else {
              uVar24 = 0x4c;
              puVar33 = param_1 + 0x752;
            }
            (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(puVar33,0,uVar24);
            uVar26 = param_1[6];
            uVar11 = param_1[(ulong)uVar26 + 0xb];
            for (lVar13 = 0; (uint)lVar13 < uVar11; lVar13 = lVar13 + 1) {
              local_bc[*(byte *)((long)puVar5 + lVar13)] =
                   local_bc[*(byte *)((long)puVar5 + lVar13)] + 1;
            }
            local_7c[0] = 0;
            local_7c[1] = 0;
            lVar13 = 0;
            iVar10 = 0;
            uVar17 = 0;
            do {
              iVar36 = *(int *)((long)local_bc + lVar13 + 4);
              uVar17 = uVar17 + iVar36;
              iVar10 = (iVar36 + iVar10) * 2;
              *(int *)((long)local_7c + lVar13 + 8) = iVar10;
              lVar13 = lVar13 + 4;
            } while (lVar13 != 0x3c);
            if ((iVar10 != 0x10000) && (1 < uVar17)) goto LAB_0012f4f0;
            iVar10 = -1;
            for (lVar13 = 0; (uint)lVar13 < uVar11; lVar13 = lVar13 + 1) {
              bVar16 = *(byte *)((long)puVar5 + lVar13);
              uVar32 = (uint)bVar16;
              uVar17 = (uint)bVar16;
              if (bVar16 != 0) {
                uVar14 = (ulong)local_7c[uVar17];
                local_7c[uVar17] = local_7c[uVar17] + 1;
                uVar9 = 0;
                local_fc = uVar17;
                do {
                  uVar8 = uVar9;
                  uVar6 = uVar8 * 2;
                  uVar34 = (uint)uVar14 & 1;
                  uVar14 = uVar14 >> 1;
                  uVar9 = uVar6 | uVar34;
                  local_fc = local_fc - 1;
                } while (local_fc != 0);
                if (uVar17 < 0xb) {
                  for (; uVar9 < 0x400; uVar9 = uVar9 + (1 << (bVar16 & 0x1f))) {
                    *(ushort *)((long)puVar30 + (ulong)uVar9 * 2) =
                         (ushort)bVar16 << 9 | (ushort)lVar13;
                  }
                }
                else {
                  psVar35 = (short *)((ulong)(uVar6 & 0x3ff | uVar34) * 2 + (long)puVar30);
                  sVar3 = *psVar35;
                  iVar36 = (int)sVar3;
                  iVar18 = iVar10;
                  if (sVar3 == 0) {
                    *psVar35 = (short)iVar10;
                    iVar18 = iVar10 + -2;
                    iVar36 = iVar10;
                  }
                  uVar17 = (uVar8 & 0x7fffffff) >> 8;
                  while( true ) {
                    uVar17 = uVar17 >> 1;
                    puVar1 = (ushort *)((long)puVar4 + (long)(int)((uVar17 & 1) - iVar36) * 2 + -2);
                    if (uVar32 == 0xb) break;
                    iVar36 = (int)(short)*puVar1;
                    if (*puVar1 == 0) {
                      *puVar1 = (ushort)iVar18;
                      iVar36 = iVar18;
                      iVar18 = iVar18 + -2;
                    }
                    uVar32 = uVar32 - 1;
                  }
                  *puVar1 = (ushort)lVar13;
                  iVar10 = iVar18;
                }
              }
            }
            if (uVar26 == 2) {
              uVar37 = 0;
              while (uVar37 < param_1[0xc] + param_1[0xb]) {
                if (uVar27 < 0xf) {
                  if ((long)puVar12 - (long)puVar29 < 2) {
                    do {
                      sVar3 = *(short *)((long)param_1 + (ulong)((uint)uVar39 & 0x3ff) * 2 + 0x1048)
                      ;
                      uVar26 = (uint)sVar3;
                      if (sVar3 < 0) {
                        if (10 < uVar27) {
                          iVar10 = 10;
                          do {
                            sVar3 = *(short *)((long)param_1 +
                                              ((ulong)((uint)(uVar39 >> ((byte)iVar10 & 0x3f)) & 1)
                                               + 0xea0 + (long)(int)~uVar26) * 2 + 8);
                            uVar26 = (uint)sVar3;
                            if (-1 < sVar3) goto LAB_0012f60f;
                            uVar11 = iVar10 + 2;
                            iVar10 = iVar10 + 1;
                          } while (uVar11 <= uVar27);
                        }
                      }
                      else if (((int)uVar26 >> 9) - 1U < uVar27) break;
LAB_0012f500:
                      if (puVar12 <= puVar29) {
                        uVar7 = 0x10;
                        iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
                        goto LAB_0012f7d6;
                      }
                      uVar26 = *puVar29;
                      uVar11 = uVar27 + 8;
                      puVar29 = (uint *)((long)puVar29 + 1);
                      uVar39 = uVar39 | (ulong)(byte)uVar26 << ((byte)uVar27 & 0x3f);
                      uVar27 = uVar11;
                    } while (uVar11 < 0xf);
                  }
                  else {
                    pbVar15 = (byte *)((long)puVar29 + 1);
                    uVar26 = *puVar29;
                    puVar29 = (uint *)((long)puVar29 + 2);
                    uVar39 = uVar39 | (ulong)*pbVar15 << ((byte)uVar27 + 8 & 0x3f) |
                                      (ulong)(byte)uVar26 << ((byte)uVar27 & 0x3f);
                    uVar27 = uVar27 + 0x10;
                  }
                }
LAB_0012f60f:
                sVar3 = *(short *)((long)param_1 + (ulong)((uint)uVar39 & 0x3ff) * 2 + 0x1048);
                local_18c = (uint)sVar3;
                if (sVar3 < 0) {
                  iVar10 = 10;
                  do {
                    bVar16 = (byte)iVar10;
                    iVar10 = iVar10 + 1;
                    sVar3 = *(short *)((long)param_1 +
                                      ((ulong)((uint)(uVar39 >> (bVar16 & 0x3f)) & 1) + 0xea0 +
                                      (long)(int)~local_18c) * 2 + 8);
                    local_18c = (uint)sVar3;
                  } while (sVar3 < 0);
                }
                else {
                  iVar10 = (int)local_18c >> 9;
                  local_18c = local_18c & 0x1ff;
                }
                uVar27 = uVar27 - iVar10;
                uVar39 = uVar39 >> ((byte)iVar10 & 0x3f);
                if ((int)local_18c < 0x10) {
                  uVar14 = (ulong)uVar37;
                  uVar37 = uVar37 + 1;
                  *(byte *)((long)param_1 + uVar14 + 0x1eeb) = (byte)local_18c;
                }
                else {
                  if ((local_18c == 0x10) && (uVar37 == 0)) {
                    local_18c = 0x10;
                    goto LAB_0012f654;
                  }
                  local_190 = (uint)(char)(&DAT_00188e74)[local_18c - 0x10];
                  bVar40 = uVar27 < local_190;
                  while (bVar40) {
LAB_0012f67e:
                    if (puVar12 <= puVar29) {
                      uVar7 = 0x12;
                      iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
                      goto LAB_0012f7d6;
                    }
                    uVar26 = *puVar29;
                    puVar29 = (uint *)((long)puVar29 + 1);
                    uVar39 = uVar39 | (ulong)(byte)uVar26 << ((byte)uVar27 & 0x3f);
                    bVar40 = uVar27 + 8 < local_190;
                    uVar27 = uVar27 + 8;
                  }
                  uVar31 = 0;
                  uVar27 = uVar27 - local_190;
                  uVar26 = (uint)uVar39;
                  uVar39 = uVar39 >> ((byte)local_190 & 0x3f);
                  iVar10 = ((1 << ((byte)local_190 & 0x1f)) - 1U & uVar26) +
                           (int)(char)(&DAT_00188e83)[local_18c - 0x10];
                  if (local_18c == 0x10) {
                    uVar31 = *(undefined1 *)((long)param_1 + (ulong)(uVar37 - 1) + 0x1eeb);
                  }
                  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)
                            ((long)param_1 + (ulong)uVar37 + 0x1eeb,uVar31,iVar10);
                  uVar37 = uVar37 + iVar10;
                }
              }
              if (param_1[0xc] + param_1[0xb] != uVar37) goto LAB_0012f775;
              (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                        (param_1 + 0x765,(long)param_1 + 0x1eeb);
              (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                        (puVar2,(long)param_1 + 0x1eeb + (ulong)param_1[0xb],param_1[0xc]);
            }
            param_1[6] = param_1[6] - 1;
          }
LAB_0012fa31:
          while( true ) {
            bVar16 = (byte)uVar27;
            uVar26 = uVar27;
            if ((long)puVar12 - (long)puVar29 < 4) break;
            if ((long)local_188 - (long)pbVar38 < 2) {
              if (uVar27 < 0xf) goto LAB_0012fb13;
              goto LAB_0012fb33;
            }
            if (uVar27 < 0x1e) {
              uVar37 = *puVar29;
              puVar29 = puVar29 + 1;
              uVar27 = uVar27 + 0x20;
              uVar39 = uVar39 | (ulong)uVar37 << (bVar16 & 0x3f);
            }
            uVar37 = (uint)*(short *)((long)param_1 + (ulong)((uint)uVar39 & 0x3ff) * 2 + 0x48);
            if ((int)uVar37 < 0) {
              iVar10 = 10;
              do {
                bVar16 = (byte)iVar10;
                iVar10 = iVar10 + 1;
                uVar37 = (uint)*(short *)((long)param_1 +
                                         ((ulong)((uint)(uVar39 >> (bVar16 & 0x3f)) & 1) + 0xc20 +
                                         (long)(int)~uVar37) * 2 + 8);
              } while ((int)uVar37 < 0);
            }
            else {
              iVar10 = (int)uVar37 >> 9;
            }
            uVar27 = uVar27 - iVar10;
            uVar39 = uVar39 >> ((byte)iVar10 & 0x3f);
            uVar26 = uVar37;
            if ((uVar37 >> 8 & 1) != 0) goto LAB_0012fc89;
            sVar3 = *(short *)((long)param_1 + (ulong)((uint)uVar39 & 0x3ff) * 2 + 0x48);
            uVar26 = (uint)sVar3;
            if (sVar3 < 0) {
              iVar10 = 10;
              do {
                bVar16 = (byte)iVar10;
                iVar10 = iVar10 + 1;
                sVar3 = *(short *)((long)param_1 +
                                  ((ulong)((uint)(uVar39 >> (bVar16 & 0x3f)) & 1) + 0xc20 +
                                  (long)(int)~uVar26) * 2 + 8);
                uVar26 = (uint)sVar3;
              } while (sVar3 < 0);
            }
            else {
              iVar10 = (int)uVar26 >> 9;
            }
            uVar27 = uVar27 - iVar10;
            uVar39 = uVar39 >> ((byte)iVar10 & 0x3f);
            *pbVar38 = (byte)uVar37;
            if ((uVar26 >> 8 & 1) != 0) {
              pbVar38 = pbVar38 + 1;
              goto LAB_0012fc89;
            }
            pbVar38[1] = (byte)uVar26;
            pbVar38 = pbVar38 + 2;
          }
          if (uVar27 < 0xf) {
            if ((long)puVar12 - (long)puVar29 < 2) {
              do {
                sVar3 = *(short *)((long)param_1 + (ulong)((uint)uVar39 & 0x3ff) * 2 + 0x48);
                uVar11 = (uint)sVar3;
                uVar26 = uVar27;
                if (sVar3 < 0) {
                  if (10 < uVar27) {
                    iVar10 = 10;
                    do {
                      sVar3 = *(short *)((long)param_1 +
                                        ((ulong)((uint)(uVar39 >> ((byte)iVar10 & 0x3f)) & 1) +
                                         0xc20 + (long)(int)~uVar11) * 2 + 8);
                      uVar11 = (uint)sVar3;
                      if (-1 < sVar3) goto LAB_0012fb33;
                      uVar17 = iVar10 + 2;
                      iVar10 = iVar10 + 1;
                    } while (uVar17 <= uVar27);
                  }
                }
                else if (((int)uVar11 >> 9) - 1U < uVar27) break;
LAB_0012fac3:
                if (puVar12 <= puVar29) {
                  *param_1 = 0x17;
                  iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
                  puVar30 = puVar29;
                  goto LAB_00130161;
                }
                uVar11 = *puVar29;
                uVar26 = uVar27 + 8;
                puVar29 = (uint *)((long)puVar29 + 1);
                uVar39 = uVar39 | (ulong)(byte)uVar11 << ((byte)uVar27 & 0x3f);
                uVar27 = uVar26;
              } while (uVar26 < 0xf);
            }
            else {
LAB_0012fb13:
              pbVar15 = (byte *)((long)puVar29 + 1);
              uVar37 = *puVar29;
              puVar29 = (uint *)((long)puVar29 + 2);
              uVar39 = uVar39 | (ulong)*pbVar15 << (bVar16 + 8 & 0x3f) |
                                (ulong)(byte)uVar37 << (bVar16 & 0x3f);
              uVar26 = uVar27 + 0x10;
            }
          }
LAB_0012fb33:
          sVar3 = *(short *)((long)param_1 + (ulong)((uint)uVar39 & 0x3ff) * 2 + 0x48);
          uVar27 = (uint)sVar3;
          if (sVar3 < 0) {
            iVar10 = 10;
            uVar37 = uVar27;
            do {
              bVar16 = (byte)iVar10;
              iVar10 = iVar10 + 1;
              sVar3 = *(short *)((long)param_1 +
                                ((ulong)((uint)(uVar39 >> (bVar16 & 0x3f)) & 1) + 0xc20 +
                                (long)(int)~uVar37) * 2 + 8);
              uVar37 = (uint)sVar3;
            } while (sVar3 < 0);
          }
          else {
            uVar37 = uVar27 & 0x1ff;
            iVar10 = (int)uVar27 >> 9;
          }
          uVar27 = uVar26 - iVar10;
          uVar39 = uVar39 >> ((byte)iVar10 & 0x3f);
          pbVar15 = pbVar38;
          uVar26 = uVar37;
          if ((int)uVar37 < 0x100) {
LAB_0012fb9c:
            if (local_188 <= pbVar15) {
              *param_1 = 0x18;
              goto LAB_0012f242;
            }
            *pbVar15 = (byte)uVar37;
            pbVar38 = pbVar15 + 1;
            goto LAB_0012fa31;
          }
LAB_0012fc89:
          uVar37 = uVar26 & 0x1ff;
          if (uVar37 != 0x100) {
            uVar26 = uVar37 - 0x101;
            uVar37 = (uint)*(ushort *)(&DAT_00183fa8 + (ulong)uVar26 * 2);
            local_190 = (uint)(byte)(&DAT_00183f88)[uVar26];
            if ((&DAT_00183f88)[uVar26] != 0) {
              bVar40 = uVar27 < local_190;
              while (puVar30 = puVar29, bVar40) {
LAB_0012fccd:
                if (puVar12 <= puVar30) {
                  *param_1 = 0x19;
                  iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
                  goto LAB_00130161;
                }
                puVar29 = (uint *)((long)puVar30 + 1);
                uVar39 = uVar39 | (ulong)(byte)*puVar30 << ((byte)uVar27 & 0x3f);
                bVar40 = uVar27 + 8 < local_190;
                uVar27 = uVar27 + 8;
              }
              uVar27 = uVar27 - local_190;
              uVar26 = (uint)uVar39;
              uVar39 = uVar39 >> ((byte)local_190 & 0x3f);
              uVar37 = uVar37 + ((1 << ((byte)local_190 & 0x1f)) - 1U & uVar26);
            }
            uVar26 = uVar27;
            if (uVar27 < 0xf) {
              if ((long)puVar12 - (long)puVar29 < 2) {
                do {
                  sVar3 = *(short *)((long)param_1 + (ulong)((uint)uVar39 & 0x3ff) * 2 + 0x848);
                  uVar11 = (uint)sVar3;
                  uVar26 = uVar27;
                  if (sVar3 < 0) {
                    if (10 < uVar27) {
                      iVar10 = 10;
                      do {
                        sVar3 = *(short *)((long)param_1 +
                                          ((ulong)((uint)(uVar39 >> ((byte)iVar10 & 0x3f)) & 1) +
                                           0xe60 + (long)(int)~uVar11) * 2 + 8);
                        uVar11 = (uint)sVar3;
                        if (-1 < sVar3) goto LAB_0012fe0d;
                        uVar17 = iVar10 + 2;
                        iVar10 = iVar10 + 1;
                      } while (uVar17 <= uVar27);
                    }
                  }
                  else if (((int)uVar11 >> 9) - 1U < uVar27) break;
LAB_0012fda2:
                  if (puVar12 <= puVar29) {
                    *param_1 = 0x1a;
                    iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
                    puVar30 = puVar29;
                    goto LAB_00130161;
                  }
                  uVar11 = *puVar29;
                  uVar26 = uVar27 + 8;
                  puVar29 = (uint *)((long)puVar29 + 1);
                  uVar39 = uVar39 | (ulong)(byte)uVar11 << ((byte)uVar27 & 0x3f);
                  uVar27 = uVar26;
                } while (uVar26 < 0xf);
              }
              else {
                pbVar15 = (byte *)((long)puVar29 + 1);
                uVar11 = *puVar29;
                puVar29 = (uint *)((long)puVar29 + 2);
                uVar26 = uVar27 + 0x10;
                uVar39 = uVar39 | (ulong)*pbVar15 << ((byte)uVar27 + 8 & 0x3f) |
                                  (ulong)(byte)uVar11 << ((byte)uVar27 & 0x3f);
              }
            }
LAB_0012fe0d:
            uVar27 = (uint)*(short *)((long)param_1 + (ulong)((uint)uVar39 & 0x3ff) * 2 + 0x848);
            uVar14 = (ulong)uVar27;
            if ((int)uVar27 < 0) {
              iVar10 = 10;
              do {
                bVar16 = (byte)iVar10;
                iVar10 = iVar10 + 1;
                uVar27 = (uint)*(short *)((long)param_1 +
                                         ((ulong)((uint)(uVar39 >> (bVar16 & 0x3f)) & 1) + 0xe60 +
                                         (long)(int)~(uint)uVar14) * 2 + 8);
                uVar14 = (ulong)uVar27;
              } while ((int)uVar27 < 0);
            }
            else {
              iVar10 = (int)uVar27 >> 9;
              uVar14 = (ulong)(uVar27 & 0x1ff);
            }
            uVar27 = uVar26 - iVar10;
            uVar39 = uVar39 >> ((byte)iVar10 & 0x3f);
            local_190 = (uint)(byte)(&DAT_00183f28)[uVar14];
            local_18c = (uint)*(ushort *)(&DAT_00183f48 + uVar14 * 2);
            if ((&DAT_00183f28)[uVar14] != 0) {
              bVar40 = uVar27 < local_190;
              while (puVar30 = puVar29, bVar40) {
LAB_0012fe90:
                if (puVar12 <= puVar30) {
                  *param_1 = 0x1b;
                  iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
                  goto LAB_00130161;
                }
                puVar29 = (uint *)((long)puVar30 + 1);
                uVar39 = uVar39 | (ulong)(byte)*puVar30 << ((byte)uVar27 & 0x3f);
                bVar40 = uVar27 + 8 < local_190;
                uVar27 = uVar27 + 8;
              }
              uVar27 = uVar27 - local_190;
              local_18c = local_18c + ((1 << ((byte)local_190 & 0x1f)) - 1U & (uint)uVar39);
              uVar39 = uVar39 >> ((byte)local_190 & 0x3f);
            }
            local_180 = (long)pbVar38 - (long)param_4;
            if (((local_18c == 0) || (local_180 < local_18c)) && (uVar7 != 0)) goto LAB_0012ff1e;
            pbVar15 = param_4 + (local_180 - local_18c & (ulong)local_178);
            pbVar25 = pbVar15;
            if (pbVar15 <= pbVar38) {
              pbVar25 = pbVar38;
            }
            uVar26 = uVar37;
            if (local_188 < pbVar25 + uVar37) {
              while (uVar37 = 0xffffffff, uVar26 != 0) {
                uVar37 = uVar26 - 1;
                pbVar15 = pbVar38;
LAB_0012ff60:
                if (local_188 <= pbVar15) {
                  *param_1 = 0x35;
                  goto LAB_0012f242;
                }
                pbVar38 = pbVar15 + 1;
                *pbVar15 = param_4[local_180 - local_18c & (ulong)local_178];
                local_180 = local_180 + 1;
                uVar26 = uVar37;
              }
            }
            else {
              for (; 2 < uVar37; uVar37 = uVar37 - 3) {
                *pbVar38 = *pbVar15;
                pbVar38[1] = pbVar15[1];
                pbVar38[2] = pbVar15[2];
                pbVar15 = pbVar15 + 3;
                pbVar38 = pbVar38 + 3;
              }
              if (uVar37 != 0) {
                *pbVar38 = *pbVar15;
                if (uVar37 == 2) {
                  pbVar38[1] = pbVar15[1];
                }
                pbVar38 = pbVar38 + uVar37;
              }
            }
            goto LAB_0012fa31;
          }
        }
LAB_00130004:
        if ((param_1[5] & 1) != 0) goto LAB_00130054;
      }
    }
    *param_1 = 3;
    iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
    goto LAB_00130161;
  default:
    break;
  case 5:
    goto LAB_0012f069;
  case 6:
    goto LAB_0012f0c8;
  case 7:
    goto LAB_0012f123;
  case 9:
    goto LAB_0012f233;
  case 10:
LAB_0012f2eb:
    *param_1 = 10;
    break;
  case 0xb:
    goto LAB_0012f3ac;
  case 0xe:
    goto LAB_0012f46e;
  case 0x10:
    goto LAB_0012f500;
  case 0x11:
LAB_0012f654:
    uVar7 = 0x11;
    goto LAB_0012f659;
  case 0x12:
    goto LAB_0012f67e;
  case 0x15:
LAB_0012f775:
    uVar7 = 0x15;
    goto LAB_0012f659;
  case 0x17:
    goto LAB_0012fac3;
  case 0x18:
    goto LAB_0012fb9c;
  case 0x19:
    goto LAB_0012fccd;
  case 0x1a:
    goto LAB_0012fda2;
  case 0x1b:
    goto LAB_0012fe90;
  case 0x20:
    goto LAB_00130018;
  case 0x22:
    goto LAB_0013014a;
  case 0x23:
LAB_0012f4f0:
    uVar7 = 0x23;
LAB_0012f659:
    iVar10 = -1;
LAB_0012f7d6:
    *param_1 = uVar7;
    puVar30 = puVar29;
    goto LAB_00130161;
  case 0x24:
    goto LAB_0012efeb;
  case 0x25:
LAB_0012ff1e:
    *param_1 = 0x25;
    break;
  case 0x26:
    goto LAB_0012f253;
  case 0x27:
LAB_0012f191:
    *param_1 = 0x27;
    break;
  case 0x29:
    goto LAB_001300a5;
  case 0x2a:
    goto LAB_001300f9;
  case 0x33:
    goto LAB_0012f1a4;
  case 0x34:
    goto LAB_0012f1fc;
  case 0x35:
    goto LAB_0012ff60;
  }
  iVar10 = -1;
  puVar30 = puVar29;
LAB_00130161:
  if ((0x21UL >> ((char)iVar10 + 4U & 0x3f) & 1) == 0) {
    for (; (param_2 < puVar30 && (7 < uVar27)); uVar27 = uVar27 - 8) {
      puVar30 = (uint *)((long)puVar30 + -1);
    }
  }
  param_1[1] = uVar27;
  *(ulong *)(param_1 + 0xe) = ~(-1L << ((byte)uVar27 & 0x3f)) & uVar39;
  param_1[9] = uVar37;
  uVar39 = (long)pbVar38 - (long)param_5;
  param_1[8] = local_18c;
  param_1[10] = local_190;
  *(ulong *)(param_1 + 0x10) = local_180;
  *param_3 = (long)puVar30 - (long)param_2;
  *param_6 = uVar39;
  if (((param_7 & 9) != 0) && (-1 < iVar10)) {
    uVar27 = param_1[7] & 0xffff;
    uVar7 = param_1[7] >> 0x10;
    uVar14 = uVar39 % 0x15b0;
    while (uVar39 != 0) {
      for (iVar36 = 0; iVar36 + 7 < uVar14; iVar36 = iVar36 + 8) {
        iVar18 = *param_5 + uVar27;
        iVar28 = (uint)param_5[1] + iVar18;
        iVar21 = (uint)param_5[2] + iVar28;
        iVar19 = (uint)param_5[3] + iVar21;
        iVar22 = (uint)param_5[4] + iVar19;
        iVar20 = (uint)param_5[5] + iVar22;
        iVar23 = (uint)param_5[6] + iVar20;
        uVar27 = (uint)param_5[7] + iVar23;
        uVar7 = iVar18 + iVar28 + uVar7 + iVar21 + iVar19 + iVar22 + iVar20 + iVar23 + uVar27;
        param_5 = param_5 + 8;
      }
      iVar18 = (int)param_5;
      for (; (uint)((iVar36 - iVar18) + (int)param_5) < uVar14; param_5 = param_5 + 1) {
        uVar27 = uVar27 + *param_5;
        uVar7 = uVar7 + uVar27;
      }
      uVar27 = uVar27 % 0xfff1;
      uVar7 = uVar7 % 0xfff1;
      uVar39 = uVar39 - uVar14;
      uVar14 = 0x15b0;
    }
    uVar27 = uVar7 * 0x10000 + uVar27;
    param_1[7] = uVar27;
    if (((iVar10 == 0) && ((param_7 & 1) != 0)) && (uVar27 != param_1[4])) {
      iVar10 = -2;
    }
  }
  return iVar10;
LAB_0012f2d0:
  pbVar15 = pbVar38;
  if (uVar37 == 0) goto LAB_00130004;
LAB_0012f233:
  if (local_188 <= pbVar15) {
    *param_1 = 9;
LAB_0012f242:
    iVar10 = 2;
    puVar30 = puVar29;
    pbVar38 = pbVar15;
    goto LAB_00130161;
  }
LAB_0012f253:
  if (puVar12 <= puVar29) {
    *param_1 = 0x26;
    iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
    puVar30 = puVar29;
    pbVar38 = pbVar15;
    goto LAB_00130161;
  }
  uVar14 = (long)puVar12 - (long)puVar29;
  if ((ulong)((long)local_188 - (long)pbVar15) < (ulong)((long)puVar12 - (long)puVar29)) {
    uVar14 = (long)local_188 - (long)pbVar15;
  }
  if (uVar37 < uVar14) {
    uVar14 = (ulong)uVar37;
  }
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(pbVar15,puVar29);
  puVar29 = (uint *)((long)puVar29 + uVar14);
  pbVar38 = pbVar15 + uVar14;
  uVar37 = uVar37 - (int)uVar14;
  goto LAB_0012f2d0;
LAB_00130054:
  puVar30 = puVar29;
  if ((uVar27 & 7) <= uVar27) goto code_r0x0013005d;
LAB_00130018:
  if (puVar12 <= puVar30) {
    *param_1 = 0x20;
    iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
    goto LAB_00130161;
  }
  puVar29 = (uint *)((long)puVar30 + 1);
  uVar39 = uVar39 | (ulong)(byte)*puVar30 << ((byte)uVar27 & 0x3f);
  uVar27 = uVar27 + 8;
  goto LAB_00130054;
code_r0x0013005d:
  bVar16 = (byte)uVar27;
  for (uVar27 = uVar27 & 0xfffffff8; (param_2 < puVar29 && (7 < uVar27)); uVar27 = uVar27 - 8) {
    puVar29 = (uint *)((long)puVar29 + -1);
  }
  uVar39 = ~(-1L << ((byte)uVar27 & 0x3f)) & uVar39 >> (bVar16 & 7);
  if ((param_7 & 1) != 0) {
    uVar37 = 0;
    do {
      if (uVar27 == 0) {
LAB_001300f9:
        if (puVar12 <= puVar29) {
          *param_1 = 0x2a;
          iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
          puVar30 = puVar29;
          goto LAB_00130161;
        }
        uVar7 = (uint)(byte)*puVar29;
        puVar29 = (uint *)((long)puVar29 + 1);
      }
      else {
        for (; puVar30 = puVar29, uVar27 < 8; uVar27 = uVar27 + 8) {
LAB_001300a5:
          if (puVar12 <= puVar30) {
            *param_1 = 0x29;
            iVar10 = (-(uint)((param_7 & 2) == 0) & 0xfffffffb) + 1;
            goto LAB_00130161;
          }
          puVar29 = (uint *)((long)puVar30 + 1);
          uVar39 = uVar39 | (ulong)(byte)*puVar30 << ((byte)uVar27 & 0x3f);
        }
        uVar7 = (uint)uVar39 & 0xff;
        uVar27 = uVar27 - 8;
        uVar39 = uVar39 >> 8;
      }
      uVar37 = uVar37 + 1;
      param_1[4] = param_1[4] << 8 | uVar7;
    } while (uVar37 < 4);
  }
LAB_0013014a:
  *param_1 = 0x22;
  iVar10 = 0;
  puVar30 = puVar29;
  goto LAB_00130161;
}

