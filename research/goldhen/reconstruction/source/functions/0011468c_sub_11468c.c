/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11468c
 * address:    0x11468c
 * size:       366 bytes, 98 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11468c @ 0011468c
// undefined sub_11468c()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long sub_11468c(undefined8 param_1,undefined8 param_2,undefined8 param_3,int *param_4)

{
  int iVar1;
  int iVar2;
  long lVar3;
  undefined8 uVar4;
  undefined1 local_238 [256];
  undefined1 local_138 [264];
  
  *param_4 = 0;
  (*ram0x0018a668)(local_238,0x100,s__s_s_s_s_s_0018570d + 6,param_2,param_3);
  (*ram0x0018a668)(local_138,0x100,s__s_s_s_s_s_0018570d + 6,param_1,local_238);
  iVar1 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._14_8_)(local_138,0);
  lVar3 = 0;
  if (iVar1 == 0) {
    lVar3 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._19_8_)
                      (0,(long)(*param_4 + 1) << 3);
    iVar1 = *param_4;
    uVar4 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(local_238);
    *(undefined8 *)(lVar3 + (long)iVar1 * 8) = uVar4;
    *param_4 = *param_4 + 1;
  }
  iVar1 = 2;
  do {
    (*ram0x0018a668)(local_238,0x100,s__s__d_s_00184fab,param_2,iVar1,param_3);
    (*ram0x0018a668)(local_138,0x100,s__s_s_s_s_s_0018570d + 6,param_1,local_238);
    iVar2 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._14_8_)(local_138,0);
    if (iVar2 == 0) {
      lVar3 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._19_8_)
                        (lVar3,(long)(*param_4 + 1) << 3);
      iVar2 = *param_4;
      uVar4 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(local_238);
      *(undefined8 *)(lVar3 + (long)iVar2 * 8) = uVar4;
      *param_4 = *param_4 + 1;
    }
    iVar1 = iVar1 + 1;
  } while (iVar1 != 9);
  return lVar3;
}

