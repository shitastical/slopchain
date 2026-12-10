/*
 * GoldHEN 2.4b18.14 reconstruction -- update_accept_vnd_github_sha
 * address:    0x12864f
 * size:       296 bytes, 77 instructions, 12 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('Accept: application/vnd.github.VERSION.sha' is referenced only from this function)
 * evidence:   Accept: application/vnd.github.VERSION.sha | %127[^
]

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// update_accept_vnd_github_sha @ 0012864f
// undefined update_accept_vnd_github_sha()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 update_accept_vnd_github_sha(undefined8 param_1,undefined8 param_2)

{
  int iVar1;
  long lVar2;
  long lVar3;
  undefined1 *puVar4;
  undefined4 uVar5;
  undefined1 auStack_4a8 [128];
  undefined1 local_428 [1032];
  
  uVar5 = 0xffffffff;
  lVar2 = net_web_client_get(param_1,s_Accept__application_vnd_github_V_00188dfc);
  if (lVar2 != 0) {
    lVar3 = (*ram0x0018a580)(param_2,&DAT_00185797);
    if (lVar3 != 0) {
      iVar1 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._16_8_)
                        (lVar3,s__127_____00188e27,auStack_4a8);
      if ((iVar1 == 1) &&
         (iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)(auStack_4a8,lVar2),
         iVar1 == 0)) {
        (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._40_8_)(lVar3);
        (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(lVar2);
        return 0;
      }
      (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._40_8_)(lVar3);
    }
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._6_8_)(local_428,param_2,0x400);
    puVar4 = (undefined1 *)
             (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._16_8_)(local_428,0x2f);
    if (puVar4 != (undefined1 *)0x0) {
      *puVar4 = 0;
      mount_sub_127a03(local_428);
    }
    lVar3 = (*ram0x0018a580)(param_2,s_mono_method_desc_new_001862ff + 0x13);
    if (lVar3 != 0) {
      (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._11_8_)
                (lVar3,s__s____s_001852bb + 5,lVar2);
      (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._40_8_)(lVar3);
    }
    uVar5 = 1;
    (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(lVar2);
  }
  return uVar5;
}

