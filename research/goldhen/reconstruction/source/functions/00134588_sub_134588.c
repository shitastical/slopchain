/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_134588
 * address:    0x134588
 * size:       56 bytes, 19 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_134588 @ 00134588
// undefined sub_134588()


void sub_134588(long param_1,uint param_2,undefined8 param_3)

{
  long *plVar1;
  long lVar2;
  
  lVar2 = 0;
  if ((param_1 != 0) && (plVar1 = *(long **)(param_1 + 0x68), lVar2 = 0, plVar1 != (long *)0x0)) {
    if (param_2 < *(uint *)(param_1 + 0x10)) {
      lVar2 = (ulong)*(uint *)(plVar1[4] + (ulong)param_2 * 4) + *plVar1;
    }
    else {
      lVar2 = 0;
    }
  }
  sub_130f78(param_1,param_2,lVar2,param_3,0);
  return;
}

