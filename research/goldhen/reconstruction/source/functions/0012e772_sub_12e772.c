/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12e772
 * address:    0x12e772
 * size:       121 bytes, 39 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12e772 @ 0012e772
// undefined sub_12e772()


undefined8
sub_12e772(long param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
            undefined4 param_5)

{
  int iVar1;
  undefined8 local_48;
  undefined8 local_40;
  long local_38;
  
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_48,0,0x20);
  if ((param_1 == 0) ||
     (local_40 = param_2, local_38 = param_1,
     iVar1 = sub_12e654(param_3,param_4,sub_12b847,&local_48,param_5), iVar1 == 0)) {
    local_48 = 0;
  }
  return local_48;
}

