/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1296b5
 * address:    0x1296b5
 * size:       119 bytes, 37 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1296b5 @ 001296b5
// undefined sub_1296b5()


void sub_1296b5(long param_1)

{
  ulong uVar1;
  ulong uVar2;
  long lVar3;
  undefined1 *local_38;
  undefined1 *local_30;
  
  uVar2 = 0;
  do {
    lVar3 = (long)(int)uVar2;
    uVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_1);
    if (uVar1 <= uVar2) {
      lVar3 = 0;
      break;
    }
    uVar2 = uVar2 + 1;
  } while (*(char *)(param_1 + -1 + uVar2) != '{');
  local_38 = &LAB_001291a5;
  local_30 = &LAB_001291b5;
  sub_129331(param_1 + lVar3,&local_38);
  return;
}

