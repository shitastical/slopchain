/*
 * GoldHEN 2.4b18.14 reconstruction -- binloader_pay_loader_launch_pad_load
 * address:    0x120930
 * size:       1042 bytes, 247 instructions, 43 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('PayLoader LaunchPad' is referenced only from this function)
 * evidence:   PayLoader LaunchPad | payloader_launchpad#top_label | %s/%s
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// binloader_pay_loader_launch_pad_load @ 00120930
// undefined binloader_pay_loader_launch_pad_load()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void binloader_pay_loader_launch_pad_load(undefined8 param_1)

{
  long lVar1;
  int iVar2;
  int iVar3;
  undefined8 uVar4;
  long lVar5;
  ulong uVar6;
  undefined4 *puVar7;
  undefined4 *puVar8;
  long lVar9;
  undefined4 *puVar10;
  undefined4 *puVar11;
  undefined8 *puVar12;
  undefined4 *puVar13;
  int iVar14;
  bool bVar15;
  byte bVar16;
  int local_784;
  long local_780;
  undefined8 local_760 [5];
  undefined1 local_738 [512];
  undefined1 local_538 [512];
  undefined4 local_338 [194];
  
  bVar16 = 0;
  iVar14 = 0;
  uVar4 = shellui_sce_vsh_shell_settings_1276ce(s_payloader_launchpad_top_label_001878b9,s_PayLoader_LaunchPad_001878a5,0x1e)
  ;
  puVar10 = (undefined4 *)0x0;
  sub_127450(uVar4);
  local_780 = 0;
  local_784 = 0;
  puVar7 = &DAT_00189988;
  puVar12 = local_760;
  for (lVar9 = 10; lVar9 != 0; lVar9 = lVar9 + -1) {
    *(undefined4 *)puVar12 = *puVar7;
    puVar7 = puVar7 + (ulong)bVar16 * -2 + 1;
    puVar12 = (undefined8 *)((long)puVar12 + ((ulong)bVar16 * -2 + 1) * 4);
  }
  do {
    uVar4 = local_760[local_780];
    lVar9 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._39_8_)(uVar4);
    if (lVar9 != 0) {
LAB_001209b6:
      lVar5 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._31_8_)(lVar9);
      if (lVar5 != 0) {
        if (*(char *)(lVar5 + 8) != '\0') {
          lVar1 = lVar5 + 8;
          iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                            (lVar1,s_Unable_to_install_package___d___00187a8f + 0x1e);
          if ((iVar2 != 0) &&
             (iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                                (lVar1,s_Updating_patches____001874e6 + 0x11), iVar2 != 0)) {
            (*ram0x0018a668)(local_338,0x200,s__s__s_00185051,uVar4,lVar1);
            if (*(char *)(lVar5 + 6) == '\0') {
              iVar2 = sub_11c054(local_338,local_538);
              if (iVar2 != 0) goto LAB_001209b6;
              bVar15 = ((ushort)local_538._8_4_ & 0xf000) == 0x8000;
            }
            else {
              bVar15 = *(char *)(lVar5 + 6) == '\b';
            }
            if ((bVar15) &&
               (uVar6 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(lVar1),
               4 < uVar6)) {
              lVar5 = lVar5 + 4 + uVar6;
              iVar2 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._56_8_)
                                (lVar5,s_eboot_bin_00184fb3 + 5);
              if ((iVar2 == 0) ||
                 (iVar2 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._56_8_)
                                    (lVar5,s_SceSysCore_elf_00184f9c + 10), iVar2 == 0)) {
                puVar7 = puVar10;
                if (iVar14 <= local_784) {
                  if (iVar14 == 0) {
                    iVar14 = 10;
                  }
                  else {
                    iVar14 = iVar14 * 2;
                  }
                  puVar7 = (undefined4 *)
                           (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._19_8_)
                                     (puVar10,(long)iVar14 * 0x300);
                  if (puVar7 == (undefined4 *)0x0) goto LAB_00120b27;
                }
                puVar10 = puVar7 + (long)local_784 * 0xc0;
                (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._6_8_)(puVar10,lVar1,0xff);
                *(undefined1 *)((long)puVar10 + 0xff) = 0;
                (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._6_8_)
                          (puVar10 + 0x40,local_338,0x1ff);
                *(undefined1 *)((long)puVar10 + 0x2ff) = 0;
                local_784 = local_784 + 1;
                puVar10 = puVar7;
              }
            }
          }
        }
        goto LAB_001209b6;
      }
LAB_00120b27:
      (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._23_8_)(lVar9);
    }
    local_780 = local_780 + 1;
  } while (local_780 != 5);
  if (puVar10 != (undefined4 *)0x0) {
    iVar14 = 1;
    if (0 < local_784) {
      for (; iVar14 + -1 < local_784 + -1; iVar14 = iVar14 + 1) {
        puVar7 = puVar10;
        for (iVar2 = 0; iVar2 < local_784 - iVar14; iVar2 = iVar2 + 1) {
          puVar8 = puVar7 + 0xc0;
          iVar3 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._56_8_)(puVar7,puVar8);
          if (0 < iVar3) {
            puVar11 = puVar7;
            puVar13 = local_338;
            for (lVar9 = 0xc0; lVar9 != 0; lVar9 = lVar9 + -1) {
              *puVar13 = *puVar11;
              puVar11 = puVar11 + (ulong)bVar16 * -2 + 1;
              puVar13 = puVar13 + (ulong)bVar16 * -2 + 1;
            }
            puVar11 = puVar8;
            for (lVar9 = 0xc0; lVar9 != 0; lVar9 = lVar9 + -1) {
              *puVar7 = *puVar11;
              puVar11 = puVar11 + (ulong)bVar16 * -2 + 1;
              puVar7 = puVar7 + (ulong)bVar16 * -2 + 1;
            }
            puVar7 = local_338;
            puVar11 = puVar8;
            for (lVar9 = 0xc0; lVar9 != 0; lVar9 = lVar9 + -1) {
              *puVar11 = *puVar7;
              puVar7 = puVar7 + (ulong)bVar16 * -2 + 1;
              puVar11 = puVar11 + (ulong)bVar16 * -2 + 1;
            }
          }
          puVar7 = puVar8;
        }
      }
      puVar7 = puVar10 + 0x40;
      iVar14 = 0;
      do {
        iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                          (puVar7,s__user__00185706,6);
        if (iVar2 == 0) {
          (*ram0x0018a668)(local_738,0x200,&DAT_0018529b);
          puVar8 = (undefined4 *)((long)puVar7 + 5);
        }
        else {
          (*ram0x0018a668)(local_738,0x200,s__mnt_s_001878d7,puVar7);
          puVar8 = puVar7;
        }
        (*ram0x0018a668)(local_538,0x200,&DAT_0018529b,puVar8);
        profile_dat(puVar7,local_338);
        puVar8 = puVar7 + -0x40;
        iVar14 = iVar14 + 1;
        puVar7 = puVar7 + 0xc0;
        uVar4 = shellui_sce_vsh_shell_settings(local_738,puVar8,local_538,local_338);
        sub_127450(uVar4);
        puVar8 = (undefined4 *)sub_11c085(0x30);
        uVar4 = DAT_0018a948;
        *puVar8 = 0;
        *(undefined1 *)(puVar8 + 4) = 1;
        *(undefined8 *)(puVar8 + 6) = 0;
        *(undefined8 *)(puVar8 + 8) = 0;
        *(undefined1 **)(puVar8 + 10) = &LAB_001206b9;
        binloader_sub_11bd1f(uVar4,local_738);
      } while (iVar14 < local_784);
      (*ram0x0018a690)(puVar10);
      goto LAB_00120d22;
    }
  }
  if (local_784 == 0) {
    uVar4 = message_element_sce_vsh(s_id_goldhen_payloader_not_found_001878fc,
                         s_No_payloads_found___bin__elf__001878de);
    sub_127450(uVar4);
    return;
  }
LAB_00120d22:
  overlay_frame_scene_square_add(param_1,1);
  return;
}

