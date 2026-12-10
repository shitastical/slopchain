/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11f562
 * address:    0x11f562
 * size:       89 bytes, 34 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11f562 @ 0011f562
// undefined sub_11f562()


undefined8
sub_11f562(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
            undefined8 param_5,undefined4 param_6,long param_7,undefined8 param_8,undefined8 param_9
            )

{
  long lVar1;
  undefined8 uVar2;
  undefined8 in_R10;
  
  lVar1 = sub_11e806(param_2,param_3,param_4,param_5,param_6);
  if (lVar1 != 0) {
    uVar2 = rel_11f4d8(param_1,lVar1 + param_7,param_8,param_9,in_R10);
    return uVar2;
  }
  return in_R10;
}

