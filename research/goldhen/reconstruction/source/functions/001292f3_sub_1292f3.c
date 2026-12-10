/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1292f3
 * address:    0x1292f3
 * size:       31 bytes, 12 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1292f3 @ 001292f3
// undefined sub_1292f3()


undefined1  [16] sub_1292f3(void)

{
  long lVar1;
  undefined8 uVar2;
  undefined8 in_RCX;
  undefined1 auVar3 [16];
  
  lVar1 = sub_1292ba();
  uVar2 = 0;
  if (lVar1 != 0) {
    if (*(int *)(lVar1 + 0x20) == 2) {
      uVar2 = *(undefined8 *)(lVar1 + 0x10);
    }
    else {
      uVar2 = 0;
    }
  }
  auVar3._8_8_ = in_RCX;
  auVar3._0_8_ = uVar2;
  return auVar3;
}

