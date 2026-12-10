/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_133159
 * address:    0x133159
 * size:       2879 bytes, 685 instructions, 128 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_133159 @ 00133159
// undefined sub_133159()


undefined4 sub_133159(ulong *param_1,long param_2,uint param_3)

{
  ulong uVar1;
  ushort uVar2;
  ushort uVar3;
  ushort uVar4;
  long *plVar5;
  long *plVar6;
  undefined8 uVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  undefined4 uVar11;
  uint uVar12;
  long lVar14;
  ulong uVar15;
  int *piVar16;
  int *piVar17;
  ulong uVar18;
  long lVar19;
  uint uVar20;
  ulong uVar21;
  short *psVar22;
  bool bVar23;
  ulong local_5a0;
  ulong local_598;
  uint local_590;
  uint local_544;
  long local_540;
  ulong local_538;
  ulong local_530;
  uint local_528;
  int local_520;
  byte local_51a;
  int local_50e;
  int local_50a;
  ushort local_506;
  ushort local_504;
  undefined1 local_4fe [20];
  undefined8 local_4ea;
  undefined2 local_4e0;
  undefined4 local_4d4;
  undefined4 local_4d0;
  undefined4 uStack_4cc;
  uint local_4c8;
  undefined4 uStack_4c4;
  undefined4 local_4c0;
  undefined4 uStack_4bc;
  undefined4 local_4b8;
  long local_470;
  undefined8 local_468;
  long local_458;
  ulong uVar13;
  
  if (param_1 == (ulong *)0x0) {
    return 0;
  }
  plVar5 = (long *)param_1[0xd];
  if (((((plVar5 == (long *)0x0) || (*(int *)((long)param_1 + 0x14) != 2)) ||
       (*(long *)(param_2 + 0x48) == 0)) ||
      ((plVar6 = *(long **)(param_2 + 0x68), *(int *)((long)plVar6 + 100) != 0 &&
       (*(int *)((long)plVar5 + 100) == 0)))) ||
     ((*(uint *)(param_2 + 0x10) <= param_3 ||
      (piVar17 = (int *)((ulong)*(uint *)(plVar6[4] + (ulong)param_3 * 4) + *plVar6),
      piVar17 == (int *)0x0)))) {
    *(undefined4 *)((long)param_1 + 0x1c) = 0x18;
    return 0;
  }
  if (*piVar17 != 0x2014b50) {
LAB_001331d4:
    *(undefined4 *)((long)param_1 + 0x1c) = 9;
    return 0;
  }
  uVar2 = *(ushort *)(piVar17 + 7);
  uVar3 = *(ushort *)(piVar17 + 8);
  uVar4 = *(ushort *)((long)piVar17 + 0x1e);
  local_590 = (uint)uVar4;
  uVar8 = (uint)uVar2 + (uint)uVar3 + local_590;
  uVar13 = (ulong)uVar8;
  if (0xfffffffe < uVar13 + 0x4e + plVar5[1]) goto LAB_00133c0f;
  uVar9 = sub_12be06(param_1);
  if (*(int *)((long)plVar5 + 100) == 0) {
    bVar23 = (int)param_1[2] == 0xffff;
  }
  else {
    bVar23 = (int)param_1[2] == -1;
  }
  if (bVar23) {
    *(undefined4 *)((long)param_1 + 0x1c) = 2;
    return 0;
  }
  iVar10 = sub_130f78(param_2);
  lVar19 = local_458;
  if (iVar10 == 0) {
    return 0;
  }
  uVar21 = *param_1;
  lVar14 = (**(code **)(param_2 + 0x48))(*(undefined8 *)(param_2 + 0x60),local_458,&local_520,0x1e);
  if (lVar14 != 0x1e) {
LAB_001335ed:
    *(undefined4 *)((long)param_1 + 0x1c) = 0x14;
    return 0;
  }
  if (local_520 != 0x4034b50) goto LAB_001331d4;
  uVar20 = (uint)local_504;
  local_5a0 = (ulong)((uint)local_506 + (uint)local_504) + local_470;
  if (local_504 == 0) {
    bVar23 = false;
  }
  else if ((local_50e == -1) || (bVar23 = false, local_50a == -1)) {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_4d0,0,0x20);
    local_4b8 = 1;
    uVar18 = (ulong)(uint)local_504;
    if ((CONCAT44(uStack_4bc,local_4c0) < uVar18) &&
       (iVar10 = sub_12b8c7(param_1,&local_4d0,uVar18,0), iVar10 == 0)) {
      uVar11 = 0x10;
LAB_0013345f:
      *(undefined4 *)((long)param_1 + 0x1c) = uVar11;
      return 0;
    }
    uStack_4c4 = 0;
    local_4c8 = (uint)local_504;
    uVar15 = (**(code **)(param_2 + 0x48))
                       (*(undefined8 *)(param_2 + 0x60),local_458 + 0x1e + (ulong)local_506,
                        CONCAT44(uStack_4cc,local_4d0),uVar18);
    psVar22 = (short *)CONCAT44(uStack_4cc,local_4d0);
    if (uVar18 != uVar15) {
      (*(code *)param_1[6])(param_1[8]);
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_4d0,0,0x20);
      uVar11 = 0x14;
      goto LAB_0013345f;
    }
    do {
      if (uVar20 < 4) {
LAB_00133409:
        (*(code *)param_1[6])(param_1[8]);
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_4d0,0,0x20);
        uVar11 = 9;
        goto LAB_0013345f;
      }
      uVar12 = (ushort)psVar22[1] + 4;
      if (uVar20 < uVar12) goto LAB_00133409;
      if (*psVar22 == 1) {
        if ((ushort)psVar22[1] < 0x10) goto LAB_00133409;
        bVar23 = true;
        goto LAB_00133440;
      }
      psVar22 = (short *)((long)psVar22 + (ulong)uVar12);
      uVar20 = uVar20 - uVar12;
    } while (uVar20 != 0);
    bVar23 = false;
