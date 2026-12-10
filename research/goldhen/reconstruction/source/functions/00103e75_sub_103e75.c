/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_103e75
 * address:    0x103e75
 * size:       107 bytes, 29 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_103e75 @ 00103e75
// undefined sub_103e75()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_103e75(long param_1,long param_2,long param_3,ulong param_4)

{
  long lVar1;
  undefined8 uVar2;
  int iVar3;
  
  uVar2 = *(undefined8 *)(param_1 + 0x168);
  lVar1 = (param_3 + 0x3fffU & 0xffffffffffffc000) + param_2;
  iVar3 = (*_DAT_0019c900)(uVar2,param_2,lVar1,param_4,1);
  if (iVar3 == 0) {
                    /* WARNING: Could not recover jumptable at 0x00103ed1. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*_DAT_0019c900)(uVar2,param_2,lVar1,param_4 & 0xffffffff,0);
    return;
  }
  return;
}

