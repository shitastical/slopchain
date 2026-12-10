/*
 * GoldHEN 2.4b18.14 reconstruction -- rel_11f4d8
 * address:    0x11f4d8
 * size:       137 bytes, 49 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   .data.rel.ro.local
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// rel_11f4d8 @ 0011f4d8
// undefined rel_11f4d8()


undefined8
rel_11f4d8(undefined8 *param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
            undefined8 param_5,undefined8 param_6)

{
  int iVar1;
  undefined8 uVar2;
  
  *param_1 = param_2;
  param_1[2] = param_4;
  (*(code *)s__data_rel_ro_local_0018a8f8._8_8_)(param_2,param_4,7);
  iVar1 = (*(code *)s__data_rel_ro_local_0018a8f8._0_8_)
                    (0,param_4,7,0x1002,0xffffffff,0,param_1 + 1,param_6);
  if (-1 < iVar1) {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(param_1[1],param_3,param_4);
                    /* WARNING: Could not recover jumptable at 0x0011f553. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    uVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                      (param_2,param_3,param_4,param_5);
    return uVar2;
  }
  return param_5;
}

