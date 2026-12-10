/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_117ae8
 * address:    0x117ae8
 * size:       161 bytes, 49 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_117ae8 @ 00117ae8
// undefined sub_117ae8()


void sub_117ae8(long param_1,undefined8 param_2,undefined8 param_3)

{
  int iVar1;
  undefined8 uVar2;
  long lVar3;
  undefined8 uVar4;
  undefined8 *puVar5;
  
  if (*(int *)(param_1 + 0x10) % 10 == 0) {
    uVar2 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._19_8_)
                      (*(undefined8 *)(param_1 + 8),(long)(*(int *)(param_1 + 0x10) + 10) << 4);
    *(undefined8 *)(param_1 + 8) = uVar2;
  }
  iVar1 = *(int *)(param_1 + 0x10);
  *(int *)(param_1 + 0x10) = iVar1 + 1;
  uVar2 = s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_;
  puVar5 = (undefined8 *)((long)iVar1 * 0x10 + *(long *)(param_1 + 8));
  lVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
  uVar4 = (*(code *)uVar2)(lVar3 + 1);
  uVar2 = s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_;
  *puVar5 = uVar4;
  lVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_3);
  uVar2 = (*(code *)uVar2)(lVar3 + 1);
  puVar5[1] = uVar2;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._14_8_)(*puVar5,param_2);
                    /* WARNING: Could not recover jumptable at 0x00117b83. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._14_8_)(puVar5[1],param_3);
  return;
}

