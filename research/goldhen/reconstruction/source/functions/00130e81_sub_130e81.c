/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_130e81
 * address:    0x130e81
 * size:       60 bytes, 21 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_130e81 @ 00130e81
// undefined sub_130e81()


bool sub_130e81(long param_1,uint param_2)

{
  long *plVar1;
  long lVar2;
  bool bVar3;
  
  bVar3 = false;
  if (param_1 != 0) {
    plVar1 = *(long **)(param_1 + 0x68);
    if (((plVar1 == (long *)0x0) || (*(uint *)(param_1 + 0x10) <= param_2)) ||
       (lVar2 = (ulong)*(uint *)(plVar1[4] + (ulong)param_2 * 4) + *plVar1, lVar2 == 0)) {
      *(undefined4 *)(param_1 + 0x1c) = 0x18;
      return false;
    }
    bVar3 = (*(byte *)(lVar2 + 8) & 0x41) != 0;
  }
  return bVar3;
}

