/*
 * GoldHEN 2.4b18.14 reconstruction -- mount_sub_127c32
 * address:    0x127c32
 * size:       248 bytes, 73 instructions, 16 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   mount
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// mount_sub_127c32 @ 00127c32
// undefined mount_sub_127c32()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 mount_sub_127c32(undefined8 param_1,undefined8 param_2,char param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  long lVar4;
  undefined1 local_70 [80];
  
  if (param_3 != '\0') {
    sub_11b1fb(3,local_70);
  }
  iVar1 = (*ram0x0018a8b8)(param_1,0,0x1ff);
  if (-1 < iVar1) {
    iVar2 = (*ram0x0018a8b8)(param_2,0x202,0x1ff);
    if (-1 < iVar2) {
      lVar4 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0xffff);
      while (iVar3 = (*ram0x0018a8b0)(iVar1,lVar4,0xffff), iVar3 != 0) {
        (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._78_8_)(iVar2,lVar4);
      }
      if (lVar4 != 0) {
        (*ram0x0018a690)(lVar4);
      }
      (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._70_8_)(iVar1);
      (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._70_8_)(iVar2);
      if (param_3 == '\0') {
        return 1;
      }
      sub_11b1fb(8,local_70);
      return 1;
    }
    (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._70_8_)(iVar1);
  }
  if (param_3 != '\0') {
    sub_11b1fb(8,local_70);
  }
  return 0;
}

