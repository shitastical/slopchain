/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_131de4
 * address:    0x131de4
 * size:       2134 bytes, 525 instructions, 106 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_131de4 @ 00131de4
// undefined sub_131de4()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4
sub_131de4(ulong *param_1,char *param_2,long param_3,ulong param_4,long param_5,ushort param_6,
            uint param_7,ulong param_8,undefined4 param_9,undefined8 *param_10,undefined8 param_11,
            uint param_12,undefined8 param_13,uint param_14)

{
  undefined2 uVar1;
  int iVar2;
  undefined4 uVar3;
  ulong uVar4;
  long lVar5;
  ulong uVar6;
  long lVar7;
  ulong *puVar8;
  ulong *puVar9;
  uint uVar10;
  ulong uVar11;
  ulong uVar12;
  ulong uVar13;
  undefined8 *puVar14;
  ulong uVar15;
  undefined1 *puVar16;
  long local_f8;
  ushort local_e2;
  uint local_e0;
  uint local_dc;
  uint local_c8;
  undefined4 local_c0;
  undefined2 local_a4;
  undefined2 local_a2;
  ulong local_a0;
  ulong local_98;
  undefined8 local_90;
  ulong local_88;
  ulong local_80;
  undefined1 local_74 [28];
  undefined8 local_58 [5];
  
  uVar6 = *param_1;
  local_a4 = 0;
  local_a2 = 0;
  local_98 = 0;
  if ((int)param_7 < 0) {
    param_7 = 6;
  }
  local_e2 = 8;
  if ((param_8 == 0) && (local_e2 = 0, param_4 != 0)) {
    local_e2 = (((ushort)(param_7 >> 10) ^ 1) & 1) * 8;
  }
  if ((param_7 >> 0x10 & 1) == 0) {
    local_e2 = local_e2 | 0x800;
  }
  local_dc = param_7 & 0xf;
  uVar10 = 1;
  if (local_dc != 0) {
    uVar10 = param_7 >> 10 & 1;
  }
  uVar15 = param_1[0xd];
  if (((((uVar15 == 0) || (*(int *)((long)param_1 + 0x14) != 2)) || (param_3 == 0 && param_4 != 0))
      || ((param_2 == (char *)0x0 || (param_6 != 0 && param_5 == 0)))) || (10 < local_dc)) {
LAB_00131efb:
    *(undefined4 *)((long)param_1 + 0x1c) = 0x18;
    return 0;
  }
  if (*(int *)(uVar15 + 100) == 0) {
    if ((int)param_1[2] == 0xffff) {
      *(undefined4 *)(uVar15 + 100) = 1;
    }
    if (0xffffffff < (param_8 | param_4)) {
      *(undefined4 *)(uVar15 + 100) = 1;
    }
  }
  else if ((int)param_1[2] == -1) {
    *(undefined4 *)((long)param_1 + 0x1c) = 2;
    return 0;
  }
  local_c8 = param_7 & 0x400;
  if (((param_7 & 0x400) == 0) && (param_8 != 0)) goto LAB_00131efb;
  if (*param_2 == '/') {
LAB_00131ffd:
    *(undefined4 *)((long)param_1 + 0x1c) = 0x19;
    return 0;
  }
  local_a0 = uVar6;
  if (param_10 == (undefined8 *)0x0) {
    (*ram0x0018a508)(local_58);
  }
  else {
    local_58[0] = *param_10;
  }
  sub_12ce37(local_58[0],&local_a4,&local_a2);
  local_e0 = uVar10;
  if (local_c8 == 0) {
    param_9 = sub_12d66b(0,param_3,param_4);
    if (param_4 < 4) {
      local_dc = 0;
    }
    param_8 = param_4;
    local_e0 = 1;
    if (3 < param_4) {
      local_e0 = uVar10;
    }
  }
  uVar4 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
  if (0xffff < uVar4) goto LAB_00131ffd;
  uVar13 = 0xfffffffe;
  uVar10 = sub_12be06(param_1);
  lVar5 = *(long *)(uVar15 + 8);
  uVar11 = (ulong)param_6;
  uVar12 = (ulong)uVar10;
  if (uVar13 < lVar5 + 0x4a + uVar11 + uVar4) {
    *(undefined4 *)((long)param_1 + 0x1c) = 0xf;
    return 0;
  }
  if ((*(int *)(uVar15 + 100) == 0) &&
     (0xffffffff <
      (ulong)param_14 + 0x72 + (ulong)param_12 + uVar11 + *param_1 + lVar5 + uVar4 * 2 + uVar12)) {
    *(undefined4 *)(uVar15 + 100) = 1;
  }
  local_c0 = 0;
  if ((uVar4 != 0) && (param_2[uVar4 - 1] == '/')) {
    if (param_4 != 0 || param_8 != 0) goto LAB_00131efb;
    local_c0 = 0x10;
  }
  uVar11 = lVar5 + 0x2e + uVar11 + uVar4 + (ulong)(-(uint)(*(int *)(uVar15 + 100) != 0) & 0x1c);
  if (((*(ulong *)(uVar15 + 0x10) < uVar11) &&
      (iVar2 = sub_12b8c7(param_1,uVar15,uVar11,1), iVar2 == 0)) ||
     ((uVar11 = *(long *)(uVar15 + 0x28) + 1, *(ulong *)(uVar15 + 0x30) < uVar11 &&
      (iVar2 = sub_12b8c7(param_1,uVar15 + 0x20,uVar11,1), iVar2 == 0)))) {
LAB_0013213a:
    *(undefined4 *)((long)param_1 + 0x1c) = 0x10;
    return 0;
  }
  if ((local_e0 != 0) || (param_4 == 0)) {
    local_f8 = 0;
  }
  else {
    local_f8 = (*(code *)param_1[5])(param_1[8],1,0x4df78);
    if (local_f8 == 0) goto LAB_0013213a;
  }
  iVar2 = sub_12be1d(param_1,uVar6,uVar12);
  if (iVar2 == 0) {
    (*(code *)param_1[6])(param_1[8],local_f8);
    return 0;
  }
  local_a0 = local_a0 + uVar12;
  uVar12 = uVar12 + uVar6;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_58,0,0x1e);
  uVar1 = (undefined2)((local_e0 ^ 1 | (uint)(local_c8 != 0)) << 3);
  if (*(int *)(uVar15 + 100) == 0) {
    if (0xffffffff < (local_98 | uVar12)) {
      *(undefined4 *)((long)param_1 + 0x1c) = 0x1d;
      return 0;
    }
    iVar2 = sub_12c0a8(local_58,uVar4 & 0xffffffff,(undefined2)param_12,0,0,0,uVar1,local_e2,
                         local_a4,local_a2);
    if (iVar2 == 0) goto LAB_00132271;
    lVar5 = (*(code *)param_1[10])(param_1[0xc],local_a0,local_58,0x1e);
    if (lVar5 != 0x1e) goto LAB_0013241c;
    uVar6 = (*(code *)param_1[10])(param_1[0xc],uVar12 + 0x1e,param_2,uVar4);
    if (uVar6 != uVar4) {
      (*(code *)param_1[6])(param_1[8],local_f8);
      *(undefined4 *)((long)param_1 + 0x1c) = 0x13;
      return 0;
    }
    uVar6 = uVar12 + 0x1e + uVar4;
    uVar15 = 0;
    puVar16 = (undefined1 *)0x0;
LAB_001323bb:
    if (param_12 != 0) {
      uVar12 = (ulong)param_12;
      uVar11 = (*(code *)param_1[10])(param_1[0xc],uVar6,param_11);
      if (uVar12 != uVar11) goto LAB_0013241c;
      uVar6 = uVar6 + uVar12;
    }
    if (local_e0 == 0) {
      if (param_4 != 0) {
        local_80 = 0;
        local_90 = param_1;
        local_88 = uVar6;
        uVar3 = sub_12e7eb(local_dc,0xfffffff1,0);
        iVar2 = sub_12e478(local_f8,&LAB_0012bd75,&local_90,uVar3);
        if ((iVar2 != 0) || (iVar2 = sub_12e454(local_f8,param_3,param_4,4), iVar2 != 1)) {
          (*(code *)param_1[6])(param_1[8],local_f8);
          *(undefined4 *)((long)param_1 + 0x1c) = 0xc;
          return 0;
        }
        local_98 = local_80;
        uVar6 = local_88;
      }
LAB_001324c1:
      (*(code *)param_1[6])(param_1[8],local_f8);
      if (param_8 != 0) {
        local_90 = (ulong *)CONCAT44(param_9,0x8074b50);
        if (puVar16 == (undefined1 *)0x0) {
          if (0xffffffff < local_98) {
            *(undefined4 *)((long)param_1 + 0x1c) = 0x1d;
            return 0;
          }
          lVar5 = 0x10;
          local_88 = CONCAT44((undefined4)param_8,(int)local_98);
        }
        else {
          local_88 = local_98;
          lVar5 = 0x18;
          local_80 = param_8;
        }
        lVar7 = (*(code *)param_1[10])(param_1[0xc],uVar6,&local_90,lVar5);
        if (lVar5 != lVar7) {
          return 0;
        }
        uVar6 = uVar6 + lVar5;
      }
      if (puVar16 != (undefined1 *)0x0) {
        puVar9 = &local_a0;
        if (local_a0 < 0xffffffff) {
          puVar9 = (ulong *)0x0;
        }
        if (param_8 < 0xffffffff) {
          puVar8 = (ulong *)0x0;
          puVar14 = (undefined8 *)0x0;
        }
        else {
          puVar8 = &local_98;
          puVar14 = &param_8;
        }
        uVar10 = sub_12bdb6(local_74,puVar14,puVar8,puVar9);
        uVar15 = (ulong)uVar10;
      }
      iVar2 = sub_12c172(param_1,param_2,uVar4 & 0xffffffff,puVar16,uVar15 & 0xffff,param_5,
                           param_6,param_8,local_98,param_9,uVar1,local_e2,local_a4,local_a2,
                           local_a0,local_c0,param_13,param_14);
      if (iVar2 != 0) {
        *(int *)(param_1 + 2) = (int)param_1[2] + 1;
        *param_1 = uVar6;
        return 1;
      }
      return 0;
    }
    uVar11 = (*(code *)param_1[10])(param_1[0xc],uVar6,param_3,param_4);
    if (uVar11 == param_4) {
      uVar6 = uVar6 + param_4;
      local_98 = param_4;
      goto LAB_001324c1;
    }
  }
  else {
    if (param_8 < 0xffffffff) {
      if (0xfffffffe < local_a0) {
        puVar8 = &local_a0;
        puVar9 = (ulong *)0x0;
        puVar14 = (undefined8 *)0x0;
        goto LAB_0013220d;
      }
      uVar15 = 0;
      puVar16 = (undefined1 *)0x0;
    }
    else {
      puVar8 = &local_a0;
      puVar9 = &local_98;
      if (local_a0 < 0xffffffff) {
        puVar8 = (ulong *)0x0;
      }
      puVar14 = &param_8;
LAB_0013220d:
      puVar16 = local_74;
      uVar10 = sub_12bdb6(puVar16,puVar14,puVar9,puVar8);
      uVar15 = (ulong)uVar10;
    }
    iVar2 = sub_12c0a8(local_58,uVar4 & 0xffffffff,(int)uVar15 + param_12 & 0xffff,0,0,0,uVar1,
                         local_e2,local_a4,local_a2);
    if (iVar2 == 0) {
LAB_00132271:
      *(undefined4 *)((long)param_1 + 0x1c) = 0x1b;
      return 0;
    }
    lVar5 = (*(code *)param_1[10])(param_1[0xc],local_a0,local_58,0x1e);
    if (lVar5 != 0x1e) goto LAB_0013241c;
    uVar6 = (*(code *)param_1[10])(param_1[0xc],uVar12 + 0x1e,param_2,uVar4);
    if (uVar6 == uVar4) {
      uVar6 = uVar12 + 0x1e + uVar4;
      if (puVar16 != (undefined1 *)0x0) {
        uVar11 = (*(code *)param_1[10])(param_1[0xc],uVar6,local_74);
        uVar6 = uVar6 + uVar15;
        if (uVar15 != uVar11) goto LAB_0013241c;
      }
      goto LAB_001323bb;
    }
  }
  (*(code *)param_1[6])(param_1[8],local_f8);
LAB_0013241c:
  *(undefined4 *)((long)param_1 + 0x1c) = 0x13;
  return 0;
}

