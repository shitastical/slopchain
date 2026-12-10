/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1302e3
 * address:    0x1302e3
 * size:       793 bytes, 207 instructions, 39 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1302e3 @ 001302e3
// undefined sub_1302e3()


uint sub_1302e3(long *param_1,uint param_2,undefined8 param_3,undefined8 param_4,
                 undefined8 param_5)

{
  long lVar1;
  long lVar2;
  long lVar3;
  long lVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  ulong uVar8;
  uint uVar9;
  byte bVar10;
  ulong local_48;
  ulong local_40 [2];
  
  if ((param_1 != (long *)0x0) && (lVar2 = param_1[7], lVar2 != 0)) {
    if (param_2 == 1) {
      param_2 = 2;
    }
    else if (((param_2 & 0xfffffffd) != 0) && (param_2 != 4)) {
      return 0xfffffffe;
    }
    lVar4 = param_1[1];
    iVar5 = *(int *)(lVar2 + 0x20c0);
    *(undefined4 *)(lVar2 + 0x20c0) = 0;
    bVar10 = (0 < *(int *)(lVar2 + 0x20c8)) + 8;
    if (*(int *)(lVar2 + 0xa0cc) < 0) {
      return 0xfffffffd;
    }
    if ((*(uint *)(lVar2 + 0x20c4) == 0) || (param_2 == 4)) {
      *(uint *)(lVar2 + 0x20c4) = (uint)(param_2 == 4) | *(uint *)(lVar2 + 0x20c4);
      if ((iVar5 == 0) || (param_2 != 4)) {
        if (param_2 != 4) {
          bVar10 = bVar10 | 2;
        }
        uVar9 = *(uint *)(lVar2 + 0x20bc);
        lVar1 = lVar2 + 0x20cc;
        if (uVar9 != 0) {
          if (*(uint *)(param_1 + 4) < uVar9) {
            uVar9 = *(uint *)(param_1 + 4);
          }
          uVar8 = (ulong)uVar9;
          (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                    (param_1[3],(ulong)*(uint *)(lVar2 + 0x20b8) + lVar1,uVar8);
          *(uint *)(param_1 + 4) = (int)param_1[4] - uVar9;
          iVar5 = *(int *)(lVar2 + 0x20bc);
          param_1[3] = param_1[3] + uVar8;
          param_1[5] = param_1[5] + uVar8;
          iVar5 = iVar5 - uVar9;
          *(int *)(lVar2 + 0x20bc) = iVar5;
          *(uint *)(lVar2 + 0x20b8) = uVar9 + *(int *)(lVar2 + 0x20b8) & 0x7fff;
          return (uint)(iVar5 == 0 && *(int *)(lVar2 + 0xa0cc) == 0);
        }
        do {
          while( true ) {
            local_48 = (ulong)*(uint *)(param_1 + 1);
            local_40[0] = (ulong)(0x8000 - *(uint *)(lVar2 + 0x20b8));
            iVar5 = sub_12ed1b(lVar2,*param_1,&local_48,lVar1,
                                 lVar1 + (ulong)*(uint *)(lVar2 + 0x20b8),local_40,bVar10,
                                 local_40[0]);
            *(int *)(lVar2 + 0xa0cc) = iVar5;
            *(int *)(param_1 + 1) = (int)param_1[1] - (int)local_48;
            uVar9 = *(uint *)(lVar2 + 0x20b8);
            lVar3 = param_1[3];
            *param_1 = *param_1 + (local_48 & 0xffffffff);
            param_1[2] = param_1[2] + (local_48 & 0xffffffff);
            param_1[0xc] = (ulong)*(uint *)(lVar2 + 0x1c);
            *(uint *)(lVar2 + 0x20bc) = (uint)local_40[0];
            uVar8 = local_40[0] & 0xffffffff;
            if (*(uint *)(param_1 + 4) < (uint)local_40[0]) {
              uVar8 = (ulong)*(uint *)(param_1 + 4);
            }
            iVar7 = (int)uVar8;
            (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                      (lVar3,(ulong)uVar9 + lVar1);
            *(int *)(param_1 + 4) = (int)param_1[4] - iVar7;
            iVar6 = *(int *)(lVar2 + 0x20bc);
            param_1[3] = param_1[3] + uVar8;
            param_1[5] = param_1[5] + uVar8;
            iVar6 = iVar6 - iVar7;
            *(int *)(lVar2 + 0x20bc) = iVar6;
            *(uint *)(lVar2 + 0x20b8) = iVar7 + *(int *)(lVar2 + 0x20b8) & 0x7fff;
            if (iVar5 < 0) {
              return 0xfffffffd;
            }
            if ((iVar5 == 1) && ((int)lVar4 == 0)) {
              return 0xfffffffb;
            }
            if (param_2 == 4) break;
            uVar9 = 0;
            if (iVar5 == 0) {
LAB_001305d5:
              if (iVar6 == 0) {
                return 1;
              }
              return uVar9;
            }
            if ((((int)param_1[1] == 0) || ((int)param_1[4] == 0)) || (iVar6 != 0)) {
              return 0;
            }
          }
          if (iVar5 == 0) {
            uVar9 = 0xfffffffb;
            goto LAB_001305d5;
          }
        } while ((int)param_1[4] != 0);
      }
      else {
        local_48 = (ulong)*(uint *)(param_1 + 1);
        local_40[0] = (ulong)*(uint *)(param_1 + 4);
        iVar5 = sub_12ed1b(lVar2,*param_1,&local_48,param_1[3],param_1[3],local_40,bVar10 | 4,
                             param_5);
        *(int *)(lVar2 + 0xa0cc) = iVar5;
        *(int *)(param_1 + 1) = (int)param_1[1] - (int)local_48;
        uVar9 = *(uint *)(lVar2 + 0x1c);
        *param_1 = *param_1 + (local_48 & 0xffffffff);
        param_1[2] = param_1[2] + (local_48 & 0xffffffff);
        *(int *)(param_1 + 4) = (int)param_1[4] - (int)local_40[0];
        param_1[3] = param_1[3] + (local_40[0] & 0xffffffff);
        param_1[5] = param_1[5] + (local_40[0] & 0xffffffff);
        param_1[0xc] = (ulong)uVar9;
        if (iVar5 < 0) {
          return 0xfffffffd;
        }
        if (iVar5 == 0) {
          return 1;
        }
        *(undefined4 *)(lVar2 + 0xa0cc) = 0xffffffff;
      }
      return 0xfffffffb;
    }
  }
  return 0xfffffffe;
}

