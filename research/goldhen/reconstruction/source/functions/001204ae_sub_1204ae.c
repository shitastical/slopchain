/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1204ae
 * address:    0x1204ae
 * size:       267 bytes, 79 instructions, 12 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1204ae @ 001204ae
// undefined sub_1204ae()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_1204ae(undefined8 param_1,undefined8 param_2)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long lVar5;
  ulong uVar6;
  ulong local_140;
  undefined1 local_138 [264];
  
  sub_11b1a2(0,&local_140);
  if ((local_140 == 0) ||
     (lVar2 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(local_140 * 0x24),
     lVar2 == 0)) {
    return 1;
  }
  sub_11b1a2(lVar2,&local_140);
  uVar6 = 0;
  lVar5 = lVar2;
  do {
    uVar4 = s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_;
    if (local_140 <= uVar6) {
      iVar1 = 0;
LAB_0012054f:
      (*ram0x0018a690)(lVar2);
      if (iVar1 == 0) {
        return 0xffffffff;
      }
      sub_11b1df((long)iVar1,10,0);
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_138,0,0x100);
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._6_8_)(local_138,param_2,0xff);
      uVar4 = sub_11b1df((long)iVar1,0xc,local_138);
      return uVar4;
    }
    uVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_1);
    iVar1 = (*(code *)uVar4)(lVar5,param_1,uVar3);
    if (iVar1 == 0) {
      iVar1 = *(int *)(lVar5 + 0x20);
      goto LAB_0012054f;
    }
    uVar6 = uVar6 + 1;
    lVar5 = lVar5 + 0x24;
  } while( true );
}