LAB_00133440:
    (*(code *)param_1[6])(param_1[8]);
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_4d0,0,0x20);
  }
  if ((*(int *)((long)plVar5 + 100) == 0) &&
     (0xfffffffe < local_5a0 + 0xb2 + uVar21 + plVar5[1] + uVar13 + (ulong)uVar9)) {
LAB_0013349c:
    *(undefined4 *)((long)param_1 + 0x1c) = 0x1d;
    return 0;
  }
  iVar10 = sub_12be1d(param_1,uVar21,uVar9);
  if (iVar10 == 0) {
    return 0;
  }
  uVar21 = uVar9 + uVar21;
  lVar14 = (*(code *)param_1[10])(param_1[0xc],uVar21,&local_520,0x1e);
  if (lVar14 != 0x1e) {
LAB_001336be:
    *(undefined4 *)((long)param_1 + 0x1c) = 0x13;
    return 0;
  }
  uVar18 = 0x10000;
  if (local_5a0 < 0x10001) {
    uVar18 = local_5a0;
  }
  if (uVar18 < 0x20) {
    uVar18 = 0x20;
  }
  piVar16 = (int *)(*(code *)param_1[5])(param_1[8],1,uVar18);
  if (piVar16 == (int *)0x0) goto LAB_00133a51;
  local_598 = uVar21 + 0x1e;
  lVar19 = lVar19 + 0x1e;
  for (; local_5a0 != 0; local_5a0 = local_5a0 - uVar18) {
    uVar18 = 0x10000;
    if (local_5a0 < 0x10001) {
      uVar18 = local_5a0;
    }
    local_544 = (uint)uVar18;
    uVar18 = (**(code **)(param_2 + 0x48))(*(undefined8 *)(param_2 + 0x60),lVar19,piVar16);
    if (uVar18 != local_544) goto LAB_001335e2;
    lVar19 = lVar19 + uVar18;
    uVar18 = (*(code *)param_1[10])(param_1[0xc],local_598,piVar16);
    if (uVar18 != local_544) goto LAB_001336b3;
    local_598 = local_598 + uVar18;
  }
  if ((local_51a & 8) != 0) {
    if (bVar23 || *(int *)(*(long *)(param_2 + 0x68) + 100) != 0) {
      lVar19 = (**(code **)(param_2 + 0x48))(*(undefined8 *)(param_2 + 0x60),lVar19,piVar16,0x18);
      if (lVar19 != 0x18) {
LAB_001335e2:
        (*(code *)param_1[6])(param_1[8],piVar16);
        goto LAB_001335ed;
      }
      local_544 = (uint)(*piVar16 == 0x8074b50) * 4 + 0x14;
    }
    else {
      lVar19 = (**(code **)(param_2 + 0x48))(*(undefined8 *)(param_2 + 0x60),lVar19,piVar16,0x10);
      if (lVar19 != 0x10) {
        (*(code *)param_1[6])(param_1[8],piVar16);
        *(undefined4 *)((long)param_1 + 0x1c) = 0x14;
        return 0;
      }
      if (*(int *)(param_1[0xd] + 100) == 0) {
        local_544 = (uint)(*piVar16 == 0x8074b50) * 4 + 0xc;
      }
      else {
        local_544 = 0x18;
        uVar7 = *(undefined8 *)(piVar16 + (*piVar16 == 0x8074b50));
        iVar10 = (piVar16 + (*piVar16 == 0x8074b50))[2];
        *piVar16 = 0x8074b50;
        piVar16[3] = 0;
        piVar16[5] = 0;
        *(undefined8 *)(piVar16 + 1) = uVar7;
        piVar16[4] = iVar10;
      }
    }
    uVar18 = (*(code *)param_1[10])(param_1[0xc],local_598,piVar16);
    if (uVar18 != local_544) {
LAB_001336b3:
      (*(code *)param_1[6])(param_1[8],piVar16);
      goto LAB_001336be;
    }
    local_598 = local_598 + uVar18;
  }
  (*(code *)param_1[6])(param_1[8],piVar16);
  uVar18 = plVar5[1];
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(local_4fe,piVar17,0x2e);
  uVar11 = (undefined4)uVar21;
  if (*(int *)((long)plVar5 + 100) == 0) {
    if ((0xffffffff < local_598) || (0xfffffffe < uVar21)) goto LAB_0013349c;
    lVar19 = plVar5[1];
    uVar21 = lVar19 + 0x2e;
    local_4d4 = uVar11;
    if (((ulong)plVar5[2] < uVar21) && (iVar10 = sub_12b8c7(param_1,plVar5,uVar21,1), iVar10 == 0)
       ) goto LAB_00133a51;
    plVar5[1] = uVar21;
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
              ((ulong)*(uint *)(plVar5 + 3) * lVar19 + *plVar5,local_4fe,
               (ulong)*(uint *)(plVar5 + 3) * 0x2e);
    lVar19 = plVar5[1];
    uVar21 = uVar13 + lVar19;
    if ((uVar21 <= (ulong)plVar5[2]) ||
       (iVar10 = sub_12b8c7(param_1,plVar5,uVar21,1), iVar10 != 0)) {
      plVar5[1] = uVar21;
      if (uVar8 != 0) {
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                  (lVar19 * (ulong)*(uint *)(plVar5 + 3) + *plVar5,(long)piVar17 + 0x2e,
                   uVar13 * *(uint *)(plVar5 + 3));
      }
LAB_00133be4:
      if (0xfffffffe < (ulong)plVar5[1]) {
        if ((uVar18 <= (ulong)plVar5[2]) ||
           (iVar10 = sub_12b8c7(param_1,plVar5,uVar18,0), iVar10 != 0)) {
          plVar5[1] = uVar18;
        }
LAB_00133c0f:
        *(undefined4 *)((long)param_1 + 0x1c) = 0xf;
        return 0;
      }
      lVar19 = plVar5[5];
      local_544 = (uint)uVar18;
      uVar13 = lVar19 + 1;
      if ((uVar13 <= (ulong)plVar5[6]) ||
         (iVar10 = sub_12b8c7(param_1,plVar5 + 4,uVar13,1), iVar10 != 0)) {
        plVar5[5] = uVar13;
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                  (lVar19 * (ulong)*(uint *)(plVar5 + 7) + plVar5[4],&local_544);
        *(int *)(param_1 + 2) = (int)param_1[2] + 1;
        *param_1 = local_598;
        return 1;
      }
    }
  }
  else {
    uVar13 = (ulong)uVar2;
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_540,0,0x20);
    local_528 = 1;
    local_4ea = 0xffffffffffffffff;
    local_4d4 = 0xffffffff;
    if ((local_530 < local_590 + 0x40) &&
       (iVar10 = sub_12b8c7(param_1,&local_540,(ulong)(local_590 + 0x40),0), iVar10 == 0)) {
LAB_00133809:
      *(undefined4 *)((long)param_1 + 0x1c) = 0x10;
LAB_001338be:
      (*(code *)param_1[6])(param_1[8],local_540);
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_540,0,0x20);
      return 0;
    }
    local_538 = 0;
    local_4b8 = (undefined4)(uVar21 >> 0x20);
    local_4d0 = 0x180001;
    uStack_4cc = (undefined4)local_468;
    local_4c8 = (uint)((ulong)local_468 >> 0x20);
    uStack_4c4 = (undefined4)local_470;
    local_4c0 = (undefined4)((ulong)local_470 >> 0x20);
    uStack_4bc = uVar11;
    if ((local_530 < 0x1c) && (iVar10 = sub_12b8c7(param_1,&local_540,0x1c,1), iVar10 == 0))
    goto LAB_00133809;
    local_538 = 0x1c;
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
              (local_540,&local_4d0,(ulong)local_528 * 0x1c);
    if (local_590 != 0) {
      psVar22 = (short *)((long)piVar17 + uVar13 + 0x2e);
      do {
        uVar21 = local_538;
        if (local_590 < 4) {
LAB_0013384d:
          *(undefined4 *)((long)param_1 + 0x1c) = 9;
          goto LAB_001338be;
        }
        uVar8 = (ushort)psVar22[1] + 4;
        if (local_590 < uVar8) goto LAB_0013384d;
        uVar15 = (ulong)uVar8;
        if (*psVar22 != 1) {
          uVar1 = uVar15 + local_538;
          if ((local_530 < uVar1) &&
             (iVar10 = sub_12b8c7(param_1,&local_540,uVar1,1), iVar10 == 0)) goto LAB_00133809;
          local_538 = uVar1;
          (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                    (local_528 * uVar21 + local_540,psVar22,uVar15 * local_528);
        }
        psVar22 = (short *)((long)psVar22 + uVar15);
        local_590 = local_590 - uVar8;
      } while (local_590 != 0);
    }
    local_4e0 = (undefined2)local_538;
    lVar19 = plVar5[1];
    uVar21 = lVar19 + 0x2e;
    if (((ulong)plVar5[2] < uVar21) && (iVar10 = sub_12b8c7(param_1,plVar5,uVar21,1), iVar10 == 0)
       ) {
      (*(code *)param_1[6])(param_1[8],local_540);
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_540,0,0x20);
      goto LAB_00133a51;
    }
    plVar5[1] = uVar21;
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
              ((ulong)*(uint *)(plVar5 + 3) * lVar19 + *plVar5,local_4fe,
               (ulong)*(uint *)(plVar5 + 3) * 0x2e);
    lVar19 = plVar5[1];
    uVar21 = uVar13 + lVar19;
    if ((uVar21 <= (ulong)plVar5[2]) ||
       (iVar10 = sub_12b8c7(param_1,plVar5,uVar21,1), iVar10 != 0)) {
      plVar5[1] = uVar21;
      if (uVar2 != 0) {
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                  (lVar19 * (ulong)*(uint *)(plVar5 + 3) + *plVar5,(long)piVar17 + 0x2e,
                   uVar13 * *(uint *)(plVar5 + 3));
      }
      uVar15 = local_538;
      lVar14 = local_540;
      lVar19 = plVar5[1];
      uVar21 = local_538 + lVar19;
      if ((uVar21 <= (ulong)plVar5[2]) ||
         (iVar10 = sub_12b8c7(param_1,plVar5,uVar21,1), iVar10 != 0)) {
        plVar5[1] = uVar21;
        if (uVar15 != 0) {
          (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                    (lVar19 * (ulong)*(uint *)(plVar5 + 3) + *plVar5,lVar14,
                     uVar15 * *(uint *)(plVar5 + 3));
        }
        lVar19 = plVar5[1];
        uVar21 = (ulong)uVar3 + lVar19;
        if ((uVar21 <= (ulong)plVar5[2]) ||
           (iVar10 = sub_12b8c7(param_1,plVar5,uVar21,1), iVar10 != 0)) {
          plVar5[1] = uVar21;
          if (uVar3 != 0) {
            (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                      (lVar19 * (ulong)*(uint *)(plVar5 + 3) + *plVar5,
                       uVar13 + 0x2e + (ulong)uVar4 + (long)piVar17,
                       (ulong)uVar3 * (ulong)*(uint *)(plVar5 + 3));
          }
          (*(code *)param_1[6])(param_1[8],local_540);
          (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_540,0,0x20);
          goto LAB_00133be4;
        }
      }
    }
    (*(code *)param_1[6])(param_1[8],local_540);
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_540,0,0x20);
  }
  if ((uVar18 <= (ulong)plVar5[2]) || (iVar10 = sub_12b8c7(param_1,plVar5,uVar18,0), iVar10 != 0))
  {
    plVar5[1] = uVar18;
  }
LAB_00133a51:
  *(undefined4 *)((long)param_1 + 0x1c) = 0x10;
  return 0;
}

