/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_198764
 * address:    0x198764
 * size:       117 bytes, 41 instructions, 15 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_198764 @ 00198764
// undefined sub_198764()


char * sub_198764(char *param_1,char *param_2,char *param_3,char *param_4)

{
  char *pcVar1;
  char *pcVar2;
  char *pcVar3;
  char *pcVar4;
  
  if ((param_4 != (char *)0x0) && (param_1 != param_3)) {
    if ((param_1 != (char *)0x0) && (param_3 != (char *)0x0)) {
      if (param_4 <= param_2) {
        pcVar3 = param_1;
LAB_001987aa:
        do {
          if (*pcVar3 == *param_3) {
            pcVar4 = (char *)0x0;
            if (pcVar3[(long)(param_4 + -1)] != param_3[(long)(param_4 + -1)]) {
              pcVar3 = pcVar3 + 1;
              if (param_1 + ((long)param_2 - (long)pcVar3) < param_4) break;
              goto LAB_001987aa;
            }
            do {
              if (param_4 + -1 == pcVar4) {
                return pcVar3;
              }
              pcVar1 = pcVar3 + (long)pcVar4;
              pcVar2 = param_3 + (long)pcVar4;
              pcVar4 = pcVar4 + 1;
            } while (*pcVar1 == *pcVar2);
          }
          pcVar3 = pcVar3 + 1;
        } while (param_4 <= param_1 + ((long)param_2 - (long)pcVar3));
      }
    }
    param_1 = (char *)0x0;
  }
  return param_1;
}

