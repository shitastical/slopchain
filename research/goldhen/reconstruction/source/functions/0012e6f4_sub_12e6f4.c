/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12e6f4
 * address:    0x12e6f4
 * size:       126 bytes, 38 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12e6f4 @ 0012e6f4
// undefined sub_12e6f4()


undefined8
sub_12e6f4(undefined8 param_1,undefined8 param_2,undefined8 *param_3,undefined4 param_4)

{
  int iVar1;
  undefined8 local_48 [2];
  undefined8 local_38;
  undefined4 local_30;
  
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_48,0,0x20);
  if (param_3 != (undefined8 *)0x0) {
    *param_3 = 0;
    local_30 = 1;
    iVar1 = sub_12e654(param_1,param_2,sub_12b847,local_48,param_4);
    if (iVar1 != 0) {
      *param_3 = local_48[0];
      return local_38;
    }
  }
  return 0;
}

