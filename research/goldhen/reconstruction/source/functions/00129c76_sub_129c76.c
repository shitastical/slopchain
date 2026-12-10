/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_129c76
 * address:    0x129c76
 * size:       1318 bytes, 347 instructions, 76 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_129c76 @ 00129c76
// undefined sub_129c76()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 * sub_129c76(long *param_1)

{
  char cVar1;
  int iVar2;
  long *plVar3;
  long *plVar4;
  undefined8 *puVar5;
  long lVar6;
  long lVar7;
  undefined8 *puVar8;
  long *plVar9;
  undefined8 *puVar10;
  undefined8 uVar11;
  long lVar12;
  long *plVar13;
  long lVar14;
  undefined *puVar15;
  long local_78;
  char *local_40 [2];
  
  plVar3 = (long *)(*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)(1,8);
  *plVar3 = 0;
  sub_12981c(param_1);
  sub_1297ee(param_1);
  cVar1 = sub_129794(param_1,0);
  plVar9 = plVar3;
  if (cVar1 != '<') goto LAB_0012a152;
  sub_1297d5(param_1,1);
  plVar4 = (long *)sub_1298ee();
  if (plVar4 == (long *)0x0) goto LAB_0012a152;
  lVar14 = plVar4[1];
  local_40[0] = (char *)0x0;
  puVar5 = (undefined8 *)(*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)(1,8);
  if (puVar5 != (undefined8 *)0x0) {
    *puVar5 = 0;
    lVar6 = sub_129c0d(plVar4);
    if (lVar6 != 0) {
      lVar7 = sub_12972c(lVar6,&DAT_00188e69,local_40);
      if (lVar7 != 0) {
        lVar7 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(lVar7);
        plVar4[1] = lVar7;
        while (lVar7 = sub_12972c(0,s___00188e6e,local_40), lVar7 != 0) {
          if ((local_40[0] != (char *)0x0) && (*local_40[0] == '=')) {
            local_40[0] = local_40[0] + 1;
          }
          while (((local_40[0] != (char *)0x0 && (*local_40[0] != '\0')) &&
                 (iVar2 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._7_8_)(), iVar2 != 0
                 ))) {
            local_40[0] = local_40[0] + 1;
          }
          if ((local_40[0] == (char *)0x0) || (*local_40[0] != '\"')) {
            puVar15 = &DAT_00188e69;
          }
          else {
            local_40[0] = local_40[0] + 1;
            puVar15 = &DAT_001850a6;
          }
          puVar15 = (undefined *)sub_12972c(0,puVar15,local_40);
          if (puVar15 == (undefined *)0x0) {
            puVar15 = &DAT_00188e82;
          }
          lVar12 = *plVar4;
          puVar8 = (undefined8 *)(*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x10);
          if (puVar8 == (undefined8 *)0x0) break;
          plVar9 = (long *)(*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x10);
          *puVar8 = plVar9;
          if (plVar9 == (long *)0x0) {
LAB_00129ea2:
            (*ram0x0018a690)(puVar8);
            break;
          }
          *plVar9 = lVar12 + (lVar7 - lVar6);
          lVar7 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(lVar7);
          plVar9[1] = lVar7;
          puVar10 = (undefined8 *)(*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x10)
          ;
          puVar8[1] = puVar10;
          if (puVar10 == (undefined8 *)0x0) {
            (*ram0x0018a690)(*puVar8);
            goto LAB_00129ea2;
          }
          *puVar10 = puVar15 + (lVar12 - lVar6);
          uVar11 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(puVar15);
          puVar10[1] = uVar11;
          lVar7 = 0;
          do {
            lVar12 = lVar7;
            lVar7 = lVar12 + 1;
          } while (puVar5[lVar12] != 0);
          puVar10 = (undefined8 *)
                    (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._19_8_)
                              (puVar5,lVar12 * 8 + 0x10);
          if (puVar10 == (undefined8 *)0x0) {
            sub_1298cf(puVar8);
            break;
          }
          puVar10[lVar12] = puVar8;
          puVar10[lVar12 + 1] = 0;
          puVar5 = puVar10;
        }
      }
      (*ram0x0018a690)(lVar6);
    }
  }
  if ((plVar4[1] != 0) && (*(char *)(*plVar4 + -1 + lVar14) == '/')) {
    plVar13 = (long *)0x0;
    goto LAB_0012a0ed;
  }
  sub_12981c(param_1);
  cVar1 = sub_129794(param_1,0);
  if (cVar1 == '<') {
    while( true ) {
      sub_12981c(param_1);
      cVar1 = sub_129794(param_1,1);
      if (cVar1 == '/') break;
      lVar14 = sub_129c76(param_1);
      if (lVar14 == 0) {
        plVar13 = (long *)0x0;
        plVar9 = (long *)0x0;
        goto LAB_0012a12d;
      }
      lVar6 = 0;
      do {
        lVar7 = lVar6;
        lVar6 = lVar7 + 1;
      } while (plVar3[lVar7] != 0);
      plVar3 = (long *)(*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._19_8_)
                                 (plVar3,lVar7 * 8 + 0x10);
      plVar3[lVar7] = lVar14;
      plVar3[lVar7 + 1] = 0;
    }
    plVar13 = (long *)0x0;
LAB_0012a063:
    sub_1297ee(param_1);
    cVar1 = sub_129794(param_1,0);
    if ((cVar1 != '<') || (cVar1 = sub_129794(param_1,1), cVar1 != '/')) {
      sub_129794(param_1,0);
      sub_129794(param_1,1);
      goto LAB_0012a12a;
    }
    sub_1297d5(param_1,2);
    plVar9 = (long *)sub_1298ee();
    if (plVar9 != (long *)0x0) {
      lVar14 = 0;
      if (plVar4[1] == plVar9[1]) {
        for (; plVar4[1] != lVar14; lVar14 = lVar14 + 1) {
          if (*(char *)(*plVar4 + lVar14) != *(char *)(*plVar9 + lVar14)) goto LAB_0012a12d;
        }
        sub_129788(plVar9);
LAB_0012a0ed:
        lVar14 = plVar4[1];
        if ((lVar14 != 0) && (*(char *)(*plVar4 + -1 + lVar14) == '/')) {
          plVar4[1] = lVar14 + -1;
        }
        puVar8 = (undefined8 *)(*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x20);
        *puVar8 = plVar4;
        puVar8[1] = plVar13;
        puVar8[2] = puVar5;
        puVar8[3] = plVar3;
        return puVar8;
      }
    }
  }
  else {
    lVar6 = 0;
    sub_1297ee(param_1);
    lVar14 = param_1[1];
    while (((ulong)(lVar14 + lVar6) < (ulong)param_1[2] &&
           (cVar1 = sub_129794(param_1,0), cVar1 != '<'))) {
      sub_1297d5(param_1);
      lVar6 = lVar6 + 1;
    }
    cVar1 = sub_129794(param_1,0);
    if (cVar1 == '<') {
      do {
        local_78 = lVar6;
        lVar6 = local_78 + -1;
        if (lVar6 == -1) {
          local_78 = 0;
          break;
        }
        iVar2 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._7_8_)
                          (*(undefined1 *)(*param_1 + lVar6 + lVar14));
      } while (iVar2 != 0);
      plVar13 = (long *)(*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x10);
      *plVar13 = lVar14 + *param_1;
      plVar13[1] = local_78;
      goto LAB_0012a063;
    }
    plVar13 = (long *)0x0;
LAB_0012a12a:
    plVar9 = (long *)0x0;
  }
LAB_0012a12d:
  sub_129788(plVar4);
  if (plVar9 != (long *)0x0) {
    sub_129788(plVar9);
  }
  plVar9 = plVar3;
  if (plVar13 != (long *)0x0) {
    sub_129788(plVar13);
  }
LAB_0012a152:
  for (; *plVar3 != 0; plVar3 = plVar3 + 1) {
    sub_12999e(*plVar3);
  }
  (*ram0x0018a690)(plVar9);
  return (undefined8 *)0x0;
}

