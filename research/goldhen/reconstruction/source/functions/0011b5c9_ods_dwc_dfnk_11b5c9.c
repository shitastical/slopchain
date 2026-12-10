/*
 * GoldHEN 2.4b18.14 reconstruction -- ods_dwc_dfnk_11b5c9
 * address:    0x11b5c9
 * size:       1558 bytes, 461 instructions, 138 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   @@@@AI@@@@LB@@@@@@@@ODS@@@DWC\@`@@@@@@@@@@@@@@dfnk@@jF@@DF@@[D@@
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// ods_dwc_dfnk_11b5c9 @ 0011b5c9
// undefined ods_dwc_dfnk_11b5c9()


byte ods_dwc_dfnk_11b5c9(byte *param_1,byte *param_2)

{
  char cVar1;
  undefined2 uVar2;
  uint uVar3;
  byte bVar4;
  byte *pbVar5;
  byte bVar6;
  uint uVar7;
  long lVar8;
  ulong uVar9;
  byte *pbVar10;
  char *pcVar11;
  char *pcVar12;
  byte bVar13;
  uint uVar14;
  ushort uVar15;
  byte *pbVar16;
  byte bVar17;
  undefined *puVar18;
  byte bVar19;
  uint uVar20;
  char cVar21;
  byte bVar22;
  uint uVar23;
  bool bVar24;
  
  pbVar16 = param_2;
  for (lVar8 = 0x25; lVar8 != 0; lVar8 = lVar8 + -1) {
    *pbVar16 = 0;
    pbVar16 = pbVar16 + 1;
  }
  uVar14 = 0;
  pbVar16 = param_1;
LAB_0011b602:
  pbVar5 = pbVar16;
  bVar4 = *pbVar5;
  uVar9 = (ulong)bVar4;
  pbVar16 = pbVar5 + 1;
  if (bVar4 == 0xf0) {
    param_2[2] = 0xf0;
    uVar14 = uVar14 | 0x20;
  }
  else if (bVar4 < 0xf1) {
    if (bVar4 != 0x26) {
      bVar6 = bVar4 - 0x2e;
      if (0x39 < bVar6) goto LAB_0011b67b;
      if ((1L << (bVar6 & 0x3f) & 0xc0000000010101U) == 0) {
        if (bVar6 != 0x39) {
          if (bVar6 == 0x38) {
            param_2[4] = 0x66;
            uVar14 = uVar14 | 8;
            goto LAB_0011b676;
          }
          goto LAB_0011b67b;
        }
        param_2[5] = 0x67;
        uVar14 = uVar14 | 0x10;
        goto LAB_0011b676;
      }
    }
    param_2[3] = bVar4;
    uVar14 = uVar14 | 0x40;
  }
  else if (bVar4 == 0xf2) {
    param_2[1] = 0xf2;
    uVar14 = uVar14 | 2;
  }
  else {
    if (bVar4 != 0xf3) goto LAB_0011b67b;
    param_2[1] = 0xf3;
    uVar14 = uVar14 | 4;
  }
LAB_0011b676:
  if (pbVar16 == param_1 + 0x10) goto LAB_0011b67b;
  goto LAB_0011b602;
LAB_0011b67b:
  uVar7 = uVar14 << 0x17;
  if ((char)uVar14 == '\0') {
    uVar14 = 1;
  }
  if ((bVar4 & 0xf0) == 0x40) {
    *(uint *)(param_2 + 0x21) = uVar7 | 0x40000000;
    bVar6 = bVar4 >> 3 & 1;
    param_2[7] = bVar6;
    cVar21 = false;
    if (bVar6 != 0) {
      cVar21 = (*pbVar16 & 0xf8) == 0xb8;
    }
    pbVar5 = pbVar5 + 2;
    param_2[8] = bVar4 >> 2 & 1;
    param_2[10] = bVar4 & 1;
    param_2[9] = bVar4 >> 1 & 1;
    uVar9 = (ulong)*pbVar16;
    if ((*pbVar16 & 0xf0) != 0x40) goto LAB_0011b6fb;
LAB_0011b75c:
    *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x3000;
    uVar15 = (ushort)(((uint)uVar9 & 0xfd) == 0x24);
    uVar7 = 0;
  }
  else {
    *(uint *)(param_2 + 0x21) = uVar7;
    cVar21 = false;
    pbVar5 = pbVar16;
LAB_0011b6fb:
    bVar4 = (byte)uVar9;
    param_2[0xb] = bVar4;
    if (bVar4 == 0xf) {
      bVar4 = *pbVar5;
      uVar9 = (ulong)bVar4;
      puVar18 = &DAT_001897b2;
      pbVar5 = pbVar5 + 1;
      param_2[0xc] = bVar4;
    }
    else {
      puVar18 = &DAT_00189768;
      if ((byte)(bVar4 + 0x60) < 4) {
        cVar21 = cVar21 + '\x01';
        if ((uVar14 & 0x10) == 0) {
          uVar14 = uVar14 & 0xfffffff7;
        }
        else {
          uVar14 = uVar14 | 8;
        }
      }
    }
    bVar4 = puVar18[(int)((uint)(byte)puVar18[uVar9 >> 2] + ((uint)uVar9 & 3))];
    uVar15 = (ushort)bVar4;
    if (bVar4 == 0xff) goto LAB_0011b75c;
    uVar7 = 0;
    if ((char)bVar4 < '\0') {
      uVar15 = *(ushort *)(puVar18 + (bVar4 & 0x7f));
      uVar7 = (uint)(byte)(uVar15 >> 8);
    }
  }
  bVar4 = param_2[0xc];
  uVar23 = (uint)uVar9;
  if ((bVar4 != 0) &&
     ((byte)((byte)uVar14 &
            s_____AI____LB________ODS___DWC____001898a4
            [(int)((uint)(byte)s_____AI____LB________ODS___DWC____001898a4[uVar9 >> 2] +
                  (uVar23 & 3))]) != 0)) {
    *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x3000;
  }
  if ((uVar15 & 1) == 0) {
    if ((uVar14 & 0x20) != 0) {
      *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x9000;
    }
  }
  else {
    uVar3 = *(uint *)(param_2 + 0x21);
    *(uint *)(param_2 + 0x21) = uVar3 | 1;
    bVar6 = *pbVar5;
    param_2[0xd] = bVar6;
    bVar17 = bVar6 >> 6;
    uVar20 = bVar6 >> 3 & 7;
    param_2[0xe] = bVar17;
    bVar22 = (byte)(bVar6 & 7);
    param_2[0x10] = bVar22;
    bVar19 = (byte)uVar20;
    param_2[0xf] = bVar19;
    if (((char)uVar7 != '\0') && ((uVar7 << bVar19 & 0x80) != 0)) {
      *(uint *)(param_2 + 0x21) = uVar3 | 0x3001;
    }
    bVar13 = (byte)uVar9;
    if (bVar4 == 0) {
      if ((byte)(uVar23 + 0x27) < 7) {
        uVar9 = (ulong)(uVar23 + 0x27 & 0xff);
        if (bVar17 == 3) {
          cVar1 = *(char *)(uVar9 * 8 + 0x18986c + (ulong)uVar20);
          uVar20 = bVar6 & 7;
        }
        else {
          cVar1 = (&DAT_00189865)[uVar9];
        }
        if ((char)(cVar1 << (sbyte)uVar20) < '\0') {
          *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x3000;
        }
      }
      if ((uVar14 & 0x20) != 0) {
        if (bVar17 != 3) {
          pcVar12 = &DAT_0018992e;
          uVar23 = uVar23 & 0xfffffffe;
          pcVar11 = &DAT_00189916;
LAB_0011b9ab:
          for (; pcVar11 != pcVar12; pcVar11 = pcVar11 + 2) {
            if (*pcVar11 == (char)uVar23) {
              if ((pcVar11[1] << bVar19 & 0x80U) == 0) goto LAB_0011b9ce;
              break;
            }
          }
        }
LAB_0011b9c7:
        *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x9000;
LAB_0011b9ce:
        if (bVar4 != 0) goto LAB_0011b9d3;
      }
      if (bVar13 == 0x8c) {
LAB_0011b984:
        if (5 < bVar19) goto LAB_0011ba6d;
      }
      else {
        if (bVar13 == 0x8e) {
          if (bVar19 == 1) goto LAB_0011ba6d;
          goto LAB_0011b984;
        }
LAB_0011b9f7:
        if (bVar17 == 3) {
          pbVar16 = &DAT_00189979;
          pbVar10 = &DAT_0018994f;
          if (bVar4 == 0) {
            pbVar16 = &DAT_0018994f;
            pbVar10 = &DAT_00189940;
          }
          for (; pbVar10 != pbVar16; pbVar10 = pbVar10 + 3) {
            if (*pbVar10 == bVar13) {
              if (((byte)uVar14 & pbVar10[1]) != 0) {
                bVar24 = (pbVar10[2] << bVar19 & 0x80) == 0;
                goto LAB_0011ba53;
              }
              break;
            }
          }
        }
        else if (bVar4 != 0) {
          if (bVar13 == 0xd6) {
            uVar7 = uVar14 & 6;
          }
          else {
            if (bVar13 < 0xd7) {
              if (bVar13 != 0x50) {
                bVar24 = bVar13 == 0xc5;
                goto LAB_0011ba53;
              }
            }
            else if ((bVar13 & 0xdf) != 0xd7) goto LAB_0011ba74;
            uVar7 = uVar14 & 9;
          }
          if (uVar7 != 0) goto LAB_0011ba6d;
        }
      }
    }
    else {
      if ((uVar14 & 0x20) != 0) {
        if (bVar17 != 3) {
          pcVar12 = &DAT_00189940;
          pcVar11 = &DAT_0018992e;
          goto LAB_0011b9ab;
        }
        goto LAB_0011b9c7;
      }
LAB_0011b9d3:
      if (bVar13 == 0x22) {
LAB_0011bb80:
        bVar17 = 3;
        if (bVar19 < 5) {
          bVar24 = bVar19 == 1;
LAB_0011ba53:
          if (!bVar24) goto LAB_0011ba74;
        }
      }
      else {
        if (bVar13 < 0x23) {
          if (bVar13 == 0x20) goto LAB_0011bb80;
          bVar24 = bVar13 == 0x21;
        }
        else {
          bVar24 = bVar13 == 0x23;
        }
        if (!bVar24) goto LAB_0011b9f7;
        bVar17 = 3;
        if (1 < (byte)(bVar19 - 4)) goto LAB_0011ba74;
      }
LAB_0011ba6d:
      *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x11000;
    }
LAB_0011ba74:
    bVar4 = pbVar5[1];
    if ((bVar6 >> 3 & 6) == 0) {
      if (bVar13 == 0xf6) {
        uVar15 = uVar15 | 2;
      }
      else if (bVar13 == 0xf7) {
        uVar15 = uVar15 | 0x10;
      }
    }
    bVar6 = 1;
    if (bVar17 != 1) {
      if (bVar17 == 2) {
        bVar6 = (-((uVar14 & 0x10) == 0) & 2U) + 2;
      }
      else {
        bVar6 = 0;
        if (bVar17 == 0) {
          if ((uVar14 & 0x10) == 0) {
            bVar6 = (bVar22 == 5) << 2;
          }
          else {
            bVar6 = (bVar22 == 6) * '\x02';
          }
        }
      }
    }
    if ((bVar17 == 3) || (bVar22 != 4)) {
      pbVar5 = pbVar5 + 2;
LAB_0011bb22:
      if (bVar6 == 2) {
        uVar2 = *(undefined2 *)(pbVar5 + -1);
        *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x80;
        *(undefined2 *)(param_2 + 0x1d) = uVar2;
      }
      else {
        if (bVar6 == 4) goto LAB_0011bb50;
        if (bVar6 == 1) {
          *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x40;
          param_2[0x1d] = pbVar5[-1];
        }
      }
    }
    else {
      param_2[0x11] = bVar4;
      *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 2;
      pbVar5 = pbVar5 + 3;
      param_2[0x12] = bVar4 >> 6;
      param_2[0x13] = bVar4 >> 3 & 7;
      param_2[0x14] = bVar4 & 7;
      if (((bVar4 & 7) != 5) || ((bVar17 & 1) != 0)) goto LAB_0011bb22;
LAB_0011bb50:
      *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x100;
      *(undefined4 *)(param_2 + 0x1d) = *(undefined4 *)(pbVar5 + -1);
      bVar6 = 4;
    }
    pbVar5 = pbVar5 + ((ulong)bVar6 - 1);
  }
  pbVar16 = pbVar5;
  if ((uVar15 & 0x10) == 0) goto LAB_0011b8f7;
  uVar7 = *(uint *)(param_2 + 0x21);
  if ((uVar15 & 0x40) == 0) {
    if (cVar21 == '\0') {
      if ((uVar14 & 8) == 0) {
        pbVar16 = pbVar5 + 4;
        *(uint *)(param_2 + 0x21) = uVar7 | 0x10;
        *(undefined4 *)(param_2 + 0x15) = *(undefined4 *)pbVar5;
        goto LAB_0011b8f7;
      }
LAB_0011b8fd:
      uVar2 = *(undefined2 *)pbVar5;
      pbVar16 = pbVar5 + 2;
      *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 8;
      *(undefined2 *)(param_2 + 0x15) = uVar2;
    }
    else {
      pbVar16 = pbVar5 + 8;
      *(uint *)(param_2 + 0x21) = uVar7 | 0x20;
      *(undefined8 *)(param_2 + 0x15) = *(undefined8 *)pbVar5;
LAB_0011b8f7:
      pbVar5 = pbVar16;
      if ((uVar15 & 4) != 0) goto LAB_0011b8fd;
    }
    pbVar5 = pbVar16;
    if ((uVar15 & 2) != 0) {
      *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 4;
      pbVar5 = pbVar16 + 1;
      param_2[0x15] = *pbVar16;
    }
    if ((uVar15 & 0x40) == 0) {
      pbVar16 = pbVar5;
      if ((uVar15 & 0x20) != 0) {
        *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x204;
        pbVar16 = pbVar5 + 1;
        param_2[0x15] = *pbVar5;
      }
      goto LAB_0011b94d;
    }
  }
  else if ((uVar14 & 8) != 0) {
    *(uint *)(param_2 + 0x21) = uVar7 | 0x208;
    *(undefined2 *)(param_2 + 0x15) = *(undefined2 *)pbVar5;
    pbVar16 = pbVar5 + 2;
    goto LAB_0011b94d;
  }
  *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x210;
  *(undefined4 *)(param_2 + 0x15) = *(undefined4 *)pbVar5;
  pbVar16 = pbVar5 + 4;
LAB_0011b94d:
  bVar4 = (char)pbVar16 - (char)param_1;
  *param_2 = bVar4;
  if (0xf < bVar4) {
    *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x5000;
    *param_2 = 0xf;
  }
  return *param_2;
}

