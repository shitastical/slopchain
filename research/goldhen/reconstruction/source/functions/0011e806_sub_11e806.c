/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11e806
 * address:    0x11e806
 * size:       71 bytes, 23 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11e806 @ 0011e806
// undefined sub_11e806()


undefined8
sub_11e806(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
            undefined4 param_5)

{
  long lVar1;
  undefined8 uVar2;
  
  lVar1 = overlay_sub_11e562();
  if (lVar1 != 0) {
    uVar2 = overlay_sub_11e7be(param_1,lVar1,param_4,param_5);
    return uVar2;
  }
  return 0;
}

