/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_117b89
 * address:    0x117b89
 * size:       48 bytes, 12 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_117b89 @ 00117b89
// undefined sub_117b89()


undefined8 * sub_117b89(void)

{
  undefined8 *puVar1;
  undefined8 uVar2;
  
  puVar1 = (undefined8 *)(*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x10);
  *(undefined4 *)(puVar1 + 1) = 0;
  uVar2 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0xf0);
  *puVar1 = uVar2;
  return puVar1;
}

