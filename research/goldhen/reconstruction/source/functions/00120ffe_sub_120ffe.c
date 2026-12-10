/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_120ffe
 * address:    0x120ffe
 * size:       149 bytes, 47 instructions, 8 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_120ffe @ 00120ffe
// undefined sub_120ffe()


/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint sub_120ffe(undefined8 param_1,undefined8 param_2,char param_3)

{
  uint uVar1;
  long lVar2;
  long lVar3;
  int local_30 [4];
  
  lVar2 = 0;
  local_30[0] = 0;
  if (param_3 != '\0') {
    lVar2 = sub_128110(local_30);
  }
  local_30[1] = 2;
  uVar1 = sub_137cba(param_1,param_2,0,local_30 + 1,lVar2,local_30[0]);
  if ((lVar2 != 0) && (lVar3 = 0, param_3 != '\0')) {
    for (; (int)lVar3 < local_30[0]; lVar3 = lVar3 + 1) {
      (*ram0x0018a690)(*(undefined8 *)(lVar2 + lVar3 * 8));
    }
    (*ram0x0018a690)(lVar2);
  }
  return ~uVar1 >> 0x1f;
}

