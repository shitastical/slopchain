/*
 * GoldHEN 2.4b18.14 reconstruction -- zn4_mono6_invoke_ip10_117f4c
 * address:    0x117f4c
 * size:       250 bytes, 75 instructions, 14 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('[%s]\n' is referenced only from this function)
 * evidence:   [%s]
 | %s = %s
 | .text._ZN4Mono6InvokeIP10MonoObjectJPvEEET_S3_P10_MonoClassS2_PKcDpT0_
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// zn4_mono6_invoke_ip10_117f4c @ 00117f4c
// undefined zn4_mono6_invoke_ip10_117f4c()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16]
zn4_mono6_invoke_ip10_117f4c(long *param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  int iVar1;
  undefined4 uVar2;
  long lVar3;
  undefined8 *puVar4;
  undefined8 uVar5;
  long lVar6;
  char *pcVar7;
  undefined8 *puVar8;
  long lVar9;
  undefined1 auVar10 [16];
  
  lVar3 = (*ram0x0018a580)(param_2,&DAT_001852b8);
  lVar6 = 0;
  if (lVar3 == 0) {
    uVar5 = 0;
  }
  else {
    for (; (int)lVar6 < (int)param_1[1]; lVar6 = lVar6 + 1) {
      pcVar7 = &DAT_001852b1;
      puVar8 = (undefined8 *)(lVar6 * 0x18 + *param_1);
      if ((int)lVar6 == 0) {
        pcVar7 = s___s__001852b2;
      }
      (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._11_8_)(lVar3,pcVar7,*puVar8);
      for (lVar9 = 0; (int)lVar9 < *(int *)(puVar8 + 2); lVar9 = lVar9 + 1) {
        puVar4 = (undefined8 *)(lVar9 * 0x10 + puVar8[1]);
        pcVar7 = (char *)*puVar4;
        if (*pcVar7 == ';') {
          (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._11_8_)
                    (lVar3,s__s____s_001852bb + 5);
        }
        else {
          (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._11_8_)
                    (lVar3,s__s____s_001852bb,pcVar7,puVar4[1]);
        }
      }
    }
    iVar1 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._8_8_)(lVar3);
    uVar5 = s__text__ZN4Mono12Set_PropertyINS__0018a85a._38_8_;
    if (iVar1 == 0) {
      uVar2 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._0_8_)(lVar3);
      (*(code *)uVar5)(uVar2);
    }
    uVar5 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._40_8_)(lVar3);
    uVar5 = CONCAT71((int7)((ulong)uVar5 >> 8),1);
  }
  auVar10._8_8_ = param_4;
  auVar10._0_8_ = uVar5;
  return auVar10;
}

