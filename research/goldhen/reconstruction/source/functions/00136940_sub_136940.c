/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_136940
 * address:    0x136940
 * size:       311 bytes, 72 instructions, 11 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_136940 @ 00136940
// undefined sub_136940()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_136940(long param_1,ulong param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined8 uVar3;
  long lVar4;
  undefined1 local_480 [8];
  undefined8 local_478;
  undefined2 local_46a;
  undefined4 local_468;
  undefined8 local_460;
  undefined8 local_458;
  undefined4 local_44c;
  undefined8 local_448;
  undefined8 local_30;
  
  if (param_1 != 0) {
    uVar3 = 0xfffffffc;
    if ((*(int *)(param_1 + 0x14) == 1) && (uVar3 = 0xfffffff6, param_2 < *(uint *)(param_1 + 0x10))
       ) {
      uVar3 = 0xfffffff5;
      lVar4 = (ulong)*(uint *)((*(long **)(param_1 + 0x68))[4] + param_2 * 4) +
              **(long **)(param_1 + 0x68);
      if (lVar4 != 0) {
        uVar1 = *(undefined2 *)(lVar4 + 0x1c);
        if (*(long *)(param_1 + 0x80) != 0) {
          (*ram0x0018a690)();
          *(undefined8 *)(param_1 + 0x80) = 0;
        }
        lVar4 = sub_12bf13(lVar4 + 0x2e,uVar1);
        *(long *)(param_1 + 0x80) = lVar4;
        uVar3 = 0xfffffffe;
        if (lVar4 != 0) {
          iVar2 = sub_134588(param_1,param_2 & 0xffffffff,local_480);
          uVar3 = 0xfffffffd;
          if (iVar2 != 0) {
            *(ulong *)(param_1 + 0x78) = param_2;
            *(undefined8 *)(param_1 + 0x90) = local_460;
            *(undefined8 *)(param_1 + 0x88) = local_458;
            *(undefined4 *)(param_1 + 0x98) = local_468;
            *(undefined8 *)(param_1 + 0xa0) = local_478;
            *(undefined8 *)(param_1 + 200) = local_448;
            *(undefined2 *)(param_1 + 0xd0) = local_46a;
            *(undefined4 *)(param_1 + 0x4e068) = local_44c;
            *(undefined8 *)(param_1 + 0x4e070) = local_30;
            uVar3 = 0;
          }
        }
      }
    }
    return uVar3;
  }
  return 0xffffffff;
}

