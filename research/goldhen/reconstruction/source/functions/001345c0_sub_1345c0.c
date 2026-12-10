/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1345c0
 * address:    0x1345c0
 * size:       945 bytes, 241 instructions, 60 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1345c0 @ 001345c0
// undefined sub_1345c0()


bool sub_1345c0(ulong *param_1,undefined8 param_2,long param_3,ulong param_4,ulong param_5,
                 long param_6,ulong param_7,undefined4 *param_8)

{
  int iVar1;
  uint uVar2;
  ulong uVar3;
  long lVar4;
  ulong uVar5;
  long lVar6;
  ulong uVar7;
  undefined4 *puVar8;
  ulong uVar9;
  long lVar10;
  ulong uVar11;
  ulong local_2578;
  long local_2570;
  int local_2568 [6];
  ushort local_254e;
  ushort local_254c;
  undefined4 local_2548 [5];
  byte local_2534;
  ushort local_2532;
  uint local_2530;
  ulong local_2528;
  ulong local_2520;
  long local_2510;
  int local_2504;
  undefined4 local_20f0 [2096];
  
  if (param_1 != (ulong *)0x0) {
    if ((((param_1[0xd] != 0) && ((param_4 == 0 || (param_3 != 0)))) &&
        ((param_7 == 0 || (param_6 != 0)))) && (param_1[9] != 0)) {
      if (param_8 == (undefined4 *)0x0) {
        iVar1 = sub_134588(param_1);
        if (iVar1 == 0) {
          return false;
        }
      }
      else {
        puVar8 = local_2548;
        for (lVar6 = 0x116; lVar6 != 0; lVar6 = lVar6 + -1) {
          *puVar8 = *param_8;
          param_8 = param_8 + 1;
          puVar8 = puVar8 + 1;
        }
      }
      if ((local_2504 != 0) || (local_2528 == 0)) {
        return true;
      }
      if ((local_2534 & 0x61) != 0) {
        *(undefined4 *)((long)param_1 + 0x1c) = 5;
        return false;
      }
      uVar3 = local_2528;
      if (((param_5 & 0x400) == 0) && (uVar3 = local_2520, (local_2532 & 0xfff7) != 0)) {
        *(undefined4 *)((long)param_1 + 0x1c) = 4;
        return false;
      }
      if (param_4 < uVar3) {
        *(undefined4 *)((long)param_1 + 0x1c) = 0x1a;
        return false;
      }
      uVar7 = 0x1e;
      lVar6 = (*(code *)param_1[9])(param_1[0xc],local_2510,local_2568);
      if (lVar6 == 0x1e) {
        if ((local_2568[0] != 0x4034b50) ||
           (lVar6 = (ulong)(local_254e + 0x1e + (uint)local_254c) + local_2510,
           *param_1 < local_2528 + lVar6)) {
          *(undefined4 *)((long)param_1 + 0x1c) = 9;
          return false;
        }
        if (((param_5 & 0x400) == 0) && (local_2532 != 0)) {
          local_20f0[0] = 0;
          if (*(long *)(param_1[0xd] + 0x80) == 0) {
            if (param_6 == 0) {
              param_7 = 0x10000;
              if (local_2528 < 0x10001) {
                param_7 = local_2528;
              }
              lVar4 = (*(code *)param_1[5])(param_1[8],1,param_7);
              if (lVar4 == 0) {
                *(undefined4 *)((long)param_1 + 0x1c) = 0x10;
                return false;
              }
            }
            else {
              lVar4 = param_6;
              if (param_7 == 0) {
                return false;
              }
            }
            uVar3 = 0;
            uVar9 = local_2528;
          }
          else {
            param_7 = local_2528;
            lVar4 = *(long *)(param_1[0xd] + 0x80) + lVar6;
            uVar3 = local_2528;
            uVar9 = 0;
          }
          lVar10 = 0;
          uVar11 = 0;
          do {
            local_2570 = local_2520 - uVar11;
            if ((uVar3 == 0) && (*(long *)(param_1[0xd] + 0x80) == 0)) {
              uVar3 = uVar9;
              if (param_7 < uVar9) {
                uVar3 = param_7;
              }
              uVar7 = uVar3;
              uVar5 = (*(code *)param_1[9])(param_1[0xc],lVar6,lVar4);
              if (uVar3 != uVar5) {
                *(undefined4 *)((long)param_1 + 0x1c) = 0xb;
                goto LAB_0013492f;
              }
              lVar6 = lVar6 + uVar3;
              uVar9 = uVar9 - uVar3;
              lVar10 = 0;
            }
            local_2578 = uVar3;
            uVar2 = sub_12ed1b(local_20f0,lVar4 + lVar10,&local_2578,param_3,param_3 + uVar11,
                                 &local_2570,(-(uint)(uVar9 == 0) & 0xfffffffe) + 6,uVar7);
            uVar7 = (ulong)uVar2;
            uVar11 = uVar11 + local_2570;
            uVar3 = uVar3 - local_2578;
            lVar10 = lVar10 + local_2578;
          } while (uVar2 == 1);
          if (uVar2 == 0) {
            if (local_2520 == uVar11) {
              uVar3 = sub_12d66b(0,param_3,uVar11);
              if (uVar3 == local_2530) goto LAB_00134932;
              *(undefined4 *)((long)param_1 + 0x1c) = 0xe;
            }
            else {
              *(undefined4 *)((long)param_1 + 0x1c) = 0xd;
            }
LAB_0013492f:
            uVar2 = 0xffffffff;
          }
LAB_00134932:
          if (param_6 == 0 && *(long *)(param_1[0xd] + 0x80) == 0) {
            (*(code *)param_1[6])(param_1[8],lVar4);
          }
          return uVar2 == 0;
        }
        uVar7 = (*(code *)param_1[9])(param_1[0xc],lVar6,param_3,uVar3);
        if (uVar7 == uVar3) {
          if ((param_5 & 0x400) != 0) {
            return true;
          }
          uVar3 = sub_12d66b(0,param_3,local_2520);
          if (uVar3 == local_2530) {
            return true;
          }
          *(undefined4 *)((long)param_1 + 0x1c) = 0xe;
          return false;
        }
      }
      *(undefined4 *)((long)param_1 + 0x1c) = 0x14;
      return false;
    }
    *(undefined4 *)((long)param_1 + 0x1c) = 0x18;
  }
  return false;
}

