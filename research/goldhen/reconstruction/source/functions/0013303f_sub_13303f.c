/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_13303f
 * address:    0x13303f
 * size:       282 bytes, 85 instructions, 10 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_13303f @ 0013303f
// undefined sub_13303f()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4
sub_13303f(long param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
            undefined2 param_5,undefined4 param_6,undefined4 param_7)

{
  int iVar1;
  undefined4 uVar2;
  long lVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 local_b8;
  undefined1 local_b0 [40];
  undefined8 local_88;
  
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_b8,0,8);
  iVar1 = sub_11c054(param_3,local_b0);
  if (iVar1 == 0) {
    local_b8 = local_88;
    lVar3 = (*ram0x0018a580)(param_3,&DAT_00188e87);
    if (lVar3 != 0) {
      (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._27_8_)(lVar3,0,2);
      uVar4 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._43_8_)(lVar3);
      uVar5 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._27_8_)(lVar3,0,0);
      uVar2 = sub_132ffc(param_1,param_2,lVar3,uVar4,&local_b8,param_4,param_5,param_6,param_7,0,0
                           ,0,0,uVar5);
      (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._40_8_)(lVar3);
      return uVar2;
    }
    if (param_1 != 0) {
      *(undefined4 *)(param_1 + 0x1c) = 0x11;
      return 0;
    }
  }
  else if (param_1 != 0) {
    *(undefined4 *)(param_1 + 0x1c) = 0x17;
  }
  return 0;
}

