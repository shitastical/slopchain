/*
 * GoldHEN 2.4b18.14 reconstruction -- net_web_client_get
 * address:    0x128378
 * size:       727 bytes, 170 instructions, 22 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('get_Headers' is referenced only from this function)
 * evidence:   System.Net | WebClient | get_Headers
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// net_web_client_get @ 00128378
// undefined net_web_client_get()


undefined8 net_web_client_get(long param_1,char *param_2)

{
  char cVar1;
  long lVar2;
  undefined8 uVar3;
  long lVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  long local_58;
  undefined8 local_50;
  undefined8 local_48;
  undefined8 local_40 [2];
  
  if (param_1 != 0) {
    local_58 = 0;
    lVar2 = overlay_sub_11e562(DAT_0018a970,s_System_Net_00188cf8,s_WebClient_00188d92);
    if (lVar2 != 0) {
      uVar3 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a43d._19_8_)(DAT_0018a9d0,lVar2);
      lVar4 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._37_8_)
                        (lVar2,s_get_Headers_00188d9c,0);
      if (lVar4 != 0) {
        local_58 = 0;
        uVar5 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._17_8_)
                          (lVar4,uVar3,0,&local_58);
        if ((local_58 == 0) &&
           (lVar4 = overlay_sub_11e562(DAT_0018a970,s_System_Net_00188cf8,s_WebHeaderCollection_00188da8),
           lVar4 != 0)) {
          uVar6 = overlay_sub_11e562(DAT_0018a9a0,s_System_Text_00188dbc,s_set_Encoding_00188dd1 + 4);
          uVar6 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._37_8_)
                            (uVar6,s_get_UTF8_00188dc8,0);
          local_58 = 0;
          local_50 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._17_8_)
                               (uVar6,0,0,&local_58);
          if (local_58 == 0) {
            uVar6 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._37_8_)
                              (lVar2,s_set_Encoding_00188dd1,1);
            local_58 = 0;
            (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._17_8_)
                      (uVar6,uVar3,&local_50,&local_58);
            if ((local_58 == 0) &&
               (lVar4 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._37_8_)
                                  (lVar4,s_BootAndAdd_00187032 + 7,1), lVar4 != 0)) {
              local_48 = overlay_sub_11e5a2(s_User_Agent_PS4_00188dde);
              local_58 = 0;
              (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._17_8_)
                        (lVar4,uVar5,&local_48,&local_58);
              if (local_58 == 0) {
                if ((param_2 != (char *)0x0) && (*param_2 != '\0')) {
                  local_40[0] = overlay_sub_11e5a2(param_2);
                  local_58 = 0;
                  (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._17_8_)
                            (lVar4,uVar5,local_40,&local_58);
                  if (local_58 != 0) {
                    return 0;
                  }
                }
                lVar2 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._37_8_)
                                  (lVar2,s_DownloadString_00188ded,1);
                if (lVar2 != 0) {
                  local_40[0] = overlay_sub_11e5a2(param_1);
                  local_58 = 0;
                  uVar3 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._17_8_)
                                    (lVar2,uVar3,local_40,&local_58);
                  if (local_58 == 0) {
                    uVar3 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(uVar3);
                    return uVar3;
                  }
                  uVar3 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._31_8_)(local_58,0);
                  uVar3 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(uVar3);
                  cVar1 = certificate_verify(uVar3);
                  if ((cVar1 != '\0') && (DAT_001e4da0 == '\0')) {
                    (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)();
                    web_client_ssl_bypass_init();
                    uVar3 = net_web_client_get(param_1,param_2);
                    return uVar3;
                  }
                  (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(uVar3);
                  return 0;
                }
              }
            }
          }
        }
      }
    }
  }
  return 0;
}

