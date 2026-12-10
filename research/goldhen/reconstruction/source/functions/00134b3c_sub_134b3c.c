/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_134b3c
 * address:    0x134b3c
 * size:       241 bytes, 78 instructions, 15 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_134b3c @ 00134b3c
// undefined sub_134b3c()


long sub_134b3c(long param_1,long param_2,undefined8 param_3,undefined8 *param_4,uint param_5,
                 undefined4 *param_6)

{
  int iVar1;
  long lVar2;
  undefined4 local_ac;
  undefined1 local_a8 [28];
  undefined4 local_8c;
  
  if (param_4 != (undefined8 *)0x0) {
    *param_4 = 0;
  }
  if ((param_1 == 0) || (param_2 == 0)) {
    if (param_6 != (undefined4 *)0x0) {
      *param_6 = 0x18;
    }
  }
  else {
    sub_1309e2(local_a8);
    iVar1 = sub_130b22(local_a8,param_1,param_5 | 0x800,0,0);
    if (iVar1 != 0) {
      lVar2 = 0;
      iVar1 = sub_131239(local_a8,param_2,param_3,param_5,&local_ac);
      if (iVar1 != 0) {
        lVar2 = sub_134a12(local_a8,local_ac,param_4,param_5);
      }
      sub_12b92b(local_a8,lVar2 != 0);
      if (param_6 == (undefined4 *)0x0) {
        return lVar2;
      }
      *param_6 = local_8c;
      return lVar2;
    }
    if (param_6 != (undefined4 *)0x0) {
      *param_6 = local_8c;
    }
  }
  return 0;
}

