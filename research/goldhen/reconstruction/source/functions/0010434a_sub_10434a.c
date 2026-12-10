/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_10434a
 * address:    0x10434a
 * size:       219 bytes, 60 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_10434a @ 0010434a
// undefined sub_10434a()


/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int sub_10434a(undefined8 param_1,undefined8 param_2,long *param_3)

{
  long lVar1;
  int iVar2;
  long lVar3;
  undefined8 local_40;
  long local_38 [2];
  
  local_38[0] = 0;
  local_38[1] = 0;
  lVar3 = (long)(int)(DAT_0018b980 + 0x83fffU & 0xffffc000);
  local_40 = param_2;
  iVar2 = sub_103d45(param_1,local_38,lVar3,param_2);
  lVar1 = local_38[0];
  if (iVar2 == 0) {
    iVar2 = sub_103d36(param_1,local_38[0],(long)DAT_0018b980,&DAT_0018b914);
    if ((iVar2 == 0) &&
       (iVar2 = sub_103d36(param_1,lVar1 + 0xc,8,&local_40,local_38 + 1), iVar2 == 0)) {
      *param_3 = lVar1 + _DAT_0018b918;
      return 0;
    }
  }
  if (local_38[0] != 0) {
    sub_103e16(param_1,local_38[0],lVar3);
  }
  return iVar2;
}

