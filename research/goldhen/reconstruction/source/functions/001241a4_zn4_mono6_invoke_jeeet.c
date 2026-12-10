/*
 * GoldHEN 2.4b18.14 reconstruction -- zn4_mono6_invoke_jeeet
 * address:    0x1241a4
 * size:       377 bytes, 104 instructions, 17 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   .text._ZN4Mono6InvokeIfJEEET_PvP10_MonoClassP10MonoObjectPKcDpT0_
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// zn4_mono6_invoke_jeeet @ 001241a4
// undefined zn4_mono6_invoke_jeeet()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void zn4_mono6_invoke_jeeet(long param_1,long param_2,undefined8 param_3)

{
  undefined4 *puVar1;
  ulong *puVar2;
  int iVar3;
  undefined4 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  double dVar8;
  int *local_40 [2];
  
  uVar7 = s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_;
  if ((param_1 != 0) && (param_2 != 0)) {
    uVar5 = overlay_sub_138095(param_2,s_Show_TitleId_00187d64 + 10);
    uVar5 = (*(code *)uVar7)(uVar5);
    uVar7 = s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_;
    uVar6 = overlay_sub_138095(param_2,s_GetValue_0018701e + 3);
    uVar7 = (*(code *)uVar7)(uVar6);
    local_40[0] = (int *)sub_11c085(0x30);
    iVar3 = sub_11be38(DAT_0018a948,uVar5,local_40);
    if (iVar3 == 0) {
      iVar3 = *local_40[0];
      if (iVar3 == 1) {
        iVar3 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._8_8_)(uVar7);
        *(bool *)*(undefined8 *)(local_40[0] + 2) = 0 < iVar3;
      }
      else if (iVar3 == 2) {
        puVar1 = *(undefined4 **)(local_40[0] + 2);
        uVar4 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._8_8_)(uVar7);
        *puVar1 = uVar4;
      }
      else if (iVar3 == 3) {
        dVar8 = (double)(*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._0_8_)(uVar7);
        puVar2 = *(ulong **)(local_40[0] + 2);
        if (_DAT_00188780 <= dVar8) {
          *puVar2 = (long)(dVar8 - _DAT_00188780);
          *puVar2 = *puVar2 ^ 0x8000000000000000;
        }
        else {
          *puVar2 = (long)dVar8;
        }
      }
      else if (iVar3 == 4) {
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._14_8_)
                  (*(undefined8 *)(local_40[0] + 2),uVar7);
      }
      if (*(code **)(local_40[0] + 10) != (code *)0x0) {
        (**(code **)(local_40[0] + 10))(param_1,param_2,param_3);
      }
    }
    (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(uVar5);
    (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(uVar7);
  }
  sub_122f14(*(undefined8 *)(DAT_0018ab78 + 8),param_1,param_2,param_3);
  return;
}

