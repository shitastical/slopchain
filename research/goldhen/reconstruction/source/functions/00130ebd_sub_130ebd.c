/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_130ebd
 * address:    0x130ebd
 * size:       106 bytes, 32 instructions, 13 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_130ebd @ 00130ebd
// undefined sub_130ebd()


undefined8 sub_130ebd(long param_1,uint param_2)

{
  long *plVar1;
  long lVar2;
  
  if (param_1 != 0) {
    plVar1 = *(long **)(param_1 + 0x68);
    if (((plVar1 == (long *)0x0) || (*(uint *)(param_1 + 0x10) <= param_2)) ||
       (lVar2 = (ulong)*(uint *)(plVar1[4] + (ulong)param_2 * 4) + *plVar1, lVar2 == 0)) {
      *(undefined4 *)(param_1 + 0x1c) = 0x18;
    }
    else if ((*(ushort *)(lVar2 + 10) & 0xfff7) == 0) {
      if ((*(ushort *)(lVar2 + 8) & 0x41) == 0) {
        if ((*(ushort *)(lVar2 + 8) & 0x20) == 0) {
          return 1;
        }
        *(undefined4 *)(param_1 + 0x1c) = 6;
      }
      else {
        *(undefined4 *)(param_1 + 0x1c) = 5;
      }
    }
    else {
      *(undefined4 *)(param_1 + 0x1c) = 4;
    }
  }
  return 0;
}

