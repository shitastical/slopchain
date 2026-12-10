/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11ab06
 * address:    0x11ab06
 * size:       88 bytes, 32 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11ab06 @ 0011ab06
// undefined sub_11ab06()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] sub_11ab06(int param_1)

{
  ulong uVar1;
  undefined8 in_RAX;
  undefined1 auVar2 [16];
  
  auVar2._0_8_ = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(9);
  uVar1 = (long)param_1 % 0xe10;
  (*ram0x0018a668)(auVar2._0_8_,9,s__02d__02d__02d_00185920,(long)param_1 / 0xe10 & 0xffffffff,
                   (long)((ulong)(uint)((int)uVar1 >> 0x1f) << 0x20 | uVar1 & 0xffffffff) / 0x3c &
                   0xffffffff,(long)param_1 % 0x3c & 0xffffffff);
  auVar2._8_8_ = in_RAX;
  return auVar2;
}

