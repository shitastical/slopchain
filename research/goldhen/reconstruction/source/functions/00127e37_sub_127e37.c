/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_127e37
 * address:    0x127e37
 * size:       193 bytes, 73 instructions, 16 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_127e37 @ 00127e37
// undefined sub_127e37()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] sub_127e37(char *param_1,char *param_2,undefined8 param_3,undefined8 param_4)

{
  char cVar1;
  char cVar2;
  char cVar3;
  bool bVar4;
  int iVar5;
  char *pcVar6;
  char *pcVar7;
  int iVar8;
  undefined1 auVar9 [16];
  
  cVar1 = *param_2;
  if (cVar1 != '\0') {
    param_1 = (char *)(*ram0x0018a610)(param_1,(int)cVar1);
    if (param_1 != (char *)0x0) {
      iVar8 = (int)*param_1;
      bVar4 = true;
      pcVar6 = param_2;
      pcVar7 = param_1;
      while( true ) {
        pcVar7 = pcVar7 + 1;
        pcVar6 = pcVar6 + 1;
        cVar2 = *pcVar7;
        cVar3 = *pcVar6;
        if (cVar2 == '\0') break;
        if (cVar3 == '\0') goto LAB_00127ea9;
        iVar8 = iVar8 + ((int)cVar2 - (int)cVar3);
        bVar4 = (bool)(bVar4 & cVar2 == cVar3);
      }
      if (cVar3 == '\0') {
LAB_00127ea9:
        if (bVar4) goto LAB_00127ee9;
        for (; *pcVar7 != '\0'; pcVar7 = pcVar7 + 1) {
          cVar2 = *param_1;
          param_1 = param_1 + 1;
          iVar8 = iVar8 + ((int)*pcVar7 - (int)cVar2);
          if ((iVar8 == 0) && (cVar1 == *param_1)) {
            iVar5 = (*(code *)s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587._41_8_)
                              (param_1,param_2,pcVar6 + (-1 - (long)param_2));
            if (iVar5 == 0) goto LAB_00127ee9;
          }
        }
      }
    }
    param_1 = (char *)0x0;
  }
LAB_00127ee9:
  auVar9._8_8_ = param_4;
  auVar9._0_8_ = param_1;
  return auVar9;
}

