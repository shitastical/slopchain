/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_130f78
 * address:    0x130f78
 * size:       705 bytes, 192 instructions, 29 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_130f78 @ 00130f78
// undefined sub_130f78()


undefined8 sub_130f78(long param_1,uint param_2,long param_3,uint *param_4,undefined4 *param_5)

{
  ushort uVar1;
  long lVar2;
  ulong uVar3;
  ulong uVar4;
  uint uVar5;
  undefined8 uVar6;
  ulong uVar7;
  short *psVar8;
  short *psVar9;
  uint uVar10;
  uint uVar11;
  ulong uVar12;
  uint local_5c;
  uint local_58;
  int local_54;
  uint local_50;
  int local_4c;
  int local_48;
  undefined4 local_3c;
  
  if (param_5 != (undefined4 *)0x0) {
    *param_5 = 0;
  }
  if ((param_3 == 0) || (param_4 == (uint *)0x0)) {
    uVar6 = 0;
    if (param_1 != 0) {
      *(undefined4 *)(param_1 + 0x1c) = 0x18;
    }
  }
  else {
    lVar2 = *(long *)(param_1 + 0x68);
    *param_4 = param_2;
    *(ulong *)(param_4 + 2) = (ulong)*(uint *)(*(long *)(lVar2 + 0x20) + (ulong)param_2 * 4);
    *(undefined2 *)(param_4 + 4) = *(undefined2 *)(param_3 + 4);
    *(undefined2 *)((long)param_4 + 0x12) = *(undefined2 *)(param_3 + 6);
    *(undefined2 *)(param_4 + 5) = *(undefined2 *)(param_3 + 8);
    *(undefined2 *)((long)param_4 + 0x16) = *(undefined2 *)(param_3 + 10);
    uVar1 = *(ushort *)(param_3 + 0xe);
    uVar5 = (uint)*(ushort *)(param_3 + 0xc);
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_5c,0,0x24);
    local_48 = ((int)(uint)uVar1 >> 9) + 0x50;
    local_54 = (int)uVar5 >> 0xb;
    local_50 = uVar1 & 0x1f;
    local_58 = (int)uVar5 >> 5 & 0x3f;
    local_4c = ((int)(uint)uVar1 >> 5 & 0xfU) - 1;
    local_5c = uVar5 * 2 & 0x3e;
    local_3c = 0xffffffff;
    uVar6 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._3_8_)(&local_5c);
    *(undefined8 *)(param_4 + 0x114) = uVar6;
    param_4[6] = *(uint *)(param_3 + 0x10);
    *(ulong *)(param_4 + 8) = (ulong)*(uint *)(param_3 + 0x14);
    *(ulong *)(param_4 + 10) = (ulong)*(uint *)(param_3 + 0x18);
    *(undefined2 *)(param_4 + 0xc) = *(undefined2 *)(param_3 + 0x24);
    param_4[0xd] = *(uint *)(param_3 + 0x26);
    *(ulong *)(param_4 + 0xe) = (ulong)*(uint *)(param_3 + 0x2a);
    uVar12 = (ulong)*(ushort *)(param_3 + 0x1c);
    if (0x1ff < *(ushort *)(param_3 + 0x1c)) {
      uVar12 = 0x1ff;
    }
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
              (param_4 + 0x14,param_3 + 0x2e,uVar12);
    *(undefined1 *)((long)param_4 + uVar12 + 0x50) = 0;
    uVar12 = (ulong)*(ushort *)(param_3 + 0x20);
    if (0x1ff < *(ushort *)(param_3 + 0x20)) {
      uVar12 = 0x1ff;
    }
    param_4[0x10] = (uint)uVar12;
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
              (param_4 + 0x94,
               (ulong)*(ushort *)(param_3 + 0x1c) + 0x2e + (ulong)*(ushort *)(param_3 + 0x1e) +
               param_3,uVar12);
    *(undefined1 *)((long)param_4 + uVar12 + 0x250) = 0;
    uVar5 = sub_130f27(param_1,param_2);
    param_4[0x11] = uVar5;
    uVar5 = sub_130e81();
    param_4[0x12] = uVar5;
    uVar5 = sub_130ebd();
    uVar12 = *(ulong *)(param_4 + 8);
    uVar3 = *(ulong *)(param_4 + 10);
    param_4[0x13] = uVar5;
    uVar4 = *(ulong *)(param_4 + 0xe);
    uVar7 = uVar3;
    if (uVar3 <= uVar12) {
      uVar7 = uVar12;
    }
    if (uVar7 < uVar4) {
      uVar7 = uVar4;
    }
    if ((uVar7 == 0xffffffff) &&
       (uVar5 = (uint)*(ushort *)(param_3 + 0x1e), *(ushort *)(param_3 + 0x1e) != 0)) {
      psVar9 = (short *)(param_3 + 0x2e + (ulong)*(ushort *)(param_3 + 0x1c));
      do {
        if (uVar5 < 4) {
LAB_00131183:
          *(undefined4 *)(param_1 + 0x1c) = 9;
          return 0;
        }
        uVar10 = (uint)(ushort)psVar9[1];
        uVar11 = (ushort)psVar9[1] + 4;
        if (uVar5 < uVar11) goto LAB_00131183;
        if (*psVar9 == 1) {
          if (param_5 != (undefined4 *)0x0) {
            *param_5 = 1;
          }
          if (uVar3 == 0xffffffff) {
            if (uVar10 < 8) goto LAB_00131183;
            uVar10 = uVar10 - 8;
            psVar8 = psVar9 + 6;
            *(undefined8 *)(param_4 + 10) = *(undefined8 *)(psVar9 + 2);
          }
          else {
            psVar8 = psVar9 + 2;
          }
          if (uVar12 == 0xffffffff) {
            if (uVar10 < 8) goto LAB_00131183;
            uVar6 = *(undefined8 *)psVar8;
            uVar10 = uVar10 - 8;
            psVar8 = psVar8 + 4;
            *(undefined8 *)(param_4 + 8) = uVar6;
          }
          if (uVar4 == 0xffffffff) {
            if (uVar10 < 8) goto LAB_00131183;
            *(undefined8 *)(param_4 + 0xe) = *(undefined8 *)psVar8;
          }
          break;
        }
        psVar9 = (short *)((long)psVar9 + (ulong)uVar11);
        uVar5 = uVar5 + (-4 - uVar10);
      } while (uVar5 != 0);
    }
    uVar6 = 1;
  }
  return uVar6;
}

