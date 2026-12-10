/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_sub_129a78
 * address:    0x129a78
 * size:       28 bytes, 9 instructions, 3 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   cheat
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_sub_129a78 @ 00129a78
// undefined cheat_sub_129a78()


undefined8 cheat_sub_129a78(long param_1,ulong param_2)

{
  ulong uVar1;
  undefined8 uVar2;
  
  uVar1 = cheat_sub_129a61();
  uVar2 = 0;
  if (param_2 < uVar1) {
    uVar2 = *(undefined8 *)(*(long *)(param_1 + 0x18) + param_2 * 8);
  }
  return uVar2;
}

