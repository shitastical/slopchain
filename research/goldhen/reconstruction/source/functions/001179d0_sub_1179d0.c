/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1179d0
 * address:    0x1179d0
 * size:       139 bytes, 41 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1179d0 @ 001179d0
// undefined sub_1179d0()


undefined8 * sub_1179d0(long *param_1,undefined8 param_2)

{
  long lVar1;
  undefined8 uVar2;
  undefined8 *puVar3;
  
  if ((int)param_1[1] % 10 == 0) {
    lVar1 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._19_8_)
                      (*param_1,(long)((int)param_1[1] + 10) * 0x18);
    *param_1 = lVar1;
  }
  lVar1 = param_1[1];
  *(int *)(param_1 + 1) = (int)lVar1 + 1;
  uVar2 = s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_;
  puVar3 = (undefined8 *)((long)(int)lVar1 * 0x18 + *param_1);
  *(undefined4 *)(puVar3 + 2) = 0;
  lVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
  uVar2 = (*(code *)uVar2)(lVar1 + 1);
  *puVar3 = uVar2;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._14_8_)(uVar2,param_2);
  uVar2 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0xa0);
  puVar3[1] = uVar2;
  return puVar3;
}

