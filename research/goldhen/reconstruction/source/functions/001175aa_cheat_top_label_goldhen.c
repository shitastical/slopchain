/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_top_label_goldhen
 * address:    0x1175aa
 * size:       689 bytes, 162 instructions, 25 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('%s - %s v%s [%s] [ %d / %d ]' is referenced only from this function)
 * evidence:   %s - %s v%s [%s] [ %d / %d ] | %s - %s v%s [%s] | %s - %s v%s
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_top_label_goldhen @ 001175aa
// undefined cheat_top_label_goldhen()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void cheat_top_label_goldhen(undefined8 param_1)

{
  undefined8 uVar1;
  int iVar2;
  int iVar3;
  undefined8 uVar4;
  undefined4 *puVar5;
  uint uVar6;
  undefined8 *puVar7;
  undefined8 in_stack_00000008;
  undefined8 in_stack_00000010;
  long in_stack_00000018;
  undefined8 in_stack_00000020;
  byte in_stack_00000561;
  char in_stack_00000562;
  undefined1 local_438 [256];
  undefined1 local_338 [256];
  undefined1 local_238 [520];
  
  if (in_stack_00000018 != 0) {
    uVar6 = (uint)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31];
    if ((byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32] < 2) {
      if (s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32] == '\x01') {
        (*ram0x0018a668)(local_238,0x200,s__s____s_v_s___s__0018520c);
      }
      else {
        (*ram0x0018a668)(local_238,0x200,s__s____s_v_s_0018521d,in_stack_00000018,in_stack_00000008,
                         in_stack_00000010);
      }
    }
    else {
      (*ram0x0018a668)(local_238,0x200,s__s____s_v_s___s_____d____d___001851ef);
    }
    (*ram0x0018a668)(local_438,0x100,s_file___s_00185229,in_stack_00000020);
    uVar4 = shellui_sce_vsh_shell_settings_1276ce(s_cheat_top_label_00185232,local_238,0x1e);
    sub_127450(uVar4);
    if (*(undefined8 **)
         (s__text__ZN4Mono16Get_Static_Field_00189e06 + (long)(int)uVar6 * 0xa0 + 0x22) ==
        (undefined8 *)0x0) {
      uVar4 = message_element_sce_vsh(s_id_goldhen_cheat_game_not_found_0018526c,
                           s_Cheats_not_found_for_this_TitleI_00185242);
      sub_127450(uVar4);
    }
    else {
      for (puVar7 = (undefined8 *)
                    **(undefined8 **)
                      (s__text__ZN4Mono16Get_Static_Field_00189e06 + (long)(int)uVar6 * 0xa0 + 0x22)
          ; puVar7 != (undefined8 *)0x0; puVar7 = (undefined8 *)*puVar7) {
        cheat_what_how_when(puVar7 + 2);
        uVar4 = shellui_sce_vsh_shell_settings_126eec(puVar7[2],puVar7[3],&DAT_00188e82,puVar7[4],local_438);
        sub_127450(uVar4);
        uVar4 = puVar7[2];
        puVar5 = (undefined4 *)sub_11c085(0x30);
        *puVar5 = 0;
        uVar1 = DAT_0018a948;
        *(undefined1 *)(puVar5 + 4) = 1;
        *(undefined1 **)(puVar5 + 6) = &LAB_0011793f;
        *(undefined8 *)(puVar5 + 8) = 0;
        *(undefined1 **)(puVar5 + 10) = &LAB_0011785b;
        binloader_sub_11bd1f(uVar1,uVar4);
      }
    }
    if (*(long **)(s__text__ZN4Mono16Get_Static_Field_00189e06 + (long)(int)uVar6 * 0xa0 + 0x2a) !=
        (long *)0x0) {
      puVar7 = (undefined8 *)
               **(long **)(s__text__ZN4Mono16Get_Static_Field_00189e06 +
                          (long)(int)uVar6 * 0xa0 + 0x2a);
      iVar2 = 0;
      if (puVar7[2] != 0) {
        iVar2 = (*ram0x0018a668)(local_338,0x100,s_Cheats_by__s_0018528c);
      }
      for (puVar7 = (undefined8 *)*puVar7; puVar7 != (undefined8 *)0x0;
          puVar7 = (undefined8 *)*puVar7) {
        if (puVar7[2] != 0) {
          iVar3 = (*ram0x0018a668)(local_338 + iVar2,(long)(0x100 - iVar2),&DAT_00185299);
          iVar2 = iVar2 + iVar3;
        }
      }
      if (0 < iVar2) {
        uVar4 = shellui_sce_vsh_shell_settings_126e42(s_cheat_bottom_label_0018529e,local_338);
        sub_127450(uVar4);
      }
    }
    if ((1 < in_stack_00000561) && (in_stack_00000562 == '\0')) {
      overlay_frame_scene_prev_cheat(param_1,1);
    }
  }
  return;
}

