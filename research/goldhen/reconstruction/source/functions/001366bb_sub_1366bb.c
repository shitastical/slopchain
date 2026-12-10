/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1366bb
 * address:    0x1366bb
 * size:       76 bytes, 24 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1366bb @ 001366bb
// undefined sub_1366bb()


undefined4 sub_1366bb(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  undefined4 uVar1;
  int iVar2;
  long lVar3;
  undefined4 *puVar4;
  undefined4 local_50 [16];
  
  puVar4 = local_50;
  for (lVar3 = 0xe; lVar3 != 0; lVar3 = lVar3 + -1) {
    *puVar4 = 0;
    puVar4 = puVar4 + 1;
  }
  uVar1 = sub_136100(param_1,param_2,param_3,param_4,local_50);
  iVar2 = sub_1309f9(param_1);
  if (iVar2 == 0) {
    uVar1 = 0xffffffe7;
  }
  return uVar1;
}

