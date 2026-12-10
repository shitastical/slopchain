/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1987e4
 * address:    0x1987e4
 * size:       93 bytes, 33 instructions, 15 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1987e4 @ 001987e4
// undefined sub_1987e4()


undefined8 sub_1987e4(undefined1 *param_1,ulong param_2,undefined1 param_3,ulong param_4)

{
  undefined1 *puVar1;
  
  if (param_1 != (undefined1 *)0x0) {
    if ((long)param_2 < 0) {
      if (param_1 == (undefined1 *)0x0) {
        return 1;
      }
      if ((long)param_2 < 0) {
        return 1;
      }
    }
    else if ((-1 < (long)param_4) && (param_4 <= param_2)) {
      if (param_4 != 0) {
        puVar1 = param_1 + param_4;
        do {
          *param_1 = param_3;
          param_1 = param_1 + 1;
        } while (param_1 != puVar1);
      }
      return 0;
    }
    if (param_2 != 0) {
      puVar1 = param_1 + param_2;
      do {
        *param_1 = param_3;
        param_1 = param_1 + 1;
      } while (param_1 != puVar1);
    }
  }
  return 1;
}

