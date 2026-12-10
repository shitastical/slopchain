/*
 * GoldHEN 2.4b18.14 reconstruction -- ods_dwc_dfnk
 * address:    0x10114b
 * size:       1562 bytes, 466 instructions, 138 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   @@@@AI@@@@LB@@@@@@@@ODS@@@DWC\@`@@@@@@@@@@@@@@dfnk@@jF@@DF@@[D@@
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// ods_dwc_dfnk @ 0010114b
// undefined ods_dwc_dfnk()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

byte ods_dwc_dfnk(byte *param_1,byte *param_2)

{
  char cVar1;
  undefined2 uVar2;
  uint uVar3;
  byte bVar4;
  byte *pbVar5;
  byte bVar6;
  ulong uVar7;
  byte *pbVar8;
  char *pcVar9;
  byte bVar10;
  byte bVar11;
  uint uVar12;
  uint uVar13;
  ushort uVar14;
  byte *pbVar15;
  byte bVar16;
  undefined *puVar17;
  byte bVar18;
  uint uVar19;
  char *pcVar20;
  byte bVar21;
  uint uVar22;
  bool bVar23;
  
  (*_DAT_0019c968)(param_2,0,0x25);
  uVar12 = 0;
  pbVar15 = param_1;
LAB_0010118c:
  pbVar5 = pbVar15;
  bVar4 = *pbVar5;
  uVar7 = (ulong)bVar4;
  pbVar15 = pbVar5 + 1;
  if (bVar4 == 0xf0) {
    param_2[2] = 0xf0;
    uVar12 = uVar12 | 0x20;
  }
  else if (bVar4 < 0xf1) {
    if (bVar4 != 0x26) {
      bVar6 = bVar4 - 0x2e;
      if (0x39 < bVar6) goto LAB_001011ff;
      if ((1L << (bVar6 & 0x3f) & 0xc0000000010101U) == 0) {
        if (bVar6 != 0x39) {
          if (bVar6 == 0x38) {
            param_2[4] = 0x66;
            uVar12 = uVar12 | 8;
            goto LAB_001011fa;
          }
          goto LAB_001011ff;
        }
        param_2[5] = 0x67;
        uVar12 = uVar12 | 0x10;
        goto LAB_001011fa;
      }
    }
    param_2[3] = bVar4;
    uVar12 = uVar12 | 0x40;
  }
  else if (bVar4 == 0xf2) {
    param_2[1] = 0xf2;
    uVar12 = uVar12 | 2;
  }
  else {
    if (bVar4 != 0xf3) goto LAB_001011ff;
    param_2[1] = 0xf3;
    uVar12 = uVar12 | 4;
  }
LAB_001011fa:
  if (pbVar15 == param_1 + 0x10) goto LAB_001011ff;
  goto LAB_0010118c;
LAB_001011ff:
  uVar13 = uVar12;
  if ((char)uVar12 == '\0') {
    uVar13 = 1;
  }
  if ((bVar4 & 0xf0) == 0x40) {
    *(uint *)(param_2 + 0x21) = uVar12 << 0x17 | 0x40000000;
    uVar12 = (int)(uint)bVar4 >> 3;
    bVar6 = (byte)uVar12 & 1;
    param_2[7] = bVar6;
    if ((uVar12 & 1) != 0) {
      bVar6 = (*pbVar15 & 0xf8) == 0xb8;
    }
    param_2[9] = (byte)((int)(uint)bVar4 >> 1) & 1;
    pbVar5 = pbVar5 + 2;
    param_2[8] = (byte)((int)(uint)bVar4 >> 2) & 1;
    param_2[10] = bVar4 & 1;
    uVar7 = (ulong)*pbVar15;
    if ((*pbVar15 & 0xf0) != 0x40) goto LAB_00101283;
LAB_001012dd:
    *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x3000;
    uVar14 = (ushort)(((uint)uVar7 & 0xfd) == 0x24);
    uVar12 = 0;
  }
  else {
    *(uint *)(param_2 + 0x21) = uVar12 << 0x17;
    bVar6 = false;
    pbVar5 = pbVar15;
LAB_00101283:
    bVar4 = (byte)uVar7;
    param_2[0xb] = bVar4;
    if (bVar4 == 0xf) {
      bVar4 = *pbVar5;
      uVar7 = (ulong)bVar4;
      puVar17 = &DAT_0019c36a;
      pbVar5 = pbVar5 + 1;
      param_2[0xc] = bVar4;
    }
    else {
      puVar17 = &DAT_0019c320;
      if ((byte)(bVar4 + 0x60) < 4) {
        bVar6 = bVar6 + 1;
        if ((uVar13 & 0x10) == 0) {
          uVar13 = uVar13 & 0xfffffff7;
        }
        else {
          uVar13 = uVar13 | 8;
        }
      }
    }
    bVar4 = puVar17[(int)((uint)(byte)puVar17[uVar7 >> 2] + ((uint)uVar7 & 3))];
    uVar14 = (ushort)bVar4;
    if (bVar4 == 0xff) goto LAB_001012dd;
    uVar12 = 0;
    if ((char)bVar4 < '\0') {
      uVar14 = *(ushort *)(puVar17 + (bVar4 & 0x7f));
      uVar12 = (uint)(byte)(uVar14 >> 8);
    }
  }
  bVar4 = param_2[0xc];
  uVar22 = (uint)uVar7;
  if ((bVar4 != 0) &&
     ((byte)((byte)uVar13 &
            s_____AI____LB________ODS___DWC____0019c45c
            [(int)((uint)(byte)s_____AI____LB________ODS___DWC____0019c45c[uVar7 >> 2] +
                  (uVar22 & 3))]) != 0)) {
    *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x3000;
  }
  if ((uVar14 & 1) == 0) {
    if ((uVar13 & 0x20) != 0) {
      *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x9000;
    }
  }
  else {
    uVar3 = *(uint *)(param_2 + 0x21);
    *(uint *)(param_2 + 0x21) = uVar3 | 1;
    bVar11 = *pbVar5;
    param_2[0xd] = bVar11;
    bVar16 = bVar11 >> 6;
    param_2[0xe] = bVar16;
    bVar21 = (byte)(bVar11 & 7);
    param_2[0x10] = bVar21;
    uVar19 = (int)(uint)bVar11 >> 3 & 7;
    bVar18 = (byte)uVar19;
    param_2[0xf] = bVar18;
    if (((char)uVar12 != '\0') && ((uVar12 << bVar18 & 0x80) != 0)) {
      *(uint *)(param_2 + 0x21) = uVar3 | 0x3001;
    }
    bVar10 = (byte)uVar7;
    if (bVar4 == 0) {
      if ((byte)(uVar22 + 0x27) < 7) {
        uVar7 = (ulong)(uVar22 + 0x27 & 0xff);
        if (bVar16 == 3) {
          cVar1 = *(char *)(uVar7 * 8 + 0x19c424 + (ulong)uVar19);
          uVar19 = bVar11 & 7;
        }
        else {
          cVar1 = (&DAT_0019c41d)[uVar7];
        }
        if ((char)(cVar1 << (sbyte)uVar19) < '\0') {
          *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x3000;
        }
      }
      if ((uVar13 & 0x20) != 0) {
        if (bVar16 != 3) {
          pcVar20 = &DAT_0019c4e6;
          uVar22 = uVar22 & 0xfffffffe;
          pcVar9 = &DAT_0019c4ce;
LAB_00101566:
          for (; pcVar9 != pcVar20; pcVar9 = pcVar9 + 2) {
            if (*pcVar9 == (char)uVar22) {
              if ((pcVar9[1] << bVar18 & 0x80U) == 0) goto LAB_0010158c;
              break;
            }
          }
        }
LAB_00101585:
        *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x9000;
LAB_0010158c:
        if (bVar4 != 0) goto LAB_00101503;
      }
      if (bVar10 == 0x8c) {
LAB_0010171e:
        if (5 < bVar18) goto LAB_0010161e;
      }
      else {
        if (bVar10 == 0x8e) {
          if (bVar18 == 1) goto LAB_0010161e;
          goto LAB_0010171e;
        }
LAB_001015a7:
        if (bVar16 == 3) {
          pbVar15 = &DAT_0019c531;
          pbVar8 = &DAT_0019c507;
          if (bVar4 == 0) {
            pbVar15 = &DAT_0019c507;
            pbVar8 = &DAT_0019c4f8;
          }
          for (; pbVar8 != pbVar15; pbVar8 = pbVar8 + 3) {
            if (*pbVar8 == bVar10) {
              if (((byte)uVar13 & pbVar8[1]) != 0) {
                bVar23 = (pbVar8[2] << bVar18 & 0x80) == 0;
                goto LAB_00101604;
              }
              break;
            }
          }
        }
        else if (bVar4 != 0) {
          if (bVar10 == 0xd6) {
            uVar12 = uVar13 & 6;
          }
          else {
            if (bVar10 < 0xd7) {
              if (bVar10 != 0x50) {
                bVar23 = bVar10 == 0xc5;
                goto LAB_00101604;
              }
            }
            else if ((bVar10 & 0xdf) != 0xd7) goto LAB_00101625;
            uVar12 = uVar13 & 9;
          }
          if (uVar12 != 0) goto LAB_0010161e;
        }
      }
    }
    else {
      if ((uVar13 & 0x20) != 0) {
        if (bVar16 != 3) {
          pcVar20 = &DAT_0019c4f8;
          pcVar9 = &DAT_0019c4e6;
          goto LAB_00101566;
        }
        goto LAB_00101585;
      }
LAB_00101503:
      if (bVar10 == 0x22) {
LAB_0010151e:
        bVar16 = 3;
        if (bVar18 < 5) {
          bVar23 = bVar18 == 1;
LAB_00101604:
          if (!bVar23) goto LAB_00101625;
        }
      }
      else {
        if (bVar10 < 0x23) {
          if (bVar10 == 0x20) goto LAB_0010151e;
          bVar23 = bVar10 == 0x21;
        }
        else {
          bVar23 = bVar10 == 0x23;
        }
        if (!bVar23) goto LAB_001015a7;
        bVar16 = 3;
        if (1 < (byte)(bVar18 - 4)) goto LAB_00101625;
      }
LAB_0010161e:
      *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x11000;
    }
LAB_00101625:
    bVar4 = pbVar5[1];
    if (((int)(uint)bVar11 >> 3 & 6U) == 0) {
      if (bVar10 == 0xf6) {
        uVar14 = uVar14 | 2;
      }
      else if (bVar10 == 0xf7) {
        uVar14 = uVar14 | 0x10;
      }
    }
    bVar11 = 1;
    if (bVar16 != 1) {
      if (bVar16 == 2) {
        bVar11 = (-((uVar13 & 0x10) == 0) & 2U) + 2;
      }
      else {
        bVar11 = 0;
        if (bVar16 == 0) {
          if ((uVar13 & 0x10) == 0) {
            bVar11 = (bVar21 == 5) << 2;
          }
          else {
            bVar11 = (bVar21 == 6) * '\x02';
          }
        }
      }
    }
    if ((bVar16 == 3) || (bVar21 != 4)) {
      pbVar5 = pbVar5 + 2;
LAB_001016cc:
      if (bVar11 == 2) {
        uVar2 = *(undefined2 *)(pbVar5 + -1);
        *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x80;
        *(undefined2 *)(param_2 + 0x1d) = uVar2;
      }
      else {
        if (bVar11 == 4) goto LAB_001016f8;
        if (bVar11 == 1) {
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
      if (((bVar4 & 7) != 5) || ((bVar16 & 1) != 0)) goto LAB_001016cc;
LAB_001016f8:
      *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x100;
      *(undefined4 *)(param_2 + 0x1d) = *(undefined4 *)(pbVar5 + -1);
      bVar11 = 4;
    }
    pbVar5 = pbVar5 + ((ulong)bVar11 - 1);
  }
  pbVar15 = pbVar5;
  if ((uVar14 & 0x10) == 0) goto LAB_00101489;
  uVar12 = *(uint *)(param_2 + 0x21);
  if ((uVar14 & 0x40) == 0) {
    if (bVar6 == 0) {
      if ((uVar13 & 8) == 0) {
        pbVar15 = pbVar5 + 4;
        *(uint *)(param_2 + 0x21) = uVar12 | 0x10;
        *(undefined4 *)(param_2 + 0x15) = *(undefined4 *)pbVar5;
        goto LAB_00101489;
      }
LAB_0010148f:
      uVar2 = *(undefined2 *)pbVar5;
      pbVar15 = pbVar5 + 2;
      *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 8;
      *(undefined2 *)(param_2 + 0x15) = uVar2;
    }
    else {
      pbVar15 = pbVar5 + 8;
      *(uint *)(param_2 + 0x21) = uVar12 | 0x20;
      *(undefined8 *)(param_2 + 0x15) = *(undefined8 *)pbVar5;
LAB_00101489:
      pbVar5 = pbVar15;
      if ((uVar14 & 4) != 0) goto LAB_0010148f;
    }
    pbVar5 = pbVar15;
    if ((uVar14 & 2) != 0) {
      *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 4;
      pbVar5 = pbVar15 + 1;
      param_2[0x15] = *pbVar15;
    }
    if ((uVar14 & 0x40) == 0) {
      pbVar15 = pbVar5;
      if ((uVar14 & 0x20) != 0) {
        *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x204;
        pbVar15 = pbVar5 + 1;
        param_2[0x15] = *pbVar5;
      }
      goto LAB_001014de;
    }
  }
  else if ((uVar13 & 8) != 0) {
    *(uint *)(param_2 + 0x21) = uVar12 | 0x208;
    *(undefined2 *)(param_2 + 0x15) = *(undefined2 *)pbVar5;
    pbVar15 = pbVar5 + 2;
    goto LAB_001014de;
  }
  *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x210;
  *(undefined4 *)(param_2 + 0x15) = *(undefined4 *)pbVar5;
  pbVar15 = pbVar5 + 4;
LAB_001014de:
  bVar4 = (char)pbVar15 - (char)param_1;
  *param_2 = bVar4;
  if (0xf < bVar4) {
    *(uint *)(param_2 + 0x21) = *(uint *)(param_2 + 0x21) | 0x5000;
    *param_2 = 0xf;
  }
  return *param_2;
}

