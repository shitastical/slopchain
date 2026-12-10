/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12c172
 * address:    0x12c172
 * size:       1048 bytes, 256 instructions, 37 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12c172 @ 0012c172
// undefined sub_12c172()


undefined8
sub_12c172(long param_1,undefined8 param_2,ushort param_3,undefined8 param_4,ushort param_5,
            undefined8 param_6,ushort param_7,ulong param_8,ulong param_9,undefined4 param_10,
            short param_11,undefined2 param_12,undefined2 param_13,undefined2 param_14,
            ulong param_15,undefined4 param_16,undefined8 param_17,uint param_18)

{
  long *plVar1;
  ulong uVar2;
  long lVar3;
  short sVar4;
  int iVar5;
  ulong uVar6;
  ulong uVar7;
  ulong uVar8;
  ulong uVar9;
  ulong uVar10;
  undefined4 local_c0;
  undefined4 local_6c;
  undefined4 local_66;
  byte local_60;
  undefined1 local_5f;
  undefined2 local_5e;
  short local_5c;
  undefined2 local_5a;
  undefined2 local_58;
  undefined4 local_56;
  undefined4 local_52;
  undefined4 local_4e;
  ushort local_4a;
  short local_48;
  ushort local_46;
  undefined4 local_40;
  undefined4 local_3c;
  
  plVar1 = *(long **)(param_1 + 0x68);
  uVar2 = plVar1[1];
  local_c0 = (undefined4)uVar2;
  local_6c = local_c0;
  if ((*(int *)((long)plVar1 + 100) == 0) && (0xffffffff < param_15)) {
    *(undefined4 *)(param_1 + 0x1c) = 3;
  }
  else {
    uVar8 = (ulong)param_18;
    uVar7 = (ulong)param_7;
    uVar9 = (ulong)param_5;
    uVar10 = (ulong)param_3;
    if (uVar8 + 0x2e + uVar7 + uVar9 + uVar10 + uVar2 < 0xffffffff) {
      sVar4 = param_5 + (short)param_18;
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_66,0,0x2e);
      local_66 = 0x2014b50;
      local_5f = 0;
      local_5c = param_11;
      local_60 = -(param_11 != 0) & 0x14;
      local_5e = param_12;
      local_5a = param_13;
      local_56 = param_10;
      local_58 = param_14;
      uVar6 = 0xffffffff;
      if (param_9 < 0x100000000) {
        uVar6 = param_9;
      }
      local_52 = (undefined4)uVar6;
      uVar6 = 0xffffffff;
      if (param_8 < 0x100000000) {
        uVar6 = param_8;
      }
      local_40 = param_16;
      local_4e = (undefined4)uVar6;
      local_3c = 0xffffffff;
      if (param_15 < 0x100000000) {
        local_3c = (int)param_15;
      }
      lVar3 = plVar1[1];
      uVar6 = lVar3 + 0x2e;
      local_4a = param_3;
      local_48 = sVar4;
      local_46 = param_7;
      if ((uVar6 <= (ulong)plVar1[2]) || (iVar5 = sub_12b8c7(param_1,plVar1,uVar6,1), iVar5 != 0))
      {
        plVar1[1] = uVar6;
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                  ((ulong)*(uint *)(plVar1 + 3) * lVar3 + *plVar1,&local_66,
                   (ulong)*(uint *)(plVar1 + 3) * 0x2e);
        lVar3 = plVar1[1];
        uVar6 = uVar10 + lVar3;
        if ((uVar6 <= (ulong)plVar1[2]) ||
           (iVar5 = sub_12b8c7(param_1,plVar1,uVar6,1), iVar5 != 0)) {
          plVar1[1] = uVar6;
          if (uVar10 != 0) {
            (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                      (lVar3 * (ulong)*(uint *)(plVar1 + 3) + *plVar1,param_2,
                       uVar10 * *(uint *)(plVar1 + 3));
          }
          lVar3 = plVar1[1];
          uVar10 = uVar9 + lVar3;
          if ((uVar10 <= (ulong)plVar1[2]) ||
             (iVar5 = sub_12b8c7(param_1,plVar1,uVar10,1), iVar5 != 0)) {
            plVar1[1] = uVar10;
            if (uVar9 != 0) {
              (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                        (lVar3 * (ulong)*(uint *)(plVar1 + 3) + *plVar1,param_4,
                         uVar9 * *(uint *)(plVar1 + 3));
            }
            lVar3 = plVar1[1];
            uVar9 = uVar8 + lVar3;
            if ((uVar9 <= (ulong)plVar1[2]) ||
               (iVar5 = sub_12b8c7(param_1,plVar1,uVar9,1), iVar5 != 0)) {
              plVar1[1] = uVar9;
              if (uVar8 != 0) {
                (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                          (lVar3 * (ulong)*(uint *)(plVar1 + 3) + *plVar1,param_17,
                           uVar8 * *(uint *)(plVar1 + 3));
              }
              lVar3 = plVar1[1];
              uVar8 = uVar7 + lVar3;
              if ((uVar8 <= (ulong)plVar1[2]) ||
                 (iVar5 = sub_12b8c7(param_1,plVar1,uVar8,1), iVar5 != 0)) {
                plVar1[1] = uVar8;
                if (uVar7 != 0) {
                  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                            (lVar3 * (ulong)*(uint *)(plVar1 + 3) + *plVar1,param_6,
                             uVar7 * *(uint *)(plVar1 + 3));
                }
                lVar3 = plVar1[5];
                uVar7 = lVar3 + 1;
                if ((uVar7 <= (ulong)plVar1[6]) ||
                   (iVar5 = sub_12b8c7(param_1,plVar1 + 4,uVar7,1), iVar5 != 0)) {
                  plVar1[5] = uVar7;
                  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                            (lVar3 * (ulong)*(uint *)(plVar1 + 7) + plVar1[4],&local_6c);
                  return 1;
                }
              }
            }
          }
        }
      }
      if ((uVar2 <= (ulong)plVar1[2]) || (iVar5 = sub_12b8c7(param_1,plVar1,uVar2,0), iVar5 != 0))
      {
        plVar1[1] = uVar2;
      }
      *(undefined4 *)(param_1 + 0x1c) = 0x10;
    }
    else {
      *(undefined4 *)(param_1 + 0x1c) = 0xf;
    }
  }
  return 0;
}

