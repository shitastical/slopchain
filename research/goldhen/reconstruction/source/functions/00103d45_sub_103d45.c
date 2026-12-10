/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_103d45
 * address:    0x103d45
 * size:       209 bytes, 61 instructions, 8 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_103d45 @ 00103d45
// undefined sub_103d45()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int sub_103d45(long param_1,long *param_2,long param_3,undefined8 param_4)

{
  undefined8 uVar1;
  long lVar2;
  int iVar3;
  long local_30;
  
  iVar3 = 1;
  local_30 = 0;
  if (param_2 != (long *)0x0) {
    uVar1 = *(undefined8 *)(param_1 + 0x168);
    (*_DAT_0019c8e8)(uVar1);
    lVar2 = *param_2;
    if ((*param_2 == 0) &&
       (iVar3 = (*_DAT_0019c8f8)(uVar1,param_4,param_3,&local_30), lVar2 = local_30, iVar3 != 0)) {
      (*_DAT_0019c8e0)(uVar1);
    }
    else {
      local_30 = lVar2;
      iVar3 = (*_DAT_0019c8f0)(uVar1,0,0,local_30,
                               (param_3 + 0x3fffU & 0xffffffffffffc000) + local_30,7,7,0);
      (*_DAT_0019c8e0)(uVar1);
      if (iVar3 == 0) {
        *param_2 = local_30;
      }
    }
  }
  return iVar3;
}

