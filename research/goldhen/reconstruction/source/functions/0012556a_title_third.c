/*
 * GoldHEN 2.4b18.14 reconstruction -- title_third
 * address:    0x12556a
 * size:       240 bytes, 63 instructions, 6 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('ThirdTitle' is referenced only from this function)
 * evidence:   %s - %s v%s [%s] | SecondTitle | ThirdTitle
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// title_third @ 0012556a
// undefined title_third()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 title_third(undefined8 param_1,undefined8 param_2)

{
  char cVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  char *pcVar4;
  long local_230;
  undefined1 local_228 [520];
  
  cVar1 = DAT_0018aa9d;
  local_230 = 0;
  uVar2 = (**(code **)(DAT_0018ab10 + 8))();
  if (cVar1 != '\0') {
    uVar3 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(param_2);
    sub_11b473(uVar3,0,&local_230);
    uVar3 = (*ram0x0018a690)(0);
    if (local_230 != 0) {
      (*ram0x0018a668)(local_228,0x200,s__s____s_v_s___s__0018520c,local_230 + 0x3a,local_230,
                       local_230 + 0xce,local_230 + 0xba,uVar3);
      uVar3 = overlay_sub_11e5a2(local_228);
      overlay_sub_138534(uVar2,s_SecondTitle_00188771,uVar3);
    }
  }
  if (DAT_0018aa9e != '\0') {
    pcVar4 = s_ThirdTitle_00188766;
    if (cVar1 == '\0') {
      pcVar4 = s_SecondTitle_00188771;
    }
    overlay_sub_138534(uVar2,pcVar4,param_2);
  }
  (*ram0x0018a690)(local_230);
  return uVar2;
}

