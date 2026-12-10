/*
 * GoldHEN 2.4b18.14 reconstruction -- config_gold_hen_payloads_ini_load
 * address:    0x11f67e
 * size:       329 bytes, 94 instructions, 17 blocks
 * confidence: high (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   /user/data/GoldHEN/payloads.ini | AutoRun
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// config_gold_hen_payloads_ini_load @ 0011f67e
// undefined config_gold_hen_payloads_ini_load()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 config_gold_hen_payloads_ini_load(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  long lVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  undefined8 in_RAX;
  long *plVar5;
  long lVar6;
  char *pcVar7;
  ulong uVar8;
  undefined4 *puVar9;
  undefined4 *puVar10;
  long lVar11;
  undefined8 *puVar12;
  ulong uVar13;
  byte bVar14;
  
  bVar14 = 0;
  if (DAT_0018aa00 == '\0') {
    return in_RAX;
  }
  plVar5 = (long *)sub_117b89();
  cVar2 = zn4_mono6_invoke_ip10(plVar5,s__user_data_GoldHEN_payloads_ini_001875d9);
  puVar12 = DAT_0018aa08;
  if (cVar2 != '\0') {
    uVar13 = 0;
    do {
      iVar4 = (int)uVar13;
      uVar8 = uVar13 & 0xffffffff;
      puVar12 = DAT_0018aa08;
      if ((int)plVar5[1] <= iVar4) goto LAB_0011f771;
      lVar11 = uVar13 * 0x18;
      uVar13 = uVar13 + 1;
      iVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                        (*(undefined8 *)(*plVar5 + lVar11),s_AutoRun_001875f9);
    } while (iVar3 != 0);
    puVar12 = (undefined8 *)(lVar11 + *plVar5);
    for (lVar11 = 0; (int)lVar11 < *(int *)(puVar12 + 2); lVar11 = lVar11 + 1) {
      (*ram0x0018a690)(*(undefined8 *)(puVar12[1] + lVar11 * 0x10));
      (*ram0x0018a690)(*(undefined8 *)(puVar12[1] + 8 + lVar11 * 0x10));
    }
    (*ram0x0018a690)();
    (*ram0x0018a690)(*puVar12);
    lVar11 = (long)iVar4 * 0x18;
    while( true ) {
      lVar1 = lVar11 + 0x18;
      iVar4 = (int)plVar5[1] + -1;
      if (iVar4 <= (int)uVar8) break;
      uVar8 = (ulong)((int)uVar8 + 1);
      puVar9 = (undefined4 *)(*plVar5 + lVar1);
      puVar10 = (undefined4 *)(lVar11 + *plVar5);
      for (lVar6 = 6; lVar11 = lVar1, lVar6 != 0; lVar6 = lVar6 + -1) {
        *puVar10 = *puVar9;
        puVar9 = puVar9 + (ulong)bVar14 * -2 + 1;
        puVar10 = puVar10 + (ulong)bVar14 * -2 + 1;
      }
    }
    *(int *)(plVar5 + 1) = iVar4;
    puVar12 = DAT_0018aa08;
  }
LAB_0011f771:
  for (; puVar12 != (undefined8 *)0x0; puVar12 = (undefined8 *)*puVar12) {
    pcVar7 = &DAT_00187306;
    if (*(char *)((undefined8 *)puVar12[2] + 1) != '\0') {
      pcVar7 = s__user_data_cache0001_00187cb5 + 0x13;
    }
    sysinfo_sub_118046(plVar5,s_AutoRun_001875f9,*(undefined8 *)puVar12[2],pcVar7);
  }
  zn4_mono6_invoke_ip10_117f4c(plVar5,s__user_data_GoldHEN_payloads_ini_001875d9);
  sub_117bb9(plVar5);
  DAT_0018aa00 = 0;
  return param_3;
}

