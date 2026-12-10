/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_18c474
 * address:    0x18c474
 * size:       560 bytes, 143 instructions, 14 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_18c474 @ 0018c474
// undefined sub_18c474()


ulong sub_18c474(undefined8 param_1,undefined4 param_2,long param_3,int param_4,long param_5)

{
  int iVar1;
  undefined8 uVar2;
  long lVar3;
  ulong uVar4;
  ulong uVar5;
  ulong uVar6;
  ulong uVar7;
  long lVar8;
  ulong local_60;
  
  iVar1 = sub_18c83c(param_1,0x601,0x1ff);
  local_60 = 0;
  if (iVar1 != -1) {
    local_60 = (ulong)*(ushort *)(param_5 + 0x38) * 0x38 + 0x40;
    sub_18c830(iVar1,param_5,local_60);
    uVar2 = (*(code *)0xc621eb04ce83f301)(0x10000);
    if (0 < param_4) {
      lVar8 = param_3 + 0x68;
      do {
        uVar7 = *(ulong *)(lVar8 + -0x50);
        if (uVar7 != 0) {
          uVar6 = 0;
          do {
            while( true ) {
              uVar5 = 0x10000;
              if (uVar7 < 0x10001) {
                uVar5 = uVar7;
              }
              if (*(int *)(lVar8 + -0x48) != 0) break;
              (*(code *)0x6348f901080cb60f)(uVar2,0,0x10000);
              sub_18c8f0(param_2,uVar6 - *(long *)(lVar8 + -0x50),2);
              sub_18c824(param_2,uVar2,uVar5);
              sub_18c8f0(iVar1,*(long *)(lVar8 + -0x60) + uVar6,0);
              sub_18c830(iVar1,uVar2,uVar5);
              uVar4 = *(ulong *)(lVar8 + -0x60);
              if (*(ulong *)(lVar8 + -0x60) <= local_60) {
                uVar4 = local_60;
              }
              local_60 = uVar4 + uVar5;
LAB_0018c5b8:
              uVar6 = uVar6 + uVar5;
              uVar7 = uVar7 - uVar5;
              if (uVar7 == 0) goto LAB_0018c684;
            }
            lVar3 = sub_192df3(0,uVar5,1,0x80002,param_2,
                                 (long)*(int *)(lVar8 + -0x68) << 0x20 | uVar6);
            if (lVar3 == -1) goto LAB_0018c5b8;
            sub_18c8f0(iVar1,*(long *)(lVar8 + -0x60) + uVar6,0);
            sub_18c830(iVar1,lVar3,uVar5);
            sub_192dff();
            uVar4 = *(ulong *)(lVar8 + -0x60);
            if (*(ulong *)(lVar8 + -0x60) <= local_60) {
              uVar4 = local_60;
            }
            uVar6 = uVar6 + uVar5;
            local_60 = uVar4 + uVar5;
            uVar7 = uVar7 - uVar5;
          } while (uVar7 != 0);
        }
LAB_0018c684:
        lVar8 = lVar8 + 0x28;
      } while (lVar8 != param_3 + 0x90 + (ulong)(param_4 - 1) * 0x28);
    }
    (*(code *)0xd341c9894417740f)(uVar2);
    sub_18c848(iVar1);
  }
  return local_60;
}

