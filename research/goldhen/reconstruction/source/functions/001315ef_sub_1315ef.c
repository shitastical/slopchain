/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1315ef
 * address:    0x1315ef
 * size:       645 bytes, 167 instructions, 35 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1315ef @ 001315ef
// undefined sub_1315ef()


ulong sub_1315ef(long *param_1,long param_2,ulong param_3)

{
  undefined8 uVar1;
  undefined4 uVar2;
  ulong uVar3;
  long lVar4;
  ulong uVar5;
  long lVar6;
  long local_48;
  long local_40 [2];
  
  uVar5 = 0;
  if ((param_1 != (long *)0x0) && (lVar6 = *param_1, lVar6 != 0)) {
    if ((*(long *)(lVar6 + 0x68) == 0) || (param_2 == 0)) {
      uVar5 = 0;
    }
    else if (((*(byte *)((long)param_1 + 9) & 4) == 0) && (*(short *)((long)param_1 + 0x56) != 0)) {
      uVar5 = 0;
      while( true ) {
        uVar3 = (ulong)((uint)param_1[6] & 0x7fff);
        local_40[0] = 0x8000 - uVar3;
        lVar6 = param_1[0x94] + uVar3;
        if (param_1[0x95] == 0) break;
LAB_001317d3:
        uVar3 = param_1[0x95];
        if (uVar3 != 0) {
          if (param_3 - uVar5 <= uVar3) {
            uVar3 = param_3 - uVar5;
          }
          (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(param_2 + uVar5,lVar6,uVar3)
          ;
          uVar2 = sub_12d66b((int)param_1[0x4ad],lVar6,uVar3);
          param_1[0x95] = param_1[0x95] - uVar3;
          *(undefined4 *)(param_1 + 0x4ad) = uVar2;
          lVar6 = param_1[6];
          param_1[6] = lVar6 + uVar3;
          if ((ulong)param_1[0xd] < lVar6 + uVar3) {
            if (*param_1 != 0) {
              *(undefined4 *)(*param_1 + 0x1c) = 0xb;
            }
            goto LAB_0013175a;
          }
          uVar5 = uVar5 + uVar3;
        }
        if (param_3 <= uVar5) {
          return uVar5;
        }
        if (1 < *(int *)((long)param_1 + 0xc) - 1U) {
          return uVar5;
        }
      }
      if ((param_1[4] != 0) || (lVar4 = *param_1, *(long *)(*(long *)(lVar4 + 0x68) + 0x80) != 0)) {
LAB_00131776:
        local_48 = param_1[4];
        uVar2 = sub_12ed1b(param_1 + 0x96,param_1[3] + param_1[0x93],&local_48,param_1[0x94],lVar6
                             ,local_40,(param_1[5] != 0) * '\x02',local_48);
        *(undefined4 *)((long)param_1 + 0xc) = uVar2;
        param_1[4] = param_1[4] - local_48;
        param_1[3] = param_1[3] + local_48;
        param_1[0x95] = local_40[0];
        goto LAB_001317d3;
      }
      uVar1 = *(undefined8 *)(lVar4 + 0x60);
      uVar3 = param_1[5];
      if ((ulong)param_1[2] < (ulong)param_1[5]) {
        uVar3 = param_1[2];
      }
      param_1[4] = uVar3;
      lVar4 = (**(code **)(lVar4 + 0x48))(uVar1,param_1[7],param_1[0x93]);
      if (lVar4 == param_1[4]) {
        param_1[7] = param_1[7] + lVar4;
        param_1[3] = 0;
        param_1[5] = param_1[5] - lVar4;
        goto LAB_00131776;
      }
      if (*param_1 != 0) {
        *(undefined4 *)(*param_1 + 0x1c) = 0x14;
      }
LAB_0013175a:
      *(undefined4 *)((long)param_1 + 0xc) = 0xffffffff;
    }
    else {
      uVar5 = param_1[5];
      if (param_3 <= (ulong)param_1[5]) {
        uVar5 = param_3;
      }
      if (*(long *)(*(long *)(lVar6 + 0x68) + 0x80) == 0) {
        uVar3 = (**(code **)(lVar6 + 0x48))(*(undefined8 *)(lVar6 + 0x60),param_1[7],param_2,uVar5);
        if (uVar3 != uVar5) {
          if (*param_1 != 0) {
            *(undefined4 *)(*param_1 + 0x1c) = 0x14;
          }
          *(undefined4 *)((long)param_1 + 0xc) = 0xffffffff;
          uVar5 = 0;
        }
      }
      else {
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(param_2,param_1[0x93],uVar5);
        param_1[0x93] = param_1[0x93] + uVar5;
      }
      if ((*(byte *)((long)param_1 + 9) & 4) == 0) {
        uVar2 = sub_12d66b((int)param_1[0x4ad],param_2,uVar5);
        *(undefined4 *)(param_1 + 0x4ad) = uVar2;
      }
      param_1[7] = param_1[7] + uVar5;
      param_1[6] = param_1[6] + uVar5;
      param_1[5] = param_1[5] - uVar5;
    }
  }
  return uVar5;
}

