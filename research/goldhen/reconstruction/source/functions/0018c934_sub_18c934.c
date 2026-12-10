/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_18c934
 * address:    0x18c934
 * size:       91 bytes, 31 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_18c934 @ 0018c934
// undefined sub_18c934()


bool sub_18c934(long param_1,undefined8 param_2)

{
  int iVar1;
  ulong uVar2;
  ulong uVar3;
  bool bVar4;
  
  uVar2 = (*(code *)0xf98944217b8b4400)();
  uVar3 = (*(code *)0xf98944217b8b4400)(param_2);
  bVar4 = false;
  if (uVar3 <= uVar2) {
    iVar1 = (*(code *)0x940f4024f9830000)(param_1 + (uVar2 - uVar3),param_2);
    bVar4 = iVar1 == 0;
  }
  return bVar4;
}

