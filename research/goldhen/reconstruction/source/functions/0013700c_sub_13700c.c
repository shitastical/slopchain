/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_13700c
 * address:    0x13700c
 * size:       162 bytes, 47 instructions, 12 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_13700c @ 0013700c
// undefined sub_13700c()


undefined1  [16] sub_13700c(long param_1,long param_2,long param_3,undefined8 param_4)

{
  undefined4 uVar1;
  uint uVar2;
  long lVar3;
  undefined8 uVar4;
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  
  uVar4 = 0xffffffff;
  if (param_1 == 0) {
LAB_001370ad:
    auVar6._8_8_ = param_3;
    auVar6._0_8_ = uVar4;
    return auVar6;
  }
  if (param_2 == 0) {
    uVar4 = 0;
    goto LAB_001370ad;
  }
  if (param_3 != 0) {
    *(long *)(param_1 + 0x88) = *(long *)(param_1 + 0x88) + param_3;
    uVar1 = sub_12d66b(*(undefined4 *)(param_1 + 0x98));
    *(undefined4 *)(param_1 + 0x98) = uVar1;
    if ((*(byte *)(param_1 + 0x70) & 0xf) == 0) {
      lVar3 = (**(code **)(param_1 + 0x50))
                        (*(undefined8 *)(param_1 + 0x60),*(undefined8 *)(param_1 + 0xa0),param_2,
                         param_3);
      uVar4 = 0xfffffff8;
      if (param_3 != lVar3) goto LAB_001370a6;
      *(long *)(param_1 + 0xa0) = *(long *)(param_1 + 0xa0) + param_3;
      *(long *)(param_1 + 0x90) = *(long *)(param_1 + 0x90) + param_3;
    }
    else {
      uVar2 = sub_12e454(param_1 + 0xf0,param_2,param_3,0);
      if (1 < uVar2) {
        uVar4 = 0xfffffff4;
        goto LAB_001370a6;
      }
    }
  }
  uVar4 = 0;
LAB_001370a6:
  auVar5._8_8_ = param_4;
  auVar5._0_8_ = uVar4;
  return auVar5;
}

