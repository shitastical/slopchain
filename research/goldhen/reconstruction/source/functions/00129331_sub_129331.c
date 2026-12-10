/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_129331
 * address:    0x129331
 * size:       900 bytes, 237 instructions, 63 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_129331 @ 00129331
// undefined sub_129331()


undefined8 * sub_129331(undefined8 param_1,undefined8 *param_2)

{
  byte bVar1;
  char cVar2;
  int iVar3;
  uint uVar4;
  byte *pbVar5;
  undefined8 *puVar6;
  char *pcVar7;
  undefined8 *puVar8;
  long lVar9;
  uint uVar10;
  undefined8 uVar11;
  char *pcVar12;
  undefined8 *puVar13;
  byte *pbVar14;
  bool bVar15;
  
  pbVar5 = (byte *)sub_129229();
  if ((pbVar5 != (byte *)0x0) && ((*pbVar5 & 0xdf) == 0x5b)) {
    puVar6 = (undefined8 *)(*(code *)*param_2)(param_2);
    puVar6[1] = 0;
    *puVar6 = 0;
    puVar6[2] = 0;
    pbVar14 = pbVar5 + 1;
    *(uint *)(puVar6 + 4) = (uint)(*pbVar5 != 0x7b);
    puVar13 = puVar6;
LAB_00129398:
    do {
      while( true ) {
        do {
          pcVar7 = (char *)sub_129229(pbVar14);
          if (pcVar7 == (char *)0x0) {
            return (undefined8 *)0x0;
          }
          pbVar14 = (byte *)(pcVar7 + 1);
        } while (*pcVar7 == ',');
        if (*pcVar7 != (byte)((-(*(int *)(puVar13 + 4) == 0) & 0x20U) + 0x5d)) break;
        *pcVar7 = '\0';
        puVar8 = (undefined8 *)*puVar13;
        if (puVar8 == (undefined8 *)0x0) {
          return puVar6;
        }
        *puVar13 = 0;
        pbVar14 = (byte *)(pcVar7 + 1);
        puVar13 = puVar8;
      }
      puVar8 = (undefined8 *)(*(code *)param_2[1])(param_2);
      if (puVar8 == (undefined8 *)0x0) {
        return (undefined8 *)0x0;
      }
      if (*(int *)(puVar13 + 4) == 1) {
        puVar8[1] = 0;
      }
      else {
        if (*pcVar7 != '\"') {
          return (undefined8 *)0x0;
        }
        puVar8[1] = pcVar7 + 1;
        lVar9 = sub_129112();
        if (lVar9 == 0) {
          return (undefined8 *)0x0;
        }
        pcVar7 = (char *)sub_129229(lVar9);
        if (pcVar7 == (char *)0x0) {
          return (undefined8 *)0x0;
        }
        if (*pcVar7 != ':') {
          return (undefined8 *)0x0;
        }
        pcVar7 = (char *)sub_129229(pcVar7 + 1);
        if (pcVar7 == (char *)0x0) {
          return (undefined8 *)0x0;
        }
      }
      lVar9 = puVar13[2];
      *puVar8 = 0;
      if (lVar9 == 0) {
        puVar13[2] = puVar8;
      }
      else {
        *(undefined8 **)puVar13[3] = puVar8;
      }
      puVar13[3] = puVar8;
      puVar8[2] = pcVar7;
      cVar2 = *pcVar7;
      if (cVar2 == 'n') {
        uVar11 = 6;
        pcVar12 = &DAT_00188e64;
      }
      else if (cVar2 < 'o') {
        if (cVar2 == '[') {
          *(undefined4 *)(puVar8 + 4) = 1;
LAB_001294c1:
          *puVar8 = puVar13;
          pbVar14 = (byte *)(pcVar7 + 1);
          puVar8[2] = 0;
          puVar13 = puVar8;
          goto LAB_00129398;
        }
        uVar11 = 3;
        pcVar12 = s_false_00188e5e;
        if (cVar2 != 'f') {
          if (cVar2 == '\"') {
            puVar8[2] = pcVar7 + 1;
            pbVar14 = (byte *)sub_129112();
            if (pbVar14 == (byte *)0x0) {
              return (undefined8 *)0x0;
            }
            *(undefined4 *)(puVar8 + 4) = 2;
          }
          else {
            if (cVar2 == '-') {
              pcVar7 = pcVar7 + 1;
            }
LAB_0012953b:
            iVar3 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._15_8_)((int)*pcVar7);
            if (iVar3 == 0) {
              return (undefined8 *)0x0;
            }
            if (*pcVar7 == '0') {
              pbVar14 = (byte *)(pcVar7 + 1);
              iVar3 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._15_8_)((int)pcVar7[1]);
              if (iVar3 != 0) {
                return (undefined8 *)0x0;
              }
            }
            else {
              pbVar14 = (byte *)sub_1291e4(pcVar7);
              if (pbVar14 == (byte *)0x0) {
                return (undefined8 *)0x0;
              }
            }
            *(undefined4 *)(puVar8 + 4) = 4;
            if (*pbVar14 == 0x2e) {
              iVar3 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._15_8_)
                                ((int)(char)pbVar14[1]);
              if (iVar3 == 0) {
                return (undefined8 *)0x0;
              }
              pbVar14 = (byte *)sub_1291e4(pbVar14 + 2);
              if (pbVar14 == (byte *)0x0) {
                return (undefined8 *)0x0;
              }
              *(undefined4 *)(puVar8 + 4) = 5;
            }
            if ((*pbVar14 & 0xdf) == 0x45) {
              bVar15 = (pbVar14[1] - 0x2b & 0xfd) == 0;
              iVar3 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._15_8_)
                                ((int)(char)pbVar14[(ulong)bVar15 + 1]);
              if (iVar3 == 0) {
                return (undefined8 *)0x0;
              }
              pbVar14 = (byte *)sub_1291e4(pbVar14 + (ulong)bVar15 + 2);
              if (pbVar14 == (byte *)0x0) {
                return (undefined8 *)0x0;
              }
              *(undefined4 *)(puVar8 + 4) = 5;
            }
            bVar1 = *pbVar14;
            if ((bVar1 != 0x2c) && (cVar2 = sub_12920b((int)(char)bVar1), cVar2 == '\0')) {
              return (undefined8 *)0x0;
            }
            if (*(int *)(puVar8 + 4) == 4) {
              cVar2 = *(char *)puVar8[2];
              uVar10 = (int)pbVar14 - (int)(char *)puVar8[2];
              uVar4 = (cVar2 == '-') + 0x13;
              if (uVar4 < uVar10) {
                return (undefined8 *)0x0;
              }
              if (uVar10 == uVar4) {
                *pbVar14 = 0;
                pcVar7 = s__9223372036854775808_00183a88;
                if (cVar2 != '-') {
                  pcVar7 = s_9223372036854775807_00183a68;
                }
                iVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)(pcVar7);
                if (iVar3 < 0) {
                  return (undefined8 *)0x0;
                }
                *pbVar14 = bVar1;
              }
            }
            cVar2 = sub_1291d2((int)(char)bVar1,&DAT_00188e5b);
            if (cVar2 == '\0') {
              *pbVar14 = 0;
              pbVar14 = pbVar14 + 1;
            }
          }
          goto LAB_00129398;
        }
      }
      else {
        if (cVar2 != 't') {
          if (cVar2 != '{') goto LAB_0012953b;
          *(undefined4 *)(puVar8 + 4) = 0;
          goto LAB_001294c1;
        }
        uVar11 = 3;
        pcVar12 = &DAT_001852c4;
      }
      pbVar14 = (byte *)sub_129254(pcVar7,puVar8,pcVar12,uVar11);
    } while (pbVar14 != (byte *)0x0);
  }
  return (undefined8 *)0x0;
}

