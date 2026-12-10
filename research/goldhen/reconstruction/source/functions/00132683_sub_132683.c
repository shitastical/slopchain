/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_132683
 * address:    0x132683
 * size:       2425 bytes, 592 instructions, 118 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_132683 @ 00132683
// undefined sub_132683()


undefined8
sub_132683(ulong *param_1,char *param_2,code *param_3,undefined8 param_4,ulong param_5,
            undefined8 *param_6,long param_7,ushort param_8,uint param_9,undefined4 param_10,
            undefined8 param_11,uint param_12,undefined8 param_13,uint param_14)

{
  bool bVar1;
  short sVar2;
  uint uVar3;
  int iVar4;
  undefined4 uVar5;
  ulong uVar6;
  long lVar7;
  ulong uVar8;
  ulong uVar9;
  long lVar10;
  undefined8 uVar11;
  uint uVar12;
  ulong *puVar13;
  ulong *puVar14;
  ulong uVar15;
  ulong *puVar16;
  undefined1 *puVar17;
  ulong uVar18;
  undefined4 local_f4;
  uint local_e0;
  ushort local_dc;
  undefined2 local_ac;
  undefined2 local_aa;
  ulong local_a8;
  ulong local_a0;
  ulong local_98;
  undefined8 local_90;
  ulong local_88;
  ulong local_80;
  undefined1 local_72 [28];
  undefined1 local_56 [38];
  
  uVar8 = *param_1;
  local_ac = 0;
  local_aa = 0;
  local_a0 = 0;
  local_98 = 0;
  if ((int)param_9 < 0) {
    param_9 = 6;
  }
  uVar12 = param_9 & 0x20000;
  local_dc = (ushort)(uVar12 == 0) * 8;
  if ((param_9 >> 0x10 & 1) == 0) {
    local_dc = local_dc | 0x800;
  }
  uVar9 = param_1[0xd];
  if ((((uVar9 == 0) || (*(int *)((long)param_1 + 0x14) != 2)) || (param_2 == (char *)0x0)) ||
     ((param_8 != 0 && param_7 == 0 || (10 < (param_9 & 0xf))))) {
LAB_0013275b:
    *(undefined4 *)((long)param_1 + 0x1c) = 0x18;
    return 0;
  }
  if ((*(int *)(uVar9 + 100) == 0) && (0xffffffff < param_5)) {
    *(undefined4 *)(uVar9 + 100) = 1;
  }
  if ((param_9 & 0x400) != 0) goto LAB_0013275b;
  if (*param_2 == '/') {
LAB_001327c7:
    *(undefined4 *)((long)param_1 + 0x1c) = 0x19;
    return 0;
  }
  if (*(int *)(uVar9 + 100) == 0) {
    if ((int)param_1[2] == 0xffff) {
      *(undefined4 *)(uVar9 + 100) = 1;
    }
  }
  else if ((int)param_1[2] == -1) {
    *(undefined4 *)((long)param_1 + 0x1c) = 2;
    return 0;
  }
  uVar6 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
  if (0xffff < uVar6) goto LAB_001327c7;
  uVar15 = 0xfffffffe;
  uVar3 = sub_12be06(param_1);
  uVar18 = (ulong)uVar3;
  if (uVar15 < *(long *)(uVar9 + 8) + 0x4a + (ulong)param_8 + uVar6) {
    *(undefined4 *)((long)param_1 + 0x1c) = 0xf;
    return 0;
  }
  if ((*(int *)(uVar9 + 100) == 0) &&
     (0xffffffff <
      (ulong)param_14 + 0x472 + (ulong)param_12 + (ulong)param_8 + *param_1 + *(long *)(uVar9 + 8) +
      uVar6 * 2 + uVar18)) {
    *(undefined4 *)(uVar9 + 100) = 1;
  }
  if (param_6 != (undefined8 *)0x0) {
    sub_12ce37(*param_6,&local_ac,&local_aa);
  }
  uVar3 = 0;
  if (3 < param_5) {
    uVar3 = param_9 & 0xf;
  }
  iVar4 = sub_12be1d(param_1,uVar8,uVar18);
  if (iVar4 == 0) goto LAB_00132b9c;
  uVar18 = uVar18 + uVar8;
  sVar2 = (ushort)(uVar3 != 0 && param_5 != 0) << 3;
  local_a8 = uVar18;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_56,0,0x1e);
  if (*(int *)(uVar9 + 100) == 0) {
    if (0xffffffff < (local_98 | uVar18)) {
      *(undefined4 *)((long)param_1 + 0x1c) = 0x1d;
      return 0;
    }
    iVar4 = sub_12c0a8(local_56,uVar6 & 0xffffffff,(undefined2)param_12,0,0,0,sVar2,local_dc,
                         local_ac,local_aa);
    if (iVar4 == 0) goto LAB_00132c5b;
    lVar7 = (*(code *)param_1[10])(param_1[0xc],uVar18,local_56,0x1e);
    if (lVar7 != 0x1e) goto LAB_00132b9c;
    uVar8 = (*(code *)param_1[10])(param_1[0xc],uVar18 + 0x1e,param_2,uVar6);
    if (uVar8 != uVar6) goto LAB_00132b9c;
    uVar8 = uVar18 + 0x1e + uVar6;
    local_e0 = 0;
    puVar17 = (undefined1 *)0x0;
  }
  else {
    if (param_5 < 0xffffffff) {
      if (0xfffffffe < local_a8) {
        puVar13 = &local_a8;
        if (uVar12 == 0) goto LAB_00132949;
        puVar14 = (ulong *)0x0;
        puVar16 = (ulong *)0x0;
        goto LAB_00132955;
      }
      local_e0 = 0;
      puVar17 = (undefined1 *)0x0;
    }
    else {
      puVar13 = &local_a8;
      if (local_a8 < 0xffffffff) {
        puVar13 = (ulong *)0x0;
      }
      if (uVar12 == 0) {
LAB_00132949:
        puVar14 = (ulong *)0x0;
        puVar16 = (ulong *)0x0;
      }
      else {
        puVar14 = &local_98;
        puVar16 = &local_a0;
      }
LAB_00132955:
      puVar17 = local_72;
      local_e0 = sub_12bdb6(puVar17,puVar16,puVar14,puVar13);
    }
    iVar4 = sub_12c0a8(local_56,uVar6 & 0xffffffff,local_e0 + param_12 & 0xffff,0,0,0,sVar2,
                         local_dc,local_ac,local_aa);
    if (iVar4 == 0) goto LAB_00132c5b;
    lVar7 = (*(code *)param_1[10])(param_1[0xc],uVar18,local_56,0x1e);
    if (lVar7 != 0x1e) goto LAB_00132b9c;
    uVar8 = (*(code *)param_1[10])(param_1[0xc],uVar18 + 0x1e,param_2,uVar6);
    if (uVar8 != uVar6) goto LAB_00132b9c;
    lVar7 = uVar18 + 0x1e + uVar6;
    uVar15 = (ulong)local_e0;
    uVar8 = lVar7 + uVar15;
    uVar9 = (*(code *)param_1[10])(param_1[0xc],lVar7,local_72,uVar15);
    if (uVar15 != uVar9) goto LAB_00132b9c;
  }
  if (param_12 != 0) {
    uVar15 = (ulong)param_12;
    uVar9 = (*(code *)param_1[10])(param_1[0xc],uVar8,param_11,uVar15);
    if (uVar15 != uVar9) goto LAB_00132b9c;
    uVar8 = uVar8 + uVar15;
  }
  local_f4 = 0;
  if (param_5 != 0) {
    lVar7 = (*(code *)param_1[5])(param_1[8],1,0x10000);
    if (lVar7 == 0) {
LAB_00132bf5:
      *(undefined4 *)((long)param_1 + 0x1c) = 0x10;
      return 0;
    }
    if (uVar3 == 0) {
      uVar15 = 0;
      local_f4 = 0;
      while (uVar18 = (*param_3)(param_4,uVar15,lVar7,0x10000), uVar9 = uVar15, uVar18 != 0) {
        if ((0x10000 < uVar18) || (uVar15 = uVar15 + uVar18, param_5 < uVar15)) {
          (*(code *)param_1[6])(param_1[8],lVar7);
          *(undefined4 *)((long)param_1 + 0x1c) = 0x14;
          return 0;
        }
        uVar9 = (*(code *)param_1[10])(param_1[0xc],uVar8,lVar7,uVar18);
        if (uVar9 != uVar18) {
          (*(code *)param_1[6])(param_1[8],lVar7);
          goto LAB_00132b9c;
        }
        uVar8 = uVar8 + uVar9;
        local_f4 = sub_12d66b(local_f4,lVar7,uVar9);
      }
    }
    else {
      lVar10 = (*(code *)param_1[5])(param_1[8],1,0x4df78);
      if (lVar10 == 0) {
        (*(code *)param_1[6])(param_1[8],lVar7);
        goto LAB_00132bf5;
      }
      local_80 = 0;
      local_90 = param_1;
      local_88 = uVar8;
      uVar5 = sub_12e7eb(uVar3,0xfffffff1,0);
      iVar4 = sub_12e478(lVar10,&LAB_0012bd75,&local_90,uVar5);
      if (iVar4 != 0) {
        (*(code *)param_1[6])(param_1[8],lVar10);
        (*(code *)param_1[6])(param_1[8],lVar7);
        goto LAB_00132c5b;
      }
      local_f4 = 0;
      uVar8 = 0;
      do {
        uVar9 = (*param_3)(param_4,uVar8,lVar7,0x10000);
        bVar1 = false;
        if ((0x10000 < uVar9) || (uVar15 = uVar8 + uVar9, param_5 < uVar15)) {
          *(undefined4 *)((long)param_1 + 0x1c) = 0x14;
          uVar15 = uVar8;
          goto LAB_00132d27;
        }
        local_f4 = sub_12d66b(local_f4,lVar7,uVar9);
        if (((code *)param_1[0xb] == (code *)0x0) ||
           (iVar4 = (*(code *)param_1[0xb])(param_1[0xc]), iVar4 == 0)) {
          uVar11 = 0;
        }
        else {
          uVar11 = 3;
        }
        if (uVar9 == 0) {
          uVar11 = 4;
        }
        iVar4 = sub_12e454(lVar10,lVar7,uVar9,uVar11);
        if (iVar4 == 1) {
          bVar1 = true;
          goto LAB_00132d27;
        }
        uVar8 = uVar15;
      } while (iVar4 == 0);
      *(undefined4 *)((long)param_1 + 0x1c) = 0xc;
LAB_00132d27:
      (*(code *)param_1[6])(param_1[8],lVar10);
      if (!bVar1) {
        (*(code *)param_1[6])(param_1[8],lVar7);
        return 0;
      }
      local_98 = local_80;
      uVar8 = local_88;
      uVar9 = local_98;
    }
    local_98 = uVar9;
    local_a0 = uVar15;
    (*(code *)param_1[6])(param_1[8],lVar7);
  }
  if (uVar12 == 0) {
    local_90 = (ulong *)CONCAT44(local_f4,0x8074b50);
    if (puVar17 == (undefined1 *)0x0) {
      if (0xffffffff < local_98) {
        *(undefined4 *)((long)param_1 + 0x1c) = 0x1d;
        return 0;
      }
      lVar7 = 0x10;
      local_88 = CONCAT44((undefined4)local_a0,(int)local_98);
    }
    else {
      local_88 = local_98;
      lVar7 = 0x18;
      local_80 = local_a0;
    }
    lVar10 = (*(code *)param_1[10])(param_1[0xc],uVar8,&local_90,lVar7);
    if (lVar7 != lVar10) {
      return 0;
    }
    uVar8 = uVar8 + lVar7;
    if (puVar17 == (undefined1 *)0x0) goto LAB_00132f60;
  }
  else {
    if (puVar17 != (undefined1 *)0x0) {
      puVar13 = (ulong *)0x0;
      puVar14 = &local_a8;
      if (local_a8 < 0xffffffff) {
        puVar14 = puVar13;
      }
      puVar16 = (ulong *)0x0;
      if (0xfffffffe < param_5) {
        puVar13 = &local_98;
        puVar16 = &local_a0;
      }
      local_e0 = sub_12bdb6(local_72,puVar16,puVar13,puVar14);
    }
    uVar9 = 0xffffffff;
    uVar15 = 0xffffffff;
    if (param_5 < 0xffffffff) {
      uVar9 = local_a0;
      uVar15 = local_98;
    }
    iVar4 = sub_12c0a8(local_56,uVar6 & 0xffffffff,local_e0 + param_12 & 0xffff,uVar9,uVar15,
                         local_f4,sVar2,local_dc,local_ac,local_aa);
    uVar9 = local_a8;
    if (iVar4 == 0) {
LAB_00132c5b:
      *(undefined4 *)((long)param_1 + 0x1c) = 0x1b;
      return 0;
    }
    lVar7 = (*(code *)param_1[10])(param_1[0xc],local_a8,local_56,0x1e);
    if (lVar7 != 0x1e) {
LAB_00132b9c:
      *(undefined4 *)((long)param_1 + 0x1c) = 0x13;
      return 0;
    }
    if (puVar17 == (undefined1 *)0x0) goto LAB_00132f60;
    uVar15 = (*(code *)param_1[10])(param_1[0xc],uVar9 + 0x1e,param_2,uVar6);
    if ((uVar15 != uVar6) ||
       (uVar9 = (*(code *)param_1[10])(param_1[0xc],uVar6 + uVar9 + 0x1e,local_72,(ulong)local_e0),
       local_e0 != uVar9)) goto LAB_00132b9c;
  }
  puVar13 = (ulong *)0x0;
  puVar14 = &local_a8;
  if (local_a8 < 0xffffffff) {
    puVar14 = puVar13;
  }
  puVar16 = (ulong *)0x0;
  if (0xfffffffe < local_a0) {
    puVar13 = &local_98;
    puVar16 = &local_a0;
  }
  local_e0 = sub_12bdb6(local_72,puVar16,puVar13,puVar14);
LAB_00132f60:
  uVar11 = sub_12c172(param_1,param_2,uVar6 & 0xffffffff,puVar17,(undefined2)local_e0,param_7,
                        param_8,local_a0,local_98,local_f4,sVar2,local_dc,local_ac,local_aa,local_a8
                        ,param_10,param_13,param_14);
  if ((int)uVar11 != 0) {
    *(int *)(param_1 + 2) = (int)param_1[2] + 1;
    *param_1 = uVar8;
    return 1;
  }
  return uVar11;
}

