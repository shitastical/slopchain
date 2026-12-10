/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12d402
 * address:    0x12d402
 * size:       328 bytes, 100 instructions, 28 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12d402 @ 0012d402
// undefined sub_12d402()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] sub_12d402(long *param_1,long *param_2,long param_3,undefined8 param_4)

{
  ulong uVar1;
  long lVar2;
  undefined8 uVar3;
  long lVar4;
  long lVar5;
  long *plVar6;
  long *plVar7;
  long lVar8;
  undefined1 auVar9 [16];
  
  lVar2 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)(param_3,8);
  uVar3 = 0xffffffeb;
  if (lVar2 != 0) {
    plVar6 = param_2;
    for (lVar8 = 0; lVar8 != param_3; lVar8 = lVar8 + 1) {
      uVar1 = plVar6[2];
      *(ulong *)(lVar2 + lVar8 * 8) = uVar1;
      lVar4 = lVar8;
      do {
        lVar5 = lVar4;
        lVar4 = lVar5 + -1;
        if (lVar4 == -1) {
          lVar5 = 0;
          break;
        }
      } while (uVar1 <= *(ulong *)(lVar2 + lVar4 * 8));
      lVar4 = lVar8;
      if (lVar8 != lVar5) {
        for (; lVar5 < lVar4; lVar4 = lVar4 + -1) {
          *(undefined8 *)(lVar2 + lVar4 * 8) = *(undefined8 *)(lVar2 + -8 + lVar4 * 8);
        }
        *(ulong *)(lVar2 + lVar5 * 8) = uVar1;
        plVar7 = param_2;
        for (lVar4 = 0; lVar8 != lVar4; lVar4 = lVar4 + 1) {
          if (lVar5 <= *plVar7) {
            *plVar7 = *plVar7 + 1;
          }
          plVar7 = plVar7 + 4;
        }
        param_2[lVar5 * 4] = lVar8;
      }
      *plVar6 = lVar5;
      plVar6 = plVar6 + 4;
    }
    lVar8 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)(lVar8,8);
    lVar4 = 0;
    if (lVar8 == 0) {
      (*ram0x0018a690)(lVar2);
      uVar3 = 0xffffffeb;
    }
    else {
      for (; lVar4 < param_3 + -1; lVar4 = lVar4 + 1) {
        *(long *)(lVar8 + lVar4 * 8) =
             *(long *)(lVar2 + 8 + lVar4 * 8) - *(long *)(lVar2 + lVar4 * 8);
      }
      *(long *)(lVar8 + -8 + param_3 * 8) = *param_1 - *(long *)(lVar2 + -8 + param_3 * 8);
      for (lVar4 = 0; param_3 << 5 != lVar4; lVar4 = lVar4 + 0x20) {
        *(undefined8 *)((long)param_2 + lVar4 + 0x18) =
             *(undefined8 *)(lVar8 + *(long *)((long)param_2 + lVar4) * 8);
      }
      (*ram0x0018a690)();
      (*ram0x0018a690)(lVar2);
      uVar3 = 0;
    }
  }
  auVar9._8_8_ = param_4;
  auVar9._0_8_ = uVar3;
  return auVar9;
}

