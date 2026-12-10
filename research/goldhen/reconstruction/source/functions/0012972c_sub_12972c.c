/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12972c
 * address:    0x12972c
 * size:       92 bytes, 30 instructions, 8 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12972c @ 0012972c
// undefined sub_12972c()


char * sub_12972c(long param_1,undefined8 param_2,long *param_3)

{
  long lVar1;
  char *pcVar2;
  char *pcVar3;
  
  if (param_1 == 0) {
    param_1 = *param_3;
  }
  lVar1 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._48_8_)(param_1);
  pcVar3 = (char *)(param_1 + lVar1);
  if (*pcVar3 == '\0') {
    pcVar3 = (char *)0x0;
  }
  else {
    lVar1 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._40_8_)(pcVar3,param_2);
    pcVar2 = pcVar3 + lVar1;
    if (*pcVar2 != '\0') {
      *pcVar2 = '\0';
      pcVar2 = pcVar2 + 1;
    }
    *param_3 = (long)pcVar2;
  }
  return pcVar3;
}

