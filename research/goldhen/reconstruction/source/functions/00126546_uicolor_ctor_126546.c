/*
 * GoldHEN 2.4b18.14 reconstruction -- uicolor_ctor_126546
 * address:    0x126546
 * size:       153 bytes, 38 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   UIColor | .ctor
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// uicolor_ctor_126546 @ 00126546
// undefined uicolor_ctor_126546()


long uicolor_ctor_126546(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined8 uVar1;
  undefined8 uVar2;
  long lVar3;
  code *pcVar4;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a960,s_UIColor_00188a22);
  uVar2 = shellui_sub_11e56c(uVar1);
  lVar3 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._9_8_)(uVar2);
  pcVar4 = (code *)overlay_sub_11e7be(DAT_0018a9b0,uVar1,s__ctor_001853f1,3);
  if (pcVar4 != (code *)0x0) {
    if (lVar3 == 0) {
      (*pcVar4)();
    }
    else {
      (*pcVar4)(param_1,param_2,param_3,lVar3);
    }
  }
  return lVar3;
}

