/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_128110
 * address:    0x128110
 * size:       203 bytes, 63 instructions, 8 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_128110 @ 00128110
// undefined sub_128110()


undefined1  [16] sub_128110(int *param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  long lVar1;
  int iVar2;
  long lVar3;
  long lVar4;
  long lVar5;
  undefined8 uVar6;
  undefined1 auVar7 [16];
  
  *param_1 = 0;
  lVar3 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._39_8_)(s__user_app__00188ca3);
  lVar5 = 0;
  lVar4 = 0;
  if (lVar3 != 0) {
    while( true ) {
      lVar4 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._31_8_)(lVar3);
      if (lVar4 == 0) break;
      lVar1 = lVar4 + 8;
      iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                        (lVar1,s_Unable_to_install_package___d___00187a8f + 0x1e);
      if (iVar2 != 0) {
        iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                          (lVar1,s_Updating_patches____001874e6 + 0x11);
        if ((iVar2 != 0) && (*(char *)(lVar4 + 6) == '\x04')) {
          lVar5 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._19_8_)
                            (lVar5,(long)(*param_1 + 1) << 3);
          uVar6 = s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_;
          iVar2 = *param_1;
          *param_1 = iVar2 + 1;
          uVar6 = (*(code *)uVar6)(lVar1);
          *(undefined8 *)(lVar5 + (long)iVar2 * 8) = uVar6;
        }
      }
    }
    (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._23_8_)(lVar3);
    lVar4 = lVar5;
  }
  auVar7._8_8_ = param_4;
  auVar7._0_8_ = lVar4;
  return auVar7;
}

