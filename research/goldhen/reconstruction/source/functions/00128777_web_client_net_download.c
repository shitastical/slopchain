/*
 * GoldHEN 2.4b18.14 reconstruction -- web_client_net_download
 * address:    0x128777
 * size:       309 bytes, 86 instructions, 11 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('DownloadFile' is referenced only from this function)
 * evidence:   WebClient | System.Net | DownloadFile
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// web_client_net_download @ 00128777
// undefined web_client_net_download()


ulong web_client_net_download(long param_1,long param_2)

{
  char cVar1;
  uint uVar2;
  long lVar3;
  long lVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 unaff_R12;
  undefined7 uVar8;
  ulong uVar7;
  long local_50;
  undefined8 local_48;
  undefined8 local_40;
  
  uVar8 = (undefined7)((ulong)unaff_R12 >> 8);
  uVar7 = CONCAT71(uVar8,param_1 == 0 || param_2 == 0);
  if (param_1 != 0 && param_2 != 0) {
    lVar3 = overlay_sub_11e562(DAT_0018a970,s_System_Net_00188cf8,s_WebClient_00188d92);
    if (lVar3 != 0) {
      lVar4 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._37_8_)
                        (lVar3,s_DownloadFile_00188e31,2);
      if (lVar4 != 0) {
        uVar5 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a43d._19_8_)(DAT_0018a9d0,lVar3);
        uVar6 = overlay_sub_11e5a2(param_1);
        local_40 = overlay_sub_11e5a2(param_2);
        local_50 = 0;
        local_48 = uVar6;
        (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._17_8_)
                  (lVar4,uVar5,&local_48,&local_50);
        if (local_50 == 0) {
          uVar7 = CONCAT71(uVar8,1);
        }
        else {
          uVar5 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._31_8_)(local_50,0);
          uVar5 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(uVar5);
          cVar1 = certificate_verify(uVar5);
          if ((cVar1 == '\0') || (DAT_001e4da0 != '\0')) {
            (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(uVar5);
          }
          else {
            (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)();
            web_client_ssl_bypass_init();
            uVar2 = web_client_net_download(param_1,param_2);
            uVar7 = (ulong)uVar2;
          }
        }
        goto LAB_0012889a;
      }
    }
  }
  uVar7 = 0;
LAB_0012889a:
  return uVar7 & 0xffffffff;
}

