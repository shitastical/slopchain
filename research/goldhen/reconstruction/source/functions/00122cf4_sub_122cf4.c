/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_122cf4
 * address:    0x122cf4
 * size:       206 bytes, 52 instructions, 9 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_122cf4 @ 00122cf4
// undefined sub_122cf4()


undefined8 sub_122cf4(void)

{
  long lVar1;
  int iVar2;
  undefined8 uVar3;
  ulong uVar4;
  undefined1 *puVar5;
  undefined1 auStack_28 [8];
  undefined8 local_20;
  
  puVar5 = auStack_28;
  uVar3 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)();
  iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (uVar3,s_psmodalwebbrowser_load_address_F_001866d6 + 0x72);
  if (iVar2 == 0) {
    uVar4 = (long)DAT_0016a150 + 0xf;
    for (; puVar5 != auStack_28 + -(uVar4 & 0xfffffffffffff000); puVar5 = puVar5 + -0x1000) {
      *(undefined8 *)(puVar5 + -8) = *(undefined8 *)(puVar5 + -8);
    }
    uVar4 = (ulong)((uint)uVar4 & 0xff0);
    lVar1 = -uVar4;
    if (uVar4 != 0) {
      *(undefined8 *)(puVar5 + -8) = *(undefined8 *)(puVar5 + -8);
    }
    *(undefined8 *)(puVar5 + lVar1 + -8) = 0x122d7f;
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
              ((long)puVar5 + lVar1,&DAT_00145ea0,(long)DAT_0016a150);
    *(undefined8 *)(puVar5 + lVar1 + -8) = 0x122d8f;
    local_20 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a43d._11_8_)
                         (DAT_0018a9d0,(long)puVar5 + lVar1);
  }
  else {
    local_20 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a43d._11_8_)
                         (DAT_0018a9d0,&DAT_00188e82);
  }
  (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(uVar3);
  return local_20;
}

