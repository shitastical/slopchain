/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_top_label_gold
 * address:    0x119a4c
 * size:       1253 bytes, 287 instructions, 59 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('/user/data/GoldHEN/patches/xml/%s.xml' is referenced only from this function)
 * evidence:   %s - %s v%s | cheat#top_label | /user/data/GoldHEN/patches/xml/%s.xml
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_top_label_gold @ 00119a4c
// undefined cheat_top_label_gold()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void cheat_top_label_gold(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined8 uVar4;
  long lVar5;
  long lVar6;
  undefined8 *puVar7;
  long lVar8;
  long lVar9;
  long lVar10;
  long lVar11;
  long lVar12;
  long lVar13;
  long lVar14;
  long lVar15;
  long lVar16;
  undefined4 *puVar17;
  long lVar18;
  char *pcVar19;
  byte bVar20;
  long in_stack_00000008;
  long in_stack_00000010;
  undefined8 in_stack_00000018;
  undefined8 in_stack_00000020;
  long local_680;
  undefined8 local_660;
  undefined8 local_658;
  undefined1 local_64b [19];
  undefined1 local_638 [256];
  undefined1 local_538 [256];
  undefined1 local_438 [512];
  undefined8 local_238;
  undefined4 local_230 [128];
  
  bVar20 = 0;
  if (in_stack_00000008 == 0) {
    return;
  }
  (*ram0x0018a668)(local_438,0x200,s__s____s_v_s_0018521d,in_stack_00000018,in_stack_00000008,
                   in_stack_00000010);
  uVar4 = shellui_sce_vsh_shell_settings_1276ce(s_cheat_top_label_00185232,local_438,0x1e);
  sub_127450(uVar4);
  (*ram0x0018a668)(local_638,0x100,s__user_data_GoldHEN_patches_xml___00185763,in_stack_00000008);
  local_660 = 0;
  local_658 = 0;
  iVar1 = cheat_sub_127b39(local_638,&local_660,&local_658,0);
  if (iVar1 != 0) {
    goldhen_patch_game_patches();
    return;
  }
  lVar5 = cheat_sub_12a19c(local_660,local_658);
  if (lVar5 == 0) {
    goldhen_patch_game_patches();
    goto LAB_00119f14;
  }
  (*ram0x0018a668)(local_538,0x100,s_file___s_00185229,in_stack_00000020);
  lVar6 = cheat_sub_129a47(lVar5);
  if (lVar6 == 0) {
LAB_00119b7b:
    goldhen_patch_game_patches();
  }
  else {
    iVar2 = cheat_sub_129a61(lVar6);
    iVar1 = 0;
    for (local_680 = 0; (int)local_680 < iVar2; local_680 = local_680 + 1) {
      uVar4 = cheat_sub_129a78(lVar6,local_680);
      puVar7 = (undefined8 *)cheat_sub_129a50(uVar4);
      iVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                        (*puVar7,s_Metadata_00185789,puVar7[1]);
      if (iVar3 == 0) {
        lVar8 = cheat_sub_12a323(uVar4,s_SecondTitle_00188771 + 6);
        lVar9 = cheat_sub_12a323(uVar4,s_sceKernelGetThreadName_00185d27 + 0x12);
        lVar10 = cheat_sub_12a323(uVar4,&DAT_00185792);
        lVar11 = cheat_sub_12a323(uVar4,s_Author_00185799);
        lVar12 = cheat_sub_12a323(uVar4,s_AppElf_001857a0);
        lVar13 = cheat_sub_12a323(uVar4,&DAT_001857a7);
        if ((lVar10 == 0) ||
           ((iVar3 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._56_8_)
                               (lVar10,&DAT_001857ac), iVar3 != 0 &&
            ((in_stack_00000010 == 0 ||
             (iVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                                (lVar10,in_stack_00000010), iVar3 != 0)))))) {
          if (lVar8 != 0) {
            (*ram0x0018a690)(lVar8);
          }
          if (lVar9 != 0) {
            (*ram0x0018a690)(lVar9);
          }
          if (lVar10 != 0) {
            (*ram0x0018a690)(lVar10);
          }
          if (lVar11 != 0) {
            (*ram0x0018a690)(lVar11);
          }
          lVar16 = lVar13;
          if (lVar12 != 0) {
            (*ram0x0018a690)(lVar12);
          }
        }
        else {
          uVar4 = sub_119990(lVar8,lVar9,lVar10,local_638,lVar12);
          lVar14 = sub_11985e(lVar9);
          lVar15 = sub_11985e(lVar13);
          lVar16 = sub_11985e(lVar11);
          (*ram0x0018a668)(local_64b,0x13,s_0x_016lx_001857b1,uVar4);
          puVar17 = local_230;
          for (lVar18 = 0x7e; lVar18 != 0; lVar18 = lVar18 + -1) {
            *puVar17 = 0;
            puVar17 = puVar17 + (ulong)bVar20 * -2 + 1;
          }
          local_238 = 0;
          if ((lVar15 == 0) || (lVar16 == 0)) {
            if ((lVar15 != 0) || (lVar16 == 0)) {
              if ((lVar16 != 0) || (lVar15 == 0)) goto LAB_00119df2;
              pcVar19 = &DAT_0018529b;
              lVar18 = lVar15;
            }
            else {
              pcVar19 = s__s_Author___s_001857ba + 3;
              lVar18 = lVar16;
            }
            (*ram0x0018a668)(&local_238,0x200,pcVar19,lVar18);
          }
          else {
            (*ram0x0018a668)(&local_238,0x200,s__s_Author___s_001857ba,lVar15,lVar16);
          }
LAB_00119df2:
          uVar4 = shellui_sce_vsh_shell_settings_126eec(local_64b,lVar14,0,&local_238,local_538);
          iVar1 = iVar1 + 1;
          sub_127450(uVar4);
          puVar17 = (undefined4 *)sub_11c085(0x30);
          *puVar17 = 0;
          uVar4 = DAT_0018a948;
          *(undefined1 *)(puVar17 + 4) = 1;
          *(undefined1 **)(puVar17 + 6) = &LAB_0011a129;
          *(undefined8 *)(puVar17 + 8) = 0;
          *(undefined1 **)(puVar17 + 10) = &LAB_0011a03f;
          binloader_sub_11bd1f(uVar4,local_64b);
          if (lVar8 != 0) {
            (*ram0x0018a690)(lVar8);
          }
          if (lVar9 != 0) {
            (*ram0x0018a690)(lVar9);
          }
          (*ram0x0018a690)(lVar10);
          if (lVar11 != 0) {
            (*ram0x0018a690)(lVar11);
          }
          if (lVar12 != 0) {
            (*ram0x0018a690)(lVar12);
          }
          if (lVar13 != 0) {
            (*ram0x0018a690)(lVar13);
          }
          if (lVar14 != 0) {
            (*ram0x0018a690)(lVar14);
          }
          if (lVar15 != 0) {
            (*ram0x0018a690)(lVar15);
          }
        }
        if (lVar16 != 0) {
          (*unique0x1000059e)(lVar16);
        }
      }
    }
    if (iVar1 == 0) goto LAB_00119b7b;
  }
  cheat_sub_129a18(lVar5,0);
LAB_00119f14:
  (*ram0x0018a690)(local_660);
  return;
}

