/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_130f27
 * address:    0x130f27
 * size:       81 bytes, 28 instructions, 9 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_130f27 @ 00130f27
// undefined sub_130f27()


uint sub_130f27(long param_1,uint param_2)

{
  long *plVar1;
  uint uVar2;
  long lVar3;
  
  uVar2 = 0;
  if (param_1 != 0) {
    plVar1 = *(long **)(param_1 + 0x68);
    if (((plVar1 == (long *)0x0) || (*(uint *)(param_1 + 0x10) <= param_2)) ||
       (lVar3 = (ulong)*(uint *)(plVar1[4] + (ulong)param_2 * 4) + *plVar1, lVar3 == 0)) {
      *(undefined4 *)(param_1 + 0x1c) = 0x18;
      return 0;
    }
    if ((*(ushort *)(lVar3 + 0x1c) == 0) ||
       (uVar2 = 1, *(char *)(lVar3 + (ulong)(*(ushort *)(lVar3 + 0x1c) + 0x2d)) != '/')) {
      uVar2 = *(uint *)(lVar3 + 0x26) >> 4 & 1;
    }
  }
  return uVar2;
}

