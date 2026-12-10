/*
 * GoldHEN 2.4b18.14 reconstruction -- config_pressed_payloads_autorun_gold_load
 * address:    0x11f8ba
 * size:       594 bytes, 155 instructions, 26 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('L1 pressed, skipping payloads autorun' is referenced only from this function)
 * evidence:   L1 pressed, skipping payloads autorun | /user/data/GoldHEN/payloads.ini | AutoRun
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// config_pressed_payloads_autorun_gold_load @ 0011f8ba
// undefined config_pressed_payloads_autorun_gold_load()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void config_pressed_payloads_autorun_gold_load(void)

{
  char cVar1;
  int iVar2;
  int iVar3;
  long *plVar4;
  long lVar5;
  long lVar6;
  byte bVar7;
  long lVar8;
  long *plVar9;
  long lVar10;
  undefined4 local_838 [256];
  uint local_438 [258];
  
  if ((((DAT_0018a940 != (code *)0x0) && (DAT_0018a938 != (code *)0x0)) &&
      (DAT_0018a928 != (code *)0x0)) && (DAT_0018a930 != (code *)0x0)) {
    (*DAT_0018a940)();
    local_838[0] = 0;
    if ((DAT_0018a920 != (code *)0x0) && (DAT_0018a918 != (code *)0x0)) {
      (*DAT_0018a920)(0);
      (*DAT_0018a918)(local_838);
    }
    iVar2 = (*DAT_0018a938)(local_838[0],0,0,0);
    if (0 < iVar2) {
      bVar7 = 0;
      iVar3 = (*DAT_0018a928)(iVar2,local_438);
      if (iVar3 == 0) {
        bVar7 = (byte)(local_438[0] >> 10) & 1;
      }
      (*DAT_0018a930)(iVar2);
      if (bVar7 != 0) {
        (*ram0x0018a668)(local_438,0x100,s_L1_pressed__skipping_payloads_au_00187624);
        sub_11b1fb(4,local_438);
        return;
      }
    }
  }
  plVar4 = (long *)sub_117b89();
  cVar1 = zn4_mono6_invoke_ip10(plVar4,s__user_data_GoldHEN_payloads_ini_001875d9);
  if (cVar1 != '\0') {
    lVar10 = 0;
    do {
      if ((int)plVar4[1] <= (int)lVar10) goto LAB_0011f9cd;
      lVar8 = lVar10 * 0x18;
      lVar10 = lVar10 + 1;
      iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                        (*(undefined8 *)(*plVar4 + lVar8),s_AutoRun_001875f9);
    } while (iVar2 != 0);
    lVar10 = 0;
    lVar8 = lVar8 + *plVar4;
    if (lVar8 != 0) {
      for (; (int)lVar10 < *(int *)(lVar8 + 0x10); lVar10 = lVar10 + 1) {
        plVar9 = (long *)(lVar10 * 0x10 + *(long *)(lVar8 + 8));
        iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                          (plVar9[1],s__user_data_cache0001_00187cb5 + 0x13);
        if (iVar2 == 0) {
          lVar5 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._16_8_)(*plVar9,0x2f);
          lVar6 = lVar5 + 1;
          if (lVar5 == 0) {
            lVar6 = *plVar9;
          }
          (*ram0x0018a668)(local_438,0x400,&DAT_0018529b,lVar6);
          cheat_sub_127da2(local_438,0x2e);
          cheat_sub_127da2(local_438,0x20);
          (*ram0x0018a668)(local_838,0x400,s__user_temp__s_loaded_0018764a,local_438);
          iVar2 = config_sub_127b12(local_838);
          if (iVar2 == 0) {
            sub_1206a6(*plVar9,0);
            lVar6 = (*ram0x0018a580)(local_838,s_mono_method_desc_new_001862ff + 0x13);
            if (lVar6 != 0) {
              (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._11_8_)
                        (lVar6,s__user_data_cache0001_00187cb5 + 0x13);
              (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._40_8_)(lVar6);
            }
          }
        }
      }
    }
  }
LAB_0011f9cd:
  sub_117bb9(plVar4);
  return;
}

