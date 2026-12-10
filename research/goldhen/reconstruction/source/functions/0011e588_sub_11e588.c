/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11e588
 * address:    0x11e588
 * size:       26 bytes, 11 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11e588 @ 0011e588
// undefined sub_11e588()


undefined8
sub_11e588(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
            undefined8 param_5)

{
  undefined8 uVar1;
  undefined1 auVar2 [16];
  
  auVar2 = overlay_sub_11e562();
  if (auVar2._0_8_ != 0) {
    uVar1 = shellui_sub_11e56c(auVar2._0_8_,param_2,auVar2._8_8_,param_5);
    return uVar1;
  }
  return 0;
}

