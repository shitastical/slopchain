/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_192df3
 * address:    0x192df3
 * size:       12 bytes, 2 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_192df3 @ 00192df3
// undefined sub_192df3()


undefined1  [16] sub_192df3(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  undefined4 *puVar1;
  bool in_CF;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  
  syscall();
  if (in_CF) {
    puVar1 = (undefined4 *)(*(code *)0x884402c08348094b)();
    *puVar1 = 0x1dd;
    auVar3._8_8_ = 0xffffffffffffffff;
    auVar3._0_8_ = 0xffffffffffffffff;
    return auVar3;
  }
  auVar2._8_8_ = param_3;
  auVar2._0_8_ = 0x1dd;
  return auVar2;
}

