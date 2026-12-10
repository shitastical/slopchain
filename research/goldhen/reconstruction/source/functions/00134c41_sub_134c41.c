/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_134c41
 * address:    0x134c41
 * size:       1250 bytes, 295 instructions, 67 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_134c41 @ 00134c41
// undefined sub_134c41()


bool sub_134c41(ulong *param_1,undefined8 param_2,code *param_3,undefined8 param_4,ulong param_5)

{
  long lVar1;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  long lVar8;
  int iVar9;
  int iVar11;
  undefined4 uVar12;
  long lVar13;
  int iVar10;
  ulong uVar14;
  ulong extraout_RDX;
  ulong extraout_RDX_00;
  ulong uVar15;
  ulong uVar16;
  long lVar17;
  undefined1 auVar18 [16];
  undefined1 auVar19 [16];
  ulong local_25c8;
  long local_25b8;
  ulong local_25b0;
  long local_25a0;
  ulong local_2578;
  long local_2570;
  int local_2568 [6];
  ushort local_254e;
  ushort local_254c;
  undefined1 local_2548 [20];
  byte local_2534;
  ushort local_2532;
  int local_2530;
  ulong local_2528;
  ulong local_2520;
  long local_2510;
  int local_2504;
  undefined4 local_20f0 [2096];
  
  iVar9 = sub_134588(param_1,param_2,local_2548);
  if (iVar9 == 0) {
    return false;
  }
  if ((local_2504 != 0) || (local_2528 == 0)) {
    return true;
  }
  iVar9 = 0;
  if ((local_2534 & 0x61) != 0) {
    *(undefined4 *)((long)param_1 + 0x1c) = 5;
    return false;
  }
  if (((param_5 & 0x400) == 0) && ((local_2532 & 0xfff7) != 0)) {
    *(undefined4 *)((long)param_1 + 0x1c) = 4;
    return false;
  }
  lVar13 = (*(code *)param_1[9])(param_1[0xc],local_2510,local_2568,0x1e);
  if (lVar13 != 0x1e) {
    *(undefined4 *)((long)param_1 + 0x1c) = 0x14;
    return false;
  }
  if ((local_2568[0] != 0x4034b50) ||
     (local_25b8 = (ulong)(local_254e + 0x1e + (uint)local_254c) + local_2510,
     *param_1 < local_25b8 + local_2528)) {
    *(undefined4 *)((long)param_1 + 0x1c) = 9;
    return false;
  }
  iVar11 = iVar9;
  if (*(long *)(param_1[0xd] + 0x80) == 0) {
    local_25b0 = 0x10000;
    if (local_2528 < 0x10001) {
      local_25b0 = local_2528;
    }
    auVar18 = (*(code *)param_1[5])(param_1[8],1,local_25b0);
    if (auVar18._0_8_ == 0) {
      *(undefined4 *)((long)param_1 + 0x1c) = 0x10;
      return false;
    }
    local_25c8 = local_2528;
    if ((param_5 & 0x400) == 0) {
      uVar16 = 0;
      goto LAB_00134dcb;
    }
LAB_00134dda:
    uVar14 = auVar18._8_8_;
    lVar13 = auVar18._0_8_;
    if (*(long *)(param_1[0xd] + 0x80) == 0) {
      iVar10 = 0;
      uVar15 = 0;
      while( true ) {
        lVar17 = 0;
        auVar5._8_8_ = 0;
        auVar5._0_8_ = uVar14;
        auVar19 = auVar5 << 0x40;
        if (local_25c8 == 0) break;
        uVar16 = local_25b0;
        if (local_25c8 <= local_25b0) {
          uVar16 = local_25c8;
        }
        auVar18 = (*(code *)param_1[9])(param_1[0xc],local_25b8,lVar13);
        auVar6._8_8_ = 0;
        auVar6._0_8_ = auVar18._8_8_;
        auVar19 = auVar6 << 0x40;
        if (uVar16 != auVar18._0_8_) {
          *(undefined4 *)((long)param_1 + 0x1c) = 0x14;
          goto LAB_001350be;
        }
        if ((param_5 & 0x400) == 0) {
          iVar10 = sub_12d66b(iVar10,lVar13,uVar16);
        }
        auVar18 = (*param_3)(param_4,uVar15,lVar13);
        uVar14 = auVar18._8_8_;
        auVar7._8_8_ = 0;
        auVar7._0_8_ = uVar14;
        auVar19 = auVar7 << 0x40;
        if (uVar16 != auVar18._0_8_) {
          *(undefined4 *)((long)param_1 + 0x1c) = 0x1f;
          goto LAB_001350be;
        }
        local_25b8 = local_25b8 + uVar16;
        uVar15 = uVar15 + uVar16;
        local_25c8 = local_25c8 - uVar16;
      }
      if ((param_5 & 0x400) != 0) goto LAB_001350c9;
    }
    else {
LAB_00134dea:
      auVar18 = (*param_3)(param_4,0,lVar13,local_2528);
      if (auVar18._0_8_ != local_2528) {
        *(undefined4 *)((long)param_1 + 0x1c) = 0x1f;
        auVar3._8_8_ = 0;
        auVar3._0_8_ = auVar18._8_8_;
        auVar19 = auVar3 << 0x40;
        goto LAB_001350be;
      }
      lVar17 = 0;
      auVar4._8_8_ = 0;
      auVar4._0_8_ = auVar18._8_8_;
      auVar19 = auVar4 << 0x40;
      if ((param_5 & 0x400) != 0) goto LAB_001350c9;
      iVar10 = sub_12d66b(0,lVar13,local_2528);
      uVar14 = extraout_RDX;
      uVar15 = local_2528;
    }
LAB_00135095:
    auVar19._8_8_ = uVar14;
    auVar19._0_8_ = lVar17;
    auVar2._8_8_ = uVar14;
    auVar2._0_8_ = lVar17;
    if (local_2520 == uVar15) {
      iVar11 = iVar9;
      if (local_2530 == iVar10) goto LAB_001350c9;
      *(undefined4 *)((long)param_1 + 0x1c) = 0xb;
    }
    else {
      *(undefined4 *)((long)param_1 + 0x1c) = 0xd;
      auVar19 = auVar2;
    }
  }
  else {
    lVar13 = *(long *)(param_1[0xd] + 0x80) + local_25b8;
    auVar18._8_2_ = local_254e;
    auVar18._0_8_ = lVar13;
    auVar18._10_6_ = 0;
    if ((param_5 & 0x400) != 0) goto LAB_00134dea;
    local_25b0 = local_2528;
    local_25c8 = 0;
    uVar16 = local_2528;
LAB_00134dcb:
    lVar13 = auVar18._0_8_;
    if (local_2532 == 0) goto LAB_00134dda;
    local_20f0[0] = 0;
    auVar19 = (*(code *)param_1[5])(param_1[8],1,0x8000);
    lVar17 = auVar19._0_8_;
    if (lVar17 != 0) {
      local_25a0 = 0;
      uVar15 = 0;
      iVar10 = 0;
      do {
        uVar14 = (ulong)((uint)uVar15 & 0x7fff);
        local_2570 = 0x8000 - uVar14;
        lVar1 = lVar17 + uVar14;
        if ((uVar16 == 0) && (*(long *)(param_1[0xd] + 0x80) == 0)) {
          uVar16 = local_25b0;
          if (local_25c8 <= local_25b0) {
            uVar16 = local_25c8;
          }
          auVar18 = (*(code *)param_1[9])(param_1[0xc],local_25b8,lVar13,uVar16);
          uVar14 = auVar18._8_8_;
          if (uVar16 == auVar18._0_8_) {
            local_25b8 = local_25b8 + uVar16;
            local_25a0 = 0;
            local_25c8 = local_25c8 - uVar16;
            goto LAB_00134fb8;
          }
          uVar12 = 0x14;
LAB_00135088:
          auVar19._8_8_ = uVar14;
          auVar19._0_8_ = lVar17;
          *(undefined4 *)((long)param_1 + 0x1c) = uVar12;
          goto LAB_001350be;
        }
LAB_00134fb8:
        uVar14 = (ulong)((uint)(local_25c8 != 0) * 2);
        local_2578 = uVar16;
        iVar11 = sub_12ed1b(local_20f0,lVar13 + local_25a0,&local_2578,lVar17,lVar1,&local_2570,
                              uVar14,local_25a0);
        lVar8 = local_2570;
        local_25a0 = local_25a0 + local_2578;
        uVar16 = uVar16 - local_2578;
        if (local_2570 != 0) {
          auVar18 = (*param_3)(param_4,uVar15,lVar1,local_2570);
          uVar14 = auVar18._8_8_;
          if (lVar8 == auVar18._0_8_) {
            uVar15 = uVar15 + lVar8;
            iVar10 = sub_12d66b(iVar10,lVar1,lVar8);
            uVar14 = extraout_RDX_00;
            if (uVar15 <= local_2520) goto LAB_00135064;
            uVar12 = 0xb;
          }
          else {
            uVar12 = 0x1f;
          }
          goto LAB_00135088;
        }
LAB_00135064:
        auVar19._8_8_ = uVar14;
        auVar19._0_8_ = lVar17;
      } while (iVar11 - 1U < 2);
      if (iVar11 != 0) goto LAB_001350c9;
      goto LAB_00135095;
    }
    *(undefined4 *)((long)param_1 + 0x1c) = 0x10;
  }
LAB_001350be:
  iVar11 = -1;
LAB_001350c9:
  if (*(long *)(param_1[0xd] + 0x80) == 0) {
    (*(code *)param_1[6])(param_1[8],lVar13,auVar19._8_8_);
  }
  if (auVar19._0_8_ != 0) {
    (*(code *)param_1[6])(param_1[8],auVar19._0_8_);
  }
  return iVar11 == 0;
}

