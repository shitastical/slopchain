/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_135676
 * address:    0x135676
 * size:       552 bytes, 131 instructions, 30 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_135676 @ 00135676
// undefined sub_135676()


undefined8 * sub_135676(ulong *param_1,undefined4 param_2,uint param_3)

{
  long lVar1;
  ulong uVar2;
  int iVar3;
  undefined8 *puVar4;
  long lVar5;
  ulong uVar6;
  uint uVar7;
  int local_48 [6];
  ushort local_2e;
  ushort local_2c;
  
  if (param_1 == (ulong *)0x0) {
    return (undefined8 *)0x0;
  }
  if (param_1[0xd] == 0) {
    return (undefined8 *)0x0;
  }
  puVar4 = (undefined8 *)(*(code *)param_1[5])(param_1[8],1,0x2570);
  if (puVar4 == (undefined8 *)0x0) {
    *(undefined4 *)((long)param_1 + 0x1c) = 0x10;
    return (undefined8 *)0x0;
  }
  iVar3 = sub_134588(param_1,param_2,puVar4 + 8);
  if (iVar3 != 0) {
    if ((*(byte *)((long)puVar4 + 0x54) & 0x61) == 0) {
      uVar7 = param_3 & 0x400;
      if ((uVar7 == 0) && ((*(ushort *)((long)puVar4 + 0x56) & 0xfff7) != 0)) {
        *(undefined4 *)((long)param_1 + 0x1c) = 4;
      }
      else {
        *puVar4 = param_1;
        puVar4[0x93] = 0;
        puVar4[0x94] = 0;
        *(uint *)(puVar4 + 1) = param_3;
        uVar6 = param_1[0xc];
        *(undefined4 *)((long)puVar4 + 0xc) = 0;
        *(undefined4 *)(puVar4 + 0x4ad) = 0;
        puVar4[3] = 0;
        puVar4[6] = 0;
        puVar4[0x95] = 0;
        puVar4[7] = puVar4[0xf];
        lVar5 = (*(code *)param_1[9])(uVar6,puVar4[0xf],local_48,0x1e);
        if (lVar5 == 0x1e) {
          if (local_48[0] == 0x4034b50) {
            lVar5 = (ulong)(local_2e + 0x1e + (uint)local_2c) + puVar4[7];
            uVar6 = puVar4[0xc];
            puVar4[7] = lVar5;
            if (lVar5 + uVar6 <= *param_1) {
              lVar1 = *(long *)(param_1[0xd] + 0x80);
              if (lVar1 == 0) {
                if ((uVar7 == 0) && (*(short *)((long)puVar4 + 0x56) != 0)) {
                  uVar2 = param_1[8];
                  if (0x10000 < uVar6) {
                    uVar6 = 0x10000;
                  }
                  puVar4[2] = uVar6;
                  lVar5 = (*(code *)param_1[5])(uVar2,1);
                  puVar4[0x93] = lVar5;
                  if (lVar5 == 0) {
                    *(undefined4 *)((long)param_1 + 0x1c) = 0x10;
                    goto LAB_00135884;
                  }
                }
                else {
                  puVar4[2] = 0;
                }
                puVar4[4] = 0;
                uVar6 = puVar4[0xc];
              }
              else {
                puVar4[4] = uVar6;
                puVar4[0x93] = lVar1 + lVar5;
                puVar4[2] = uVar6;
              }
              puVar4[5] = uVar6;
              if (uVar7 != 0) {
                return puVar4;
              }
              if (*(short *)((long)puVar4 + 0x56) == 0) {
                return puVar4;
              }
              *(undefined4 *)(puVar4 + 0x96) = 0;
              lVar5 = (*(code *)param_1[5])(param_1[8],1,0x8000);
              puVar4[0x94] = lVar5;
              if (lVar5 != 0) {
                return puVar4;
              }
              lVar5 = puVar4[0x93];
              *(undefined4 *)((long)param_1 + 0x1c) = 0x10;
              if (lVar5 != 0) {
                (*(code *)param_1[6])(param_1[8]);
              }
              goto LAB_00135884;
            }
          }
          *(undefined4 *)((long)param_1 + 0x1c) = 9;
        }
        else {
          *(undefined4 *)((long)param_1 + 0x1c) = 0x14;
        }
      }
    }
    else {
      *(undefined4 *)((long)param_1 + 0x1c) = 5;
    }
  }
LAB_00135884:
  (*(code *)param_1[6])(param_1[8],puVar4);
  return (undefined8 *)0x0;
}

