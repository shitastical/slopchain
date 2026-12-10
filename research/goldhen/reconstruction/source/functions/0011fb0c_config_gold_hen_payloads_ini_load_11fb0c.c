/*
 * GoldHEN 2.4b18.14 reconstruction -- config_gold_hen_payloads_ini_load_11fb0c
 * address:    0x11fb0c
 * size:       253 bytes, 73 instructions, 11 blocks
 * confidence: high (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   /user/data/GoldHEN/payloads.ini | AutoRun
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// config_gold_hen_payloads_ini_load_11fb0c @ 0011fb0c
// undefined config_gold_hen_payloads_ini_load_11fb0c()


undefined8 config_gold_hen_payloads_ini_load_11fb0c(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  char *pcVar1;
  char cVar2;
  int iVar3;
  long *plVar4;
  undefined8 *puVar5;
  undefined8 uVar6;
  long lVar7;
  long lVar8;
  long lVar9;
  
  sub_11f61a();
  plVar4 = (long *)sub_117b89();
  cVar2 = zn4_mono6_invoke_ip10(plVar4,s__user_data_GoldHEN_payloads_ini_001875d9);
  if (cVar2 != '\0') {
    lVar8 = 0;
    do {
      if ((int)plVar4[1] <= (int)lVar8) goto LAB_0011fb3b;
      lVar7 = lVar8 * 0x18;
      lVar8 = lVar8 + 1;
      iVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                        (*(undefined8 *)(*plVar4 + lVar7),s_AutoRun_001875f9);
    } while (iVar3 != 0);
    lVar8 = 0;
    lVar7 = lVar7 + *plVar4;
    if (lVar7 != 0) {
      for (; (int)lVar8 < *(int *)(lVar7 + 0x10); lVar8 = lVar8 + 1) {
        lVar9 = lVar8 * 0x10;
        pcVar1 = *(char **)(*(long *)(lVar7 + 8) + lVar9);
        if ((pcVar1 != (char *)0x0) && (*pcVar1 != '\0')) {
          puVar5 = (undefined8 *)sub_11c085(0x10);
          *puVar5 = 0;
          *(undefined1 *)(puVar5 + 1) = 0;
          uVar6 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)
                            (*(undefined8 *)(*(long *)(lVar7 + 8) + lVar9));
          *puVar5 = uVar6;
          iVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                            (*(undefined8 *)(*(long *)(lVar7 + 8) + 8 + lVar9),
                             s__user_data_cache0001_00187cb5 + 0x13);
          *(bool *)(puVar5 + 1) = iVar3 == 0;
          config_sub_138f0a(&DAT_0018aa08,puVar5);
        }
      }
    }
  }
LAB_0011fb3b:
  sub_117bb9(plVar4);
  DAT_0018aa00 = 0;
  return param_3;
}

