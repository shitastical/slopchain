/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1918c4
 * address:    0x1918c4
 * size:       205 bytes, 69 instructions, 17 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1918c4 @ 001918c4
// undefined sub_1918c4()


void sub_1918c4(long *param_1,long param_2)

{
  char *pcVar1;
  long lVar2;
  int iVar3;
  long lVar4;
  int iVar5;
  long *plVar6;
  long lVar7;
  long lVar8;
  long lVar9;
  long *plVar10;
  long lVar11;
  long *plVar12;
  long lVar13;
  
  if ((0 < param_2 + -1) && (0 < param_2)) {
    lVar13 = 0;
    plVar12 = param_1;
    do {
      lVar2 = *plVar12;
      lVar7 = lVar13;
      lVar8 = lVar2;
      plVar10 = plVar12;
      lVar11 = lVar13;
      do {
        lVar9 = *plVar10;
        lVar4 = 0;
        do {
          iVar5 = (int)*(char *)(lVar9 + lVar4);
          if (iVar5 - 0x41U < 0x1a) {
            iVar5 = iVar5 + 0x20;
          }
          pcVar1 = (char *)(lVar8 + lVar4);
          iVar3 = (int)*pcVar1;
          if (iVar3 - 0x41U < 0x1a) {
            iVar3 = iVar3 + 0x20;
          }
        } while ((iVar3 == iVar5) && (lVar4 = lVar4 + 1, *pcVar1 != '\0'));
        plVar6 = plVar10;
        lVar4 = lVar11;
        if (iVar3 <= iVar5) {
          plVar6 = param_1 + lVar7;
          lVar4 = lVar7;
          lVar9 = lVar8;
        }
        lVar11 = lVar11 + 1;
        plVar10 = plVar10 + 1;
        lVar7 = lVar4;
        lVar8 = lVar9;
      } while (lVar11 < param_2);
      *plVar12 = lVar9;
      lVar13 = lVar13 + 1;
      plVar12 = plVar12 + 1;
      *plVar6 = lVar2;
    } while (param_2 + -1 != lVar13);
  }
  return;
}

