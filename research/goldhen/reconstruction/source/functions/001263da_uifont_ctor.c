/*
 * GoldHEN 2.4b18.14 reconstruction -- uifont_ctor
 * address:    0x1263da
 * size:       199 bytes, 64 instructions, 9 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('UIFont' is referenced only from this function)
 * evidence:   UIFont | .ctor
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// uifont_ctor @ 001263da
// undefined uifont_ctor()


undefined1  [16]
uifont_ctor(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined8 param_4,
            ulong param_5)

{
  long lVar1;
  undefined8 uVar2;
  long lVar3;
  code *pcVar4;
  undefined1 auVar5 [16];
  
  uVar2 = DAT_0018a958;
  if (DAT_0018a968 < 0x673) {
    uVar2 = DAT_0018a960;
  }
  lVar1 = overlay_sub_11e562(DAT_0018a9b0,uVar2,s_UIFont_00188a1b);
  if (lVar1 != 0) {
    uVar2 = shellui_sub_11e56c(lVar1);
    lVar3 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._9_8_)(uVar2);
    pcVar4 = (code *)overlay_sub_11e7be(DAT_0018a9c0,lVar1,s__ctor_001853f1,3);
    if (pcVar4 != (code *)0x0) {
      if (lVar3 == 0) {
        (*pcVar4)(param_1,param_2,param_3);
      }
      else {
        (*pcVar4)(lVar3,param_1,param_2,param_3);
      }
    }
                    /* WARNING: Could not recover jumptable at 0x0012648d. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    auVar5 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._9_8_)(uVar2);
    return auVar5;
  }
  auVar5._8_8_ = 0;
  auVar5._0_8_ = param_5;
  return auVar5 << 0x40;
}

