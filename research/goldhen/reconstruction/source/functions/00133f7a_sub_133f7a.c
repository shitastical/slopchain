/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_133f7a
 * address:    0x133f7a
 * size:       281 bytes, 76 instructions, 13 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_133f7a @ 00133f7a
// undefined sub_133f7a()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_133f7a(long param_1,undefined8 param_2,ulong param_3,uint param_4)

{
  undefined8 uVar1;
  long lVar2;
  ulong uVar3;
  undefined *puVar4;
  ulong uVar5;
  undefined1 local_1028 [4096];
  
  *(code **)(param_1 + 0x50) = sub_12bcfb;
  *(undefined8 *)(param_1 + 0x58) = 0;
  if ((param_4 & 0x8000) != 0) {
    *(code **)(param_1 + 0x48) = sub_12ba68;
  }
  *(long *)(param_1 + 0x60) = param_1;
  uVar1 = sub_131933(param_1,param_3,param_4);
  if ((int)uVar1 != 0) {
    puVar4 = &DAT_00188e8e;
    if ((param_4 & 0x8000) == 0) {
      puVar4 = &DAT_00188e92;
    }
    lVar2 = (*ram0x0018a580)(param_2,puVar4);
    if (lVar2 == 0) {
      sub_133f6c(param_1);
      *(undefined4 *)(param_1 + 0x1c) = 0x11;
LAB_00134072:
      uVar1 = 0;
    }
    else {
      *(long *)(*(long *)(param_1 + 0x68) + 0x70) = lVar2;
      uVar1 = 1;
      *(undefined4 *)(param_1 + 0x18) = 4;
      if (param_3 != 0) {
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_1028,0,0x1000);
        lVar2 = 0;
        do {
          uVar5 = 0x1000;
          if (param_3 < 0x1001) {
            uVar5 = param_3;
          }
          uVar3 = (**(code **)(param_1 + 0x50))
                            (*(undefined8 *)(param_1 + 0x60),lVar2,local_1028,uVar5);
          if (uVar3 != uVar5) {
            sub_133f6c(param_1);
            *(undefined4 *)(param_1 + 0x1c) = 0x13;
            goto LAB_00134072;
          }
          lVar2 = lVar2 + uVar3;
          param_3 = param_3 - uVar3;
        } while (param_3 != 0);
        uVar1 = 1;
      }
    }
  }
  return uVar1;
}

