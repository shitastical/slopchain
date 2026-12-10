/*
 * GoldHEN 2.4b18.14 reconstruction -- disc
 * address:    0x123304
 * size:       132 bytes, 37 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('/disc' is referenced only from this function)
 * evidence:   /disc
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// disc @ 00123304
// undefined disc()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void disc(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  long lVar1;
  int iVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long lVar5;
  long lVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  undefined1 auStack_c38 [1024];
  undefined1 auStack_838 [1024];
  undefined1 auStack_438 [1032];
  
  uVar3 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(param_2);
  uVar4 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(param_3);
  iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)(uVar3,s__disc_00188238);
  if (iVar2 != 0) {
    lVar5 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._39_8_)(uVar3);
    if (lVar5 != 0) {
      while( true ) {
        lVar6 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._31_8_)(lVar5);
        if (lVar6 == 0) break;
        if (*(char *)(lVar6 + 6) == '\x04') {
          lVar1 = lVar6 + 8;
          iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                            (lVar1,s_Unable_to_install_package___d___00187a8f + 0x1e);
          if (iVar2 != 0) {
            iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                              (lVar1,s_Updating_patches____001874e6 + 0x11);
            if (iVar2 != 0) {
              iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                                (lVar1,s__RECYCLE_BIN_0018823e);
              if ((iVar2 != 0) && (*(char *)(lVar6 + 8) != '.')) {
                (*ram0x0018a668)(auStack_838,0x400,s__s__s_00185051,uVar3,lVar1);
                (*ram0x0018a668)(auStack_438,0x400,s__s__s_00185051,uVar4,lVar1);
                (*ram0x0018a668)(auStack_c38,0x400,s__s__ignore_0018824b,auStack_838);
                iVar2 = config_sub_127b12(auStack_c38);
                if (iVar2 == 0) {
                  uVar7 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a43d._11_8_)
                                    (DAT_0018a9d0,auStack_838);
                  uVar8 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a43d._11_8_)
                                    (DAT_0018a9d0,auStack_438);
                  (**(code **)(DAT_0018ab20 + 8))(param_1,uVar7,uVar8);
                  disc(param_1,uVar7,uVar8);
                }
              }
            }
          }
        }
      }
      (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._23_8_)(lVar5);
      (*ram0x0018a690)(0);
    }
  }
  (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(uVar3);
                    /* WARNING: Could not recover jumptable at 0x001234c1. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(uVar4);
  return;
}

