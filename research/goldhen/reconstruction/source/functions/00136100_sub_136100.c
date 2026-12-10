/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_136100
 * address:    0x136100
 * size:       1467 bytes, 390 instructions, 108 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_136100 @ 00136100
// undefined sub_136100()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
sub_136100(long param_1,undefined8 param_2,code *param_3,undefined8 param_4,long *param_5)

{
  char *pcVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  ulong uVar5;
  undefined8 uVar6;
  ulong uVar7;
  long lVar8;
  undefined8 uVar9;
  ulong uVar10;
  long lVar11;
  int *piVar12;
  long lVar13;
  char *pcVar14;
  char *pcVar15;
  char *pcVar16;
  int local_acc;
  uint local_aa8;
  char acStack_a94 [514];
  undefined1 local_892 [513];
  char local_691 [513];
  undefined1 local_490 [17];
  byte local_47f;
  ulong local_468;
  ushort local_45a;
  char local_440 [1040];
  
  pcVar1 = acStack_a94 + 1;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(pcVar1,0,0x201);
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_892,0,0x201);
  uVar5 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
  if (uVar5 + 1 < 0x201) {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_490,0,0x458);
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._6_8_)(pcVar1,param_2,0x200);
    if ((acStack_a94[uVar5] != '\\') && (acStack_a94[uVar5] != '/')) {
      acStack_a94[uVar5 + 1] = '/';
      uVar5 = uVar5 + 1;
    }
    uVar7 = 0x200;
    if (0x200 - uVar5 < 0x201) {
      uVar7 = 0x200 - uVar5;
    }
    if (param_1 != 0) {
      iVar3 = *(int *)(param_1 + 0x10);
      for (local_acc = 0; local_acc != iVar3; local_acc = local_acc + 1) {
        iVar4 = sub_134588(param_1,local_acc,local_490);
        if (iVar4 == 0) {
          return 0xfffffffd;
        }
        pcVar16 = local_440;
        lVar8 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(pcVar16);
        uVar6 = s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_;
        pcVar15 = pcVar16;
        if (lVar8 == 0) goto LAB_00136169;
        do {
          do {
            pcVar14 = pcVar15;
            pcVar15 = pcVar14 + 1;
          } while (*pcVar14 == '/');
        } while (*pcVar14 == '\\');
        lVar8 = 0;
        lVar11 = 0;
        while( true ) {
          cVar2 = *pcVar14;
          pcVar14 = pcVar14 + 1;
          if (cVar2 == '\0') break;
          if ((cVar2 == '/') || (cVar2 == '\\')) {
            if (lVar11 != 0) {
              lVar13 = 0;
              do {
                if (local_440[lVar13 + lVar8] != '.') {
                  local_440[lVar11 + lVar8] = cVar2;
                  lVar8 = lVar11 + lVar8 + 1;
                  break;
                }
                lVar13 = lVar13 + 1;
              } while (lVar11 != lVar13);
              lVar11 = 0;
            }
          }
          else {
            local_440[lVar8 + lVar11] = cVar2;
            lVar11 = lVar11 + 1;
          }
        }
        for (lVar13 = 0; lVar11 != lVar13; lVar13 = lVar13 + 1) {
          if ((pcVar16 + lVar8)[lVar13] != '.') {
            local_440[lVar8 + lVar11] = '\0';
            goto LAB_001362e2;
          }
        }
        pcVar16[lVar8] = '\0';
LAB_001362e2:
        if (param_5[2] == 0) {
LAB_00136312:
          if (*param_5 != 0) {
            lVar8 = 0;
            do {
              if ((int)param_5[1] <= (int)lVar8) goto LAB_00136309;
              lVar11 = lVar8 * 8;
              lVar8 = lVar8 + 1;
              iVar4 = sub_12807e(pcVar16,*(undefined8 *)(*param_5 + lVar11));
            } while (iVar4 == 0);
          }
          if (((((char)param_5[3] != '\0') &&
               (iVar4 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                                  (pcVar16,s__user_data_GoldHEN_00184d53 + 0xb,7), iVar4 == 0)) &&
              (lVar8 = (*ram0x0018a610)(pcVar16,0x2f), lVar8 != 0)) &&
             (uVar10 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(lVar8),
             1 < uVar10)) {
            pcVar16 = (char *)(lVar8 + 1);
          }
          if (0 < (int)param_5[6]) {
            iVar4 = 0;
            do {
              lVar8 = (*ram0x0018a610)(pcVar16,0x2f);
              if ((lVar8 == 0) ||
                 (uVar10 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(lVar8),
                 uVar10 < 2)) break;
              iVar4 = iVar4 + 1;
              pcVar16 = (char *)(lVar8 + 1);
            } while (iVar4 < (int)param_5[6]);
          }
          if (*pcVar16 != '\0') {
            if (param_5[4] == 0) {
LAB_001364a0:
              lVar8 = 0;
              (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._6_8_)
                        (pcVar1 + uVar5,pcVar16,uVar7);
              (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_691,0,0x201);
              pcVar16 = pcVar1;
              while( true ) {
                cVar2 = *pcVar16;
                if (((int)lVar8 == 0x200) || (cVar2 == '\0')) break;
                if ((cVar2 == '/' || cVar2 == '\\') && ((int)lVar8 != 0)) {
                  if (cVar2 == '\\') {
                    *pcVar16 = '/';
                  }
                  iVar4 = (*ram0x0018a8d8)(local_691,0x1ed);
                  if ((iVar4 == -1) &&
                     (piVar12 = (int *)(*(code *)s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._59_8_)
                                                 (), *piVar12 != 0x11)) {
                    return 0xffffffe9;
                  }
                }
                cVar2 = *pcVar16;
                pcVar16 = pcVar16 + 1;
                local_691[lVar8] = cVar2;
                lVar8 = lVar8 + 1;
              }
              if ((*(char *)((long)param_5 + 0x19) != '\0') && (acStack_a94[1] != '\0')) {
                sub_12c031(acStack_a94 + 1);
              }
              iVar4 = sub_130f27(param_1,local_acc);
              if (iVar4 == 0) {
                if (((local_47f & 0xef) == 3) && ((local_45a & 0x2000) != 0)) {
                  if (0x200 < local_468) {
                    return 0xffffffee;
                  }
                  iVar4 = sub_134971();
                  if (iVar4 == 0) {
                    return 0xffffffee;
                  }
                  local_892[local_468] = 0;
                  iVar4 = (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._22_8_)
                                    (local_892,acStack_a94 + 1,0,3);
                  if (iVar4 != 0) {
                    return 0xffffffe8;
                  }
                  if ((*(char *)((long)param_5 + 0x19) != '\0') && (acStack_a94[1] != '\0')) {
                    sub_12c031(acStack_a94 + 1);
                  }
                }
                else {
                  pcVar16 = acStack_a94 + 1;
                  iVar4 = sub_1358e2(param_1,local_acc,pcVar16,0);
                  if (iVar4 == 0) {
                    return 0xffffffed;
                  }
                  if ((((*(char *)((long)param_5 + 0x19) == '\0') ||
                       ((acStack_a94[1] != '\0' &&
                        (sub_12c031(pcVar16), *(char *)((long)param_5 + 0x19) == '\0')))) &&
                      (local_45a - 1 < 0xffff)) && (iVar4 = sub_11c06d(pcVar16), iVar4 < 0)) {
                    return 0xffffffec;
                  }
                }
              }
              if ((param_3 != (code *)0x0) &&
                 (iVar4 = (*param_3)(acStack_a94 + 1,param_4), iVar4 < 0)) break;
            }
            else if (*(char *)((long)param_5 + 0x2c) == '\0') {
              for (uVar10 = 0; (uint)uVar10 < *(uint *)(param_5 + 5);
                  uVar10 = (ulong)((uint)uVar10 + 1)) {
                lVar8 = sub_127e37(pcVar16,*(undefined8 *)(param_5[4] + uVar10 * 8));
                if (lVar8 != 0) goto LAB_001364a0;
              }
            }
            else {
              lVar8 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._16_8_)(pcVar16,0x2f);
              pcVar15 = pcVar16;
              if (lVar8 != 0) {
                pcVar15 = (char *)(lVar8 + 1);
              }
              lVar8 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._16_8_)(pcVar15,0x2e);
              if (lVar8 == 0) {
                lVar8 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(pcVar15);
              }
              else {
                lVar8 = lVar8 - (long)pcVar15;
              }
              for (local_aa8 = 0; local_aa8 < *(uint *)(param_5 + 5); local_aa8 = local_aa8 + 1) {
                if (((*(long *)(param_5[4] + (ulong)local_aa8 * 8) != 0) &&
                    (lVar11 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(),
                    lVar11 == lVar8)) &&
                   (iVar4 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                                      (pcVar15,*(undefined8 *)(param_5[4] + (ulong)local_aa8 * 8),
                                       lVar8), iVar4 == 0)) goto LAB_001364a0;
              }
            }
          }
        }
        else {
          uVar9 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)();
          iVar4 = (*(code *)uVar6)(pcVar16,param_5[2],uVar9);
          if (iVar4 == 0) goto LAB_00136312;
        }
LAB_00136309:
      }
    }
    uVar6 = 0;
  }
  else {
LAB_00136169:
    uVar6 = 0xfffffffe;
  }
  return uVar6;
}

