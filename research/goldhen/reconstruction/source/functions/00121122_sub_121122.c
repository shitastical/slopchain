/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_121122
 * address:    0x121122
 * size:       316 bytes, 100 instructions, 23 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_121122 @ 00121122
// undefined sub_121122()


undefined8 sub_121122(long param_1)

{
  int iVar1;
  undefined8 uVar2;
  long lVar3;
  int iVar4;
  undefined4 *puVar5;
  int iVar6;
  undefined8 local_228;
  undefined4 local_220 [126];
  
  puVar5 = local_220;
  for (lVar3 = 0x7e; lVar3 != 0; lVar3 = lVar3 + -1) {
    *puVar5 = 0;
    puVar5 = puVar5 + 1;
  }
  local_228 = 0;
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_1);
  lVar3 = 0;
  while( true ) {
    iVar4 = (int)lVar3;
    if (iVar1 <= iVar4) {
      return 0;
    }
    if ((((*(char *)(param_1 + lVar3) == '.') && (*(char *)(param_1 + 1 + lVar3) == 'z')) &&
        (*(char *)(param_1 + 2 + lVar3) == 'i')) && (*(char *)(param_1 + 3 + lVar3) == 'p')) break;
    lVar3 = lVar3 + 1;
  }
  lVar3 = (long)iVar4;
  do {
    if (*(char *)(param_1 + lVar3) == '\"') {
      iVar6 = (int)lVar3 + 1;
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_228,0,0x200);
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                (&local_228,iVar6 + param_1,(long)((iVar4 - iVar6) + 4));
      lVar3 = (long)(iVar4 + 4);
      while( true ) {
        iVar4 = (int)lVar3;
        if (iVar1 <= iVar4) {
          return 0;
        }
        if (((*(char *)(param_1 + lVar3) == '.') && (*(char *)(param_1 + 1 + lVar3) == 'z')) &&
           ((*(char *)(param_1 + 2 + lVar3) == 'i' && (*(char *)(param_1 + 3 + lVar3) == 'p'))))
        break;
        lVar3 = lVar3 + 1;
      }
      lVar3 = (long)iVar4;
      do {
        iVar1 = (int)lVar3;
        if (iVar1 < 0) {
          return 0;
        }
        lVar3 = lVar3 + -1;
      } while (*(char *)(param_1 + 1 + lVar3) != '\"');
      iVar1 = iVar1 + 1;
      iVar4 = iVar4 - iVar1;
      uVar2 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)((long)(iVar4 + 5));
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(uVar2,0,8);
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                (uVar2,iVar1 + param_1,(long)(iVar4 + 4));
      return uVar2;
    }
    lVar3 = lVar3 + -1;
  } while ((int)lVar3 != -1);
  return 0;
}

