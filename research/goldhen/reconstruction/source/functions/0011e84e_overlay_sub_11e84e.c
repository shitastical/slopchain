/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_11e84e
 * address:    0x11e84e
 * size:       60 bytes, 22 instructions, 6 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_11e84e @ 0011e84e
// undefined overlay_sub_11e84e()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16]
overlay_sub_11e84e(long param_1,undefined8 param_2,ulong param_3,undefined8 param_4,undefined8 param_5,
            ulong param_6)

{
  undefined1 auVar1 [16];
  long lVar2;
  undefined1 auVar3 [16];
  
  if (param_1 == 0) {
    auVar3._8_8_ = 0;
    auVar3._0_8_ = param_3;
    return auVar3 << 0x40;
  }
  lVar2 = (*ram0x0018a4a0)();
  if (lVar2 != 0) {
    lVar2 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._33_8_)(lVar2);
    if (lVar2 != 0) {
                    /* WARNING: Could not recover jumptable at 0x0011e87d. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      auVar3 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._17_8_)(lVar2,0,0,0,param_6);
      return auVar3;
    }
  }
  auVar1._8_8_ = 0;
  auVar1._0_8_ = param_6;
  return auVar1 << 0x40;
}

