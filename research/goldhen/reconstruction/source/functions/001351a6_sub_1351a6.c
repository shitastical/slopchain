/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1351a6
 * address:    0x1351a6
 * size:       1232 bytes, 293 instructions, 69 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1351a6 @ 001351a6
// undefined sub_1351a6()


undefined4 sub_1351a6(ulong *param_1,uint param_2,uint param_3)

{
  long *plVar1;
  bool bVar2;
  int iVar3;
  uint uVar4;
  undefined4 uVar5;
  ulong uVar6;
  ulong uVar7;
  ulong uVar8;
  byte *pbVar9;
  long lVar10;
  uint uVar11;
  long lVar13;
  short *psVar14;
  ulong uVar15;
  undefined4 local_4f8;
  uint local_4f4;
  short *local_4f0;
  ulong local_4e8;
  ulong local_4e0;
  undefined4 local_4d8;
  int local_4d0;
  ushort local_4ca;
  uint local_4c2;
  uint local_4be;
  uint local_4ba;
  ushort local_4b6;
  uint local_4b4;
  int local_4b0;
  byte local_4ac [28];
  undefined1 local_490 [22];
  ushort local_47a;
  uint local_478;
  ulong local_470;
  ulong local_468;
  long local_458;
  int local_44c;
  int local_448;
  int local_444;
  undefined1 local_440 [1040];
  ulong uVar12;
  
  local_4f4 = 0;
  local_4f8 = 0;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_4f0,0,0x20);
  local_4d8 = 1;
  if (param_1 == (ulong *)0x0) {
    return 0;
  }
  plVar1 = (long *)param_1[0xd];
  if ((((plVar1 == (long *)0x0) || (param_1[5] == 0)) || (param_1[6] == 0)) || (param_1[9] == 0)) {
LAB_00135213:
    *(undefined4 *)((long)param_1 + 0x1c) = 0x18;
    return 0;
  }
  if ((uint)param_1[2] < param_2) goto LAB_00135213;
  lVar10 = 0;
  if ((uint)param_1[2] != param_2) {
    lVar10 = (ulong)*(uint *)(plVar1[4] + (ulong)param_2 * 4) + *plVar1;
  }
  iVar3 = sub_130f78(param_1,param_2,lVar10,local_490,&local_4f8);
  if (iVar3 == 0) {
    return 0;
  }
  if (local_44c != 0) {
    return 1;
  }
  if (local_468 == 0) {
    return 1;
  }
  if (local_448 != 0) {
    *(undefined4 *)((long)param_1 + 0x1c) = 5;
    return 0;
  }
  if ((local_47a & 0xfff7) != 0) {
    *(undefined4 *)((long)param_1 + 0x1c) = 4;
    return 0;
  }
  if (local_444 == 0) {
    *(undefined4 *)((long)param_1 + 0x1c) = 6;
    return 0;
  }
  lVar10 = (*(code *)param_1[9])(param_1[0xc],local_458,&local_4d0,0x1e);
  if (lVar10 != 0x1e) {
    *(undefined4 *)((long)param_1 + 0x1c) = 0x14;
    return 0;
  }
  if (local_4d0 != 0x4034b50) {
LAB_001352f5:
    *(undefined4 *)((long)param_1 + 0x1c) = 9;
    return 0;
  }
  uVar8 = (ulong)local_4b6;
  uVar4 = (uint)local_4b6;
  uVar6 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(local_440);
  if (uVar8 != uVar6) goto LAB_001352f5;
  uVar11 = local_4b4 & 0xffff;
  uVar12 = (ulong)uVar11;
  uVar6 = (ulong)(local_4b4 & 0xffff);
  lVar10 = uVar8 + local_458 + uVar6;
  if (*param_1 < lVar10 + 0x1e + local_470) goto LAB_001352f5;
  uVar7 = (ulong)uVar4;
  if (uVar4 < uVar11) {
    uVar7 = uVar12;
  }
  if ((local_4e0 < uVar7) && (iVar3 = sub_12b8c7(param_1,&local_4f0,uVar7,0), iVar3 == 0)) {
    *(undefined4 *)((long)param_1 + 0x1c) = 0x10;
    goto LAB_00135643;
  }
  local_4e8 = uVar7;
  if (uVar4 == 0) {
LAB_00135420:
    psVar14 = local_4f0;
    uVar15 = (ulong)local_4be;
    uVar7 = (ulong)local_4ba;
    if (uVar11 == 0) {
LAB_001354bc:
      bVar2 = false;
    }
    else if ((uVar15 == 0xffffffff) || (bVar2 = false, uVar7 == 0xffffffff)) {
      uVar8 = (*(code *)param_1[9])(param_1[0xc],uVar8 + local_458 + 0x1e,local_4f0,uVar6);
      if (uVar6 != uVar8) goto LAB_001353ee;
      do {
        uVar4 = (uint)uVar12;
        if (uVar4 < 4) {
LAB_00135479:
          *(undefined4 *)((long)param_1 + 0x1c) = 9;
          goto LAB_00135643;
        }
        uVar11 = (ushort)psVar14[1] + 4;
        if (uVar4 < uVar11) goto LAB_00135479;
        if (*psVar14 == 1) {
          if ((ushort)psVar14[1] < 0x10) goto LAB_00135479;
          uVar7 = *(ulong *)(psVar14 + 2);
          uVar15 = *(ulong *)(psVar14 + 6);
          bVar2 = true;
          goto LAB_001354bf;
        }
        psVar14 = (short *)((long)psVar14 + (ulong)uVar11);
        uVar12 = (ulong)(uVar4 - uVar11);
      } while (uVar4 - uVar11 != 0);
      goto LAB_001354bc;
    }
LAB_001354bf:
    if (((local_4c2 == 0 & (byte)(local_4ca >> 3)) != 0) && (uVar15 == 0)) {
      pbVar9 = (byte *)&local_4b0;
      lVar13 = (ulong)((-(uint)(*(int *)((long)plVar1 + 100) == 0 && !bVar2) & 0xfffffffe) + 6) << 2
      ;
      lVar10 = (*(code *)param_1[9])(param_1[0xc],lVar10 + 0x1e + local_470,pbVar9,lVar13);
      if (lVar13 == lVar10) {
        if (local_4b0 == 0x8074b50) {
          pbVar9 = local_4ac;
          local_4b0._0_1_ = local_4ac[0];
        }
        uVar6 = (ulong)*(uint *)(pbVar9 + 8);
        uVar8 = (ulong)*(uint *)(pbVar9 + 4);
        if (bVar2 || *(int *)((long)plVar1 + 100) != 0) {
          uVar8 = *(ulong *)(pbVar9 + 4);
          uVar6 = *(ulong *)(pbVar9 + 0xc);
        }
        if (((local_478 ==
              ((uint)pbVar9[1] << 8 | (uint)pbVar9[2] << 0x10 | (uint)(byte)local_4b0 |
              (uint)pbVar9[3] << 0x18)) && (local_470 == uVar8)) && (local_468 == uVar6))
        goto LAB_001355dc;
        uVar5 = 0x1e;
      }
      else {
        uVar5 = 0x14;
      }
      *(undefined4 *)((long)param_1 + 0x1c) = uVar5;
      goto LAB_00135643;
    }
    if (((local_478 == local_4c2) && (local_470 == uVar15)) && (local_468 == uVar7)) {
LAB_001355dc:
      (*(code *)param_1[6])(param_1[8],local_4f0);
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_4f0,0,0x20);
      if ((param_3 >> 0xd & 1) != 0) {
        return 1;
      }
      iVar3 = sub_135123(param_1,param_2,&LAB_0012d70c,&local_4f4,0);
      if (iVar3 == 0) {
        return 0;
      }
      if (local_478 == local_4f4) {
        return 1;
      }
      *(undefined4 *)((long)param_1 + 0x1c) = 0x1e;
      return 0;
    }
  }
  else {
    uVar7 = (*(code *)param_1[9])(param_1[0xc],local_458 + 0x1e,local_4f0,uVar8);
    if (uVar8 != uVar7) {
LAB_001353ee:
      *(undefined4 *)((long)param_1 + 0x1c) = 0x14;
      goto LAB_00135643;
    }
    iVar3 = (*(code *)s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587._41_8_)(local_440,local_4f0,uVar8)
    ;
    if (iVar3 == 0) goto LAB_00135420;
  }
  *(undefined4 *)((long)param_1 + 0x1c) = 0x1e;
LAB_00135643:
  (*(code *)param_1[6])(param_1[8],local_4f0);
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_4f0,0,0x20);
  return 0;
}

