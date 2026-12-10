/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11815a
 * address:    0x11815a
 * size:       100 bytes, 33 instructions, 8 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11815a @ 0011815a
// undefined sub_11815a()


undefined1  [16] sub_11815a(void)

{
  long lVar1;
  undefined8 uVar2;
  undefined1 *in_RCX;
  undefined8 in_R8;
  undefined1 auVar3 [16];
  
  lVar1 = sub_11810b();
  uVar2 = 0;
  if (lVar1 == 0) goto LAB_001181ba;
  uVar2 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._56_8_)
                    (lVar1,s_InitIcon_001888e8 + 6);
  if ((int)uVar2 == 0) {
LAB_00118188:
    *in_RCX = 1;
  }
  else {
    uVar2 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._56_8_)(lVar1,&DAT_001852c4);
    if ((int)uVar2 == 0) goto LAB_00118188;
    uVar2 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._56_8_)
                      (lVar1,s__user_data_cache0001_00187cb5 + 0x13);
    if ((int)uVar2 == 0) goto LAB_00118188;
    *in_RCX = 0;
  }
  uVar2 = CONCAT71((int7)((ulong)uVar2 >> 8),1);
LAB_001181ba:
  auVar3._8_8_ = in_R8;
  auVar3._0_8_ = uVar2;
  return auVar3;
}

