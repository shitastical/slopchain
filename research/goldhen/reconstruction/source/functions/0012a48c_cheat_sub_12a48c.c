/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_sub_12a48c
 * address:    0x12a48c
 * size:       34 bytes, 13 instructions, 3 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   cheat
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_sub_12a48c @ 0012a48c
// undefined cheat_sub_12a48c()


undefined8
cheat_sub_12a48c(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
            undefined8 param_5)

{
  undefined8 uVar1;
  undefined1 auVar2 [16];
  
  auVar2 = sub_129aea(param_1,param_2,0);
  if (auVar2._0_8_ != 0) {
    uVar1 = sub_12a2e6(*(undefined8 *)(auVar2._0_8_ + 8),param_2,auVar2._8_8_,param_5);
    return uVar1;
  }
  return 0;
}

