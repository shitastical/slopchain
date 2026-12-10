/*
 * GoldHEN 2.4b18.14 reconstruction -- update_accept_vnd_github_json_parse
 * address:    0x11f170
 * size:       239 bytes, 64 instructions, 14 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('Accept: application/vnd.github.v3+json' is referenced only from this function)
 * evidence:   Accept: application/vnd.github.v3+json | https://api.github.com/repos/illusion0001/PS4-PS5-Game-Patch/releases/latest | assets
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// update_accept_vnd_github_json_parse @ 0011f170
// undefined update_accept_vnd_github_json_parse()


undefined8 update_accept_vnd_github_json_parse(void)

{
  int iVar1;
  long lVar2;
  long lVar3;
  undefined8 uVar4;
  undefined8 *puVar5;
  undefined1 auStack_2818 [10240];
  
  lVar2 = net_web_client_get(s_https___api_github_com_repos_ill_001873d6,
                       s_Accept__application_vnd_github_v_001873af);
  uVar4 = 0;
  if (lVar2 != 0) {
    lVar3 = sub_1296b5(lVar2,auStack_2818,0x100);
    if (lVar3 != 0) {
      lVar3 = sub_1292ba(lVar3,s_assets_00187423);
      if ((lVar3 != 0) && (*(int *)(lVar3 + 0x20) == 1)) {
        for (puVar5 = *(undefined8 **)(lVar3 + 0x10); puVar5 != (undefined8 *)0x0;
            puVar5 = (undefined8 *)*puVar5) {
          lVar3 = sub_129312(puVar5,s_mono_class_get_field_from_name_001860f4 + 0x1a);
          if (lVar3 != 0) {
            iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                              (lVar3,s__mnt_usb0_UPDATE_patch1_zip_0018751c + 0x11);
            if (iVar1 == 0) {
              lVar3 = sub_129312(puVar5,s_browser_download_url_0018742a);
              if (lVar3 != 0) {
                uVar4 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(lVar3);
                goto LAB_0011f244;
              }
            }
          }
        }
      }
    }
    uVar4 = 0;
LAB_0011f244:
    (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(lVar2);
  }
  return uVar4;
}

