/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_18da74
 * address:    0x18da74
 * size:       179 bytes, 63 instructions, 15 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_18da74 @ 0018da74
// undefined sub_18da74()


char * sub_18da74(char *param_1,char *param_2)

{
  char *pcVar1;
  ulong uVar2;
  ulong uVar3;
  long lVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  
  uVar2 = (*(code *)0xf98944217b8b4400)();
  uVar3 = (*(code *)0xf98944217b8b4400)(param_2);
  if (uVar3 <= uVar2) {
    iVar7 = (int)*param_2;
    pcVar1 = param_1 + (uVar2 - uVar3) + 1;
    if (iVar7 - 0x41U < 0x1a) {
      iVar7 = iVar7 + 0x20;
    }
    do {
      iVar5 = (int)*param_1;
      if (iVar5 - 0x41U < 0x1a) {
        iVar5 = iVar5 + 0x20;
      }
      if (iVar7 == iVar5) {
        lVar4 = 1;
        do {
          iVar5 = (int)param_2[lVar4];
          if (param_2[lVar4] == '\0') {
            return param_1;
          }
          iVar6 = (int)param_1[lVar4];
          if (iVar6 - 0x41U < 0x1a) {
            iVar6 = iVar6 + 0x20;
          }
          if (iVar5 - 0x41U < 0x1a) {
            iVar5 = iVar5 + 0x20;
          }
          lVar4 = lVar4 + 1;
        } while (iVar5 == iVar6);
      }
      param_1 = param_1 + 1;
    } while (param_1 != pcVar1);
  }
  return (char *)0x0;
}

