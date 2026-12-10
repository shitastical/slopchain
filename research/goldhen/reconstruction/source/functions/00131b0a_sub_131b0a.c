/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_131b0a
 * address:    0x131b0a
 * size:       108 bytes, 31 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_131b0a @ 00131b0a
// undefined sub_131b0a()


undefined1  [16] sub_131b0a(long param_1,undefined8 param_2,uint param_3,undefined8 param_4)

{
  undefined8 uVar1;
  undefined1 auVar2 [16];
  
  *(code **)(param_1 + 0x50) = sub_12bcfb;
  *(undefined8 *)(param_1 + 0x58) = 0;
  if ((param_3 >> 0xf & 1) != 0) {
    *(code **)(param_1 + 0x48) = sub_12ba68;
  }
  *(long *)(param_1 + 0x60) = param_1;
  uVar1 = sub_131933(param_1,0);
  if ((int)uVar1 != 0) {
    *(undefined8 *)(*(long *)(param_1 + 0x68) + 0x70) = param_2;
    uVar1 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._43_8_)(param_2);
    *(undefined8 *)(*(long *)(param_1 + 0x68) + 0x78) = uVar1;
    uVar1 = 1;
    *(undefined4 *)(param_1 + 0x18) = 5;
  }
  auVar2._8_8_ = param_4;
  auVar2._0_8_ = uVar1;
  return auVar2;
}

