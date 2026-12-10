/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_10497c
 * address:    0x10497c
 * size:       167 bytes, 53 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_10497c @ 0010497c
// undefined sub_10497c()


bool sub_10497c(undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4,long param_5
                 )

{
  undefined8 uVar1;
  int iVar2;
  ulong uVar3;
  undefined8 local_30;
  
  uVar3 = param_3 + 0x83fffU & 0xffffffffffffc000;
  local_30 = param_4;
  iVar2 = sub_103d45(param_1,&local_30,uVar3,0);
  uVar1 = local_30;
  if (iVar2 == 0) {
    if (param_5 != 0) {
      sub_103b13(param_1,local_30,uVar3,7);
    }
    iVar2 = sub_103d36(param_1,uVar1,param_3,param_2,0);
    if (iVar2 == 0) {
      iVar2 = libkernel_sprx_web(param_1,uVar1,0);
      return iVar2 != 0;
    }
  }
  return true;
}

