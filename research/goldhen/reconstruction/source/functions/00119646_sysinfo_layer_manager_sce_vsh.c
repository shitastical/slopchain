/*
 * GoldHEN 2.4b18.14 reconstruction -- sysinfo_layer_manager_sce_vsh
 * address:    0x119646
 * size:       491 bytes, 107 instructions, 15 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   LayerManager | Sce.Vsh.ShellUI.AppSystem | FindContainerSceneByPath
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sysinfo_layer_manager_sce_vsh @ 00119646
// undefined sysinfo_layer_manager_sce_vsh()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sysinfo_layer_manager_sce_vsh(undefined8 param_1)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  code *pcVar4;
  long *plVar5;
  undefined8 *puVar6;
  long lVar7;
  
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._21_8_ = sysinfo_sub_11bfa7();
  sub_11b292(DAT_0018aa65);
  fps_gold_hen_monitor_thread(param_1);
  sub_125bb0();
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3[0x1d] = '\0';
  uVar2 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,s_LayerManager_00185578);
  uVar3 = overlay_sub_11e5a2(&DAT_0018559f);
  plVar5 = (long *)0x0;
  pcVar4 = (code *)overlay_sub_11e7be(DAT_0018a9c0,uVar2,s_FindContainerSceneByPath_001855a4,1);
  if (pcVar4 != (code *)0x0) {
    plVar5 = (long *)(*pcVar4)(uVar3);
  }
  puVar6 = (undefined8 *)sub_11c085(0x18);
  sub_1288ac(puVar6);
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._53_8_ = puVar6;
  if (((plVar5 != (long *)0x0) && ((long *)*plVar5 != (long *)0x0)) &&
     (lVar7 = *(long *)*plVar5, lVar7 != 0)) {
    lVar7 = (*ram0x0018a4a0)(lVar7,s_RootWidget_001855bd);
    if (lVar7 != 0) {
      lVar7 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._33_8_)(lVar7);
      if (lVar7 != 0) {
        pcVar4 = (code *)(*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._34_8_)
                                   (DAT_0018a9d0,lVar7);
        if (pcVar4 != (code *)0x0) {
          uVar2 = (*pcVar4)(plVar5);
          goto LAB_00119745;
        }
      }
    }
  }
  uVar2 = 0;
LAB_00119745:
  uVar1 = DAT_0018a9b0;
  uVar3 = DAT_0018a958;
  *puVar6 = uVar2;
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._45_8_ =
       overlay_sub_11e562(uVar1,uVar3,s_m_baseWidget_00188844 + 6);
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._37_8_ =
       overlay_sub_11e562(DAT_0018a9b0,DAT_0018a958,s_TitleIdLabel_0018540d + 7);
  if (DAT_0018aa65 != '\0') {
    overlay_append_child(&DAT_00185518);
    s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[9] = '\x01';
  }
  if (DAT_0018aa67 != '\0') {
    overlay_append_child(s_VRAM_USAGE_0018551c + 1);
    overlay_append_child(s_VRAM_USAGE_0018551c);
    overlay_append_child(s_CPU_USAGE_00185527);
    overlay_append_child(s_CPU_USAGE_AVG_00185531);
    overlay_append_child(s_CPU_TEMP_0018553f);
    overlay_append_child(s_SOC_TEMP_00185548);
    overlay_append_child(s_THREAD_COUNT_00185551);
    overlay_append_child(s_IP_ADDRESS_0018555e);
    s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[7] = '\x01';
  }
  sub_119140();
  sub_1190fe();
  sysinfo_sub_11958c();
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3[0x1e] = '\x01';
  return;
}

