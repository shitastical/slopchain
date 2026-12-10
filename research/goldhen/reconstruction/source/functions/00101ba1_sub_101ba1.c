/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_101ba1
 * address:    0x101ba1
 * size:       149 bytes, 42 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_101ba1 @ 00101ba1
// undefined sub_101ba1()


undefined8 sub_101ba1(undefined8 param_1,long *param_2)

{
  int iVar1;
  undefined8 uVar2;
  long lVar3;
  long local_20;
  
  local_20 = 0;
  lVar3 = (long)(int)(DAT_0018c0f4 + 0x3fffU & 0xffffc000);
  iVar1 = sub_103d45(param_1,&local_20,lVar3,0);
  if (((iVar1 == 0) && (iVar1 = sub_103d36(param_1,local_20,lVar3,&DAT_0018bf58,0), iVar1 == 0))
     && (uVar2 = libkernel_sprx_web(param_1,DAT_0018bf5c + local_20,0), (int)uVar2 == 0)) {
    *param_2 = local_20;
    return uVar2;
  }
  return 1;
}

