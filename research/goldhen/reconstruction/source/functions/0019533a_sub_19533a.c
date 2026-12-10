/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_19533a
 * address:    0x19533a
 * size:       702 bytes, 199 instructions, 50 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_19533a @ 0019533a
// undefined sub_19533a()


undefined8 sub_19533a(undefined8 param_1,undefined8 param_2)

{
  char cVar1;
  uint uVar2;
  int iVar3;
  undefined4 uVar4;
  long lVar5;
  char *pcVar6;
  long lVar7;
  ulong uVar8;
  long lVar9;
  int iVar10;
  long lVar11;
  int iVar12;
  char *pcVar13;
  int iVar14;
  int local_50;
  
  lVar5 = (*(code *)0x481824448b480000)(param_2,&DAT_001960a5);
  if (lVar5 == 0) {
    return 0;
  }
  lVar7 = 0;
  pcVar6 = (char *)(*DAT_00196ab4)(0x80);
  (*(code *)0x1bc411c75c085)(pcVar6,0,0x80);
  local_50 = 0x80;
  pcVar13 = (char *)0x0;
  iVar10 = 0;
  iVar12 = 0;
  do {
    iVar14 = 0;
LAB_001953a2:
    while( true ) {
      do {
        uVar2 = (*(code *)0x90c35f415e415d41)(lVar5);
        uVar8 = (ulong)uVar2;
        iVar3 = sub_195318(uVar2);
        if (iVar3 == (int)uVar8) {
          (*(code *)0x45f3894c0000015c)(pcVar6);
          iVar12 = (*DAT_00196abc)(lVar5);
          if (iVar12 == 0) {
            uVar4 = (*(code *)0x14a0e8c78948)(lVar5);
            (*(code *)0x2e7c148c03c8d48)(uVar4);
          }
          (*(code *)0x228c481480000)(lVar5);
          return 1;
        }
      } while ((int)uVar8 == 0xd);
      if (local_50 + -1 <= iVar12) {
        lVar11 = 0;
        local_50 = local_50 + 0x80;
        if (pcVar13 != (char *)0x0) {
          lVar11 = (long)pcVar13 - (long)pcVar6;
        }
        pcVar6 = (char *)(*(code *)0x14e6e8d589fe894c)(pcVar6,(long)local_50);
        (*(code *)0x1bc411c75c085)(pcVar6 + iVar12,0,(long)(local_50 - iVar12));
        uVar8 = uVar8 & 0xffffffff;
        if (pcVar13 != (char *)0x0) {
          pcVar13 = pcVar6 + lVar11;
        }
      }
      iVar3 = (int)uVar8;
      if (iVar3 == 0x3b) {
        while( true ) {
          iVar3 = (int)uVar8;
          iVar10 = sub_195318(uVar8 & 0xffffffff);
          if ((iVar3 == 10) || (iVar10 == iVar3)) break;
          uVar2 = (*(code *)0x90c35f415e415d41)(lVar5);
          uVar8 = (ulong)uVar2;
        }
        goto LAB_001954b1;
      }
      if (0x3b < iVar3) break;
      if (iVar3 == 10) {
LAB_001954b1:
        if (iVar14 == 2) {
          if (lVar7 == 0) {
            lVar7 = sub_19513c(param_1,s__GoldHEN__<Plugins_Loader>_Unabl_00196529 + 0x48);
          }
          sub_1951c7(lVar7,pcVar6,pcVar13);
          pcVar13 = (char *)0x0;
        }
        else {
          uVar8 = (*(code *)0x840f0018247c8348)(pcVar6);
          if ((((1 < uVar8) && (iVar12 != 0)) && (iVar14 == 1)) || (iVar14 == 3)) {
            if (lVar7 == 0) {
              lVar7 = sub_19513c(param_1,s__GoldHEN__<Plugins_Loader>_Unabl_00196529 + 0x48);
            }
            sub_1951c7(lVar7,pcVar6,s__GoldHEN__<Plugins_Loader>_Unabl_00196529 + 0x48);
          }
        }
        goto LAB_0019553d;
      }
      if (iVar3 != 0x20) {
        if (iVar3 != -1) goto LAB_00195564;
        goto LAB_001954b1;
      }
      if (iVar14 == 2) {
        cVar1 = *pcVar13;
      }
      else {
        cVar1 = *pcVar6;
      }
      iVar10 = (iVar10 + 1) - (uint)(cVar1 == '\0');
    }
  } while (iVar3 == 0x5b);
  if (iVar3 == 0x5d) {
    lVar7 = sub_19513c(param_1,pcVar6);
LAB_0019553d:
    iVar14 = 1;
    (*(code *)0x1bc411c75c085)(pcVar6,0,(long)local_50);
    iVar10 = 0;
    iVar12 = 0;
  }
  else if ((iVar3 == 0x3d) && (iVar14 == 1)) {
    pcVar6[iVar12] = '\0';
    pcVar13 = pcVar6 + (iVar12 + 1);
    iVar10 = 0;
    iVar14 = 2;
    iVar12 = iVar12 + 1;
  }
  else {
LAB_00195564:
    lVar11 = (long)iVar12;
    lVar9 = iVar10 + lVar11;
    for (; lVar11 != lVar9; lVar11 = lVar11 + 1) {
      pcVar6[lVar11] = ' ';
    }
    iVar12 = iVar12 + 1 + iVar10;
    pcVar6[lVar11] = (char)uVar8;
    iVar10 = 0;
  }
  goto LAB_001953a2;
}

