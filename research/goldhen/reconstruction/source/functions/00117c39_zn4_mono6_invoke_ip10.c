/*
 * GoldHEN 2.4b18.14 reconstruction -- zn4_mono6_invoke_ip10
 * address:    0x117c39
 * size:       787 bytes, 216 instructions, 54 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   .text._ZN4Mono6InvokeIP10MonoObjectJPvEEET_S3_P10_MonoClassS2_PKcDpT0_
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// zn4_mono6_invoke_ip10 @ 00117c39
// undefined zn4_mono6_invoke_ip10()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 zn4_mono6_invoke_ip10(undefined8 param_1,undefined8 param_2)

{
  char cVar1;
  undefined8 uVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  long lVar6;
  char *pcVar7;
  long lVar8;
  ulong uVar9;
  long lVar10;
  long lVar11;
  char *pcVar12;
  int iVar13;
  int iVar14;
  int local_50;
  
  lVar6 = (*ram0x0018a580)(param_2,&DAT_00185797);
  if (lVar6 == 0) {
    return 0;
  }
  lVar8 = 0;
  pcVar7 = (char *)(*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x80);
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(pcVar7,0,0x80);
  local_50 = 0x80;
  pcVar12 = (char *)0x0;
  iVar4 = 0;
  iVar14 = 0;
LAB_00117c9e:
  iVar13 = 0;
LAB_00117ca1:
  while( true ) {
    iVar3 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._24_8_)(lVar6);
    if (iVar3 == -1) {
      (*ram0x0018a690)(pcVar7);
      iVar14 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._8_8_)(lVar6);
      uVar2 = s__text__ZN4Mono12Set_PropertyINS__0018a85a._38_8_;
      if (iVar14 == 0) {
        uVar5 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._0_8_)(lVar6);
        (*(code *)uVar2)(uVar5);
      }
      (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._40_8_)(lVar6);
      return 1;
    }
    if (local_50 + -1 <= iVar14) {
      lVar11 = 0;
      local_50 = local_50 + 0x80;
      if (pcVar12 != (char *)0x0) {
        lVar11 = (long)pcVar12 - (long)pcVar7;
      }
      pcVar7 = (char *)(*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._19_8_)
                                 (pcVar7,(long)local_50);
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)
                (pcVar7 + iVar14,0,(long)(local_50 - iVar14));
      if (pcVar12 != (char *)0x0) {
        pcVar12 = pcVar7 + lVar11;
      }
    }
    if (iVar3 != 0x3d) break;
    if (iVar13 == 1) {
      pcVar7[iVar14] = '\0';
      pcVar12 = pcVar7 + (iVar14 + 1);
      iVar4 = 0;
      iVar13 = 2;
      iVar14 = iVar14 + 1;
    }
    else {
LAB_00117d6b:
      lVar11 = (long)iVar14;
      lVar10 = iVar4 + lVar11;
      for (; lVar10 != lVar11; lVar11 = lVar11 + 1) {
        pcVar7[lVar11] = ' ';
      }
      iVar14 = iVar14 + 1 + iVar4;
      pcVar7[lVar10] = (char)iVar3;
      iVar4 = 0;
    }
  }
  if (iVar3 < 0x3e) {
    if (iVar3 != 0x20) {
      if (iVar3 == 0x3b) goto LAB_00117d93;
      if (iVar3 != 10) goto LAB_00117d6b;
      if (iVar13 == 2) {
        if (lVar8 == 0) {
          lVar8 = sub_1179d0(param_1,&DAT_00188e82);
        }
        sub_117ae8(lVar8,pcVar7,pcVar12);
        pcVar12 = (char *)0x0;
        goto LAB_00117e99;
      }
      goto LAB_00117e02;
    }
    if (iVar13 == 2) {
      cVar1 = *pcVar12;
    }
    else {
      cVar1 = *pcVar7;
    }
    iVar4 = (iVar4 + 1) - (uint)(cVar1 == '\0');
    goto LAB_00117ca1;
  }
  if (iVar3 != 0x5b) {
    if (iVar3 != 0x5d) goto LAB_00117d6b;
    lVar8 = sub_1179d0(param_1,pcVar7);
    goto LAB_00117e99;
  }
  goto LAB_00117c9e;
LAB_00117d93:
  lVar11 = (long)iVar14;
  iVar14 = iVar14 + 1;
  pcVar7[lVar11] = ';';
  if (iVar13 == 2) goto LAB_00117ca1;
  while ((iVar4 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._24_8_)(lVar6), iVar4 != -1
         && (iVar4 != 10))) {
    lVar11 = (long)iVar14;
    iVar14 = iVar14 + 1;
    pcVar7[lVar11] = (char)iVar4;
  }
  iVar13 = 3;
LAB_00117e02:
  uVar9 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(pcVar7);
  if (((uVar9 < 2) || (iVar14 == 0)) || (iVar13 != 1)) {
    if (iVar13 != 3) goto LAB_00117e99;
    if (lVar8 == 0) {
      lVar8 = sub_1179d0(param_1,&DAT_00188e82);
    }
  }
  else {
    if (lVar8 == 0) {
      lVar8 = sub_1179d0(param_1,&DAT_00188e82);
    }
    lVar11 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(pcVar7);
    if (pcVar7[lVar11 + -1] == '\r') {
      lVar11 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(pcVar7);
      pcVar7[lVar11 + -1] = '\0';
    }
  }
  sub_117ae8(lVar8,pcVar7,&DAT_00188e82);
LAB_00117e99:
  iVar13 = 1;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(pcVar7,0,(long)local_50);
  iVar4 = 0;
  iVar14 = 0;
  goto LAB_00117ca1;
}

