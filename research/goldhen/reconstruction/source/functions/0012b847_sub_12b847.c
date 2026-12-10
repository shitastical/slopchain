/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12b847
 * address:    0x12b847
 * size:       128 bytes, 44 instructions, 8 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12b847 @ 0012b847
// undefined sub_12b847()


undefined8 sub_12b847(undefined8 param_1,int param_2,ulong *param_3)

{
  ulong uVar1;
  undefined8 uVar2;
  ulong uVar3;
  ulong uVar4;
  
  uVar3 = param_3[1];
  uVar4 = *param_3 + (long)param_2;
  if (uVar3 < uVar4) {
    if ((int)param_3[3] != 0) {
      do {
        uVar3 = uVar3 * 2;
        if (uVar3 < 0x80) {
          uVar3 = 0x80;
        }
      } while (uVar3 < uVar4);
      uVar1 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._19_8_)(param_3[2],uVar3);
      if (uVar1 != 0) {
        param_3[2] = uVar1;
        param_3[1] = uVar3;
        goto LAB_0012b8a3;
      }
    }
    uVar2 = 0;
  }
  else {
LAB_0012b8a3:
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
              (*param_3 + param_3[2],param_1,(long)param_2);
    *param_3 = uVar4;
    uVar2 = 1;
  }
  return uVar2;
}

