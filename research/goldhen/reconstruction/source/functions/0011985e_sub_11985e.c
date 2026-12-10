/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11985e
 * address:    0x11985e
 * size:       306 bytes, 98 instructions, 27 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11985e @ 0011985e
// undefined sub_11985e()


long sub_11985e(long param_1)

{
  long lVar1;
  char *pcVar2;
  char cVar3;
  long lVar4;
  long lVar5;
  long lVar6;
  long lVar7;
  long lVar8;
  
  if (param_1 != 0) {
    lVar4 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)
                      (s_CPU_Usage_Average___2_0f___0018563e + 0x18);
    lVar5 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(&DAT_00185704);
    lVar7 = 0;
    lVar6 = 0;
    while (cVar3 = *(char *)(param_1 + lVar6), cVar3 != '\0') {
      lVar8 = lVar6 + 1;
      if (cVar3 == '%') {
        lVar7 = lVar7 + lVar4;
        lVar6 = lVar8;
      }
      else if (cVar3 == '\n') {
        lVar7 = lVar7 + lVar5;
        lVar6 = lVar8;
      }
      else if ((cVar3 == '\\') && (*(char *)(param_1 + lVar8) == 'n')) {
        lVar7 = lVar7 + lVar5;
        lVar6 = lVar6 + 2;
      }
      else {
        lVar7 = lVar7 + 1;
        lVar6 = lVar8;
      }
    }
    lVar6 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(lVar7 + 1);
    if (lVar6 != 0) {
      lVar8 = 0;
      lVar7 = 0;
      while( true ) {
        cVar3 = *(char *)(param_1 + lVar7);
        pcVar2 = (char *)(lVar6 + lVar8);
        if (cVar3 == '\0') break;
        lVar1 = lVar7 + 1;
        if (cVar3 == '%') {
          lVar8 = lVar8 + lVar4;
          (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                    (pcVar2,s_CPU_Usage_Average___2_0f___0018563e + 0x18,lVar4);
          lVar7 = lVar1;
        }
        else if (cVar3 == '\n') {
          lVar8 = lVar8 + lVar5;
          (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(pcVar2,&DAT_00185704,lVar5);
          lVar7 = lVar1;
        }
        else if ((cVar3 == '\\') && (*(char *)(param_1 + lVar1) == 'n')) {
          lVar8 = lVar8 + lVar5;
          (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(pcVar2,&DAT_00185704,lVar5);
          lVar7 = lVar7 + 2;
        }
        else {
          *pcVar2 = cVar3;
          lVar8 = lVar8 + 1;
          lVar7 = lVar1;
        }
      }
      *pcVar2 = '\0';
      return lVar6;
    }
  }
  return 0;
}

