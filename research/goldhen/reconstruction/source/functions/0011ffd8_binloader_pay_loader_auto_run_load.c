/*
 * GoldHEN 2.4b18.14 reconstruction -- binloader_pay_loader_auto_run_load
 * address:    0x11ffd8
 * size:       373 bytes, 94 instructions, 12 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('PayLoader AutoRun Queue' is referenced only from this function)
 * evidence:   PayLoader AutoRun Queue | payloader_autorun#top_label | /user/
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// binloader_pay_loader_auto_run_load @ 0011ffd8
// undefined binloader_pay_loader_auto_run_load()


void binloader_pay_loader_auto_run_load(undefined8 param_1)

{
  long lVar1;
  int iVar2;
  undefined8 uVar3;
  long lVar4;
  undefined4 *puVar5;
  long *plVar6;
  long lVar7;
  undefined1 local_238 [520];
  
  uVar3 = shellui_sce_vsh_shell_settings_1276ce(s_payloader_autorun_top_label_00187746,s_PayLoader_AutoRun_Queue_0018772e,
                       0x1e);
  sub_127450(uVar3);
  config_gold_hen_payloads_ini_load_11fb0c();
  plVar6 = DAT_0018aa08;
  if (DAT_0018aa08 == (long *)0x0) {
    config_payloads_auto_run_queue_load(param_1);
    return;
  }
  do {
    lVar1 = *(long *)plVar6[2];
    if (lVar1 != 0) {
      lVar4 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._16_8_)(lVar1,0x2f);
      lVar7 = lVar1;
      if (lVar4 != 0) {
        lVar7 = lVar4 + 1;
      }
      iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                        (lVar1,s__user__00185706,6);
      lVar4 = lVar1 + 5;
      if ((iVar2 != 0) &&
         (iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                            (lVar1,s__mnt__00187762,5), lVar4 = lVar1, iVar2 == 0)) {
        lVar4 = lVar1 + 4;
      }
      profile_dat(lVar1,local_238);
      uVar3 = shellui_sce_vsh_shell_settings_126eec(lVar1,lVar7,lVar4,&DAT_00188e82,local_238);
      sub_127450(uVar3);
      puVar5 = (undefined4 *)sub_11c085(0x30);
      uVar3 = DAT_0018a948;
      *puVar5 = 0;
      *(undefined1 *)(puVar5 + 4) = 1;
      *(undefined8 *)(puVar5 + 8) = 0;
      *(undefined1 **)(puVar5 + 6) = &LAB_00120402;
      *(undefined1 **)(puVar5 + 10) = &LAB_0011fccd;
      binloader_sub_11bd1f(uVar3,lVar1);
    }
    plVar6 = (long *)*plVar6;
  } while (plVar6 != (long *)0x0);
  overlay_frame_scene_square_remove(param_1,1);
  return;
}

