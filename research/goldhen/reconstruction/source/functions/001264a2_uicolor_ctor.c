/*
 * GoldHEN 2.4b18.14 reconstruction -- uicolor_ctor
 * address:    0x1264a2
 * size:       163 bytes, 40 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   UIColor | .ctor
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// uicolor_ctor @ 001264a2
// undefined uicolor_ctor()


long uicolor_ctor(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined8 uVar1;
  undefined8 uVar2;
  long lVar3;
  code *pcVar4;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a960,s_UIColor_00188a22);
  uVar2 = shellui_sub_11e56c(uVar1);
  lVar3 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._9_8_)(uVar2);
  pcVar4 = (code *)overlay_sub_11e7be(DAT_0018a9b0,uVar1,s__ctor_001853f1,4);
  if (pcVar4 != (code *)0x0) {
    if (lVar3 == 0) {
      (*pcVar4)();
    }
    else {
      (*pcVar4)(param_1,param_2,param_3,param_4,lVar3);
    }
  }
  return lVar3;
}

