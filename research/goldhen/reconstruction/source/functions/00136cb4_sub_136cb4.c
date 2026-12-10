/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_136cb4
 * address:    0x136cb4
 * size:       298 bytes, 87 instructions, 24 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_136cb4 @ 00136cb4
// undefined sub_136cb4()


long sub_136cb4(long param_1,undefined8 *param_2,ulong param_3,long param_4,long param_5)

{
  int iVar1;
  long lVar2;
  int *piVar3;
  ulong uVar4;
  ulong uVar5;
  undefined8 *puVar6;
  undefined1 local_490 [56];
  ulong local_458;
  
  if ((param_2 == (undefined8 *)0x0 || param_4 == 0) || (param_1 == 0)) {
    lVar2 = -1;
  }
  else {
    uVar5 = 0xffffffffffffffff;
    puVar6 = param_2;
    for (uVar4 = 0; uVar4 != param_3; uVar4 = uVar4 + 1) {
      iVar1 = sub_136940(param_1,uVar4);
      lVar2 = 0;
      if ((long)iVar1 != 0) {
        return (long)iVar1;
      }
      for (; lVar2 != param_5; lVar2 = lVar2 + 1) {
        if (*(ulong *)(param_4 + lVar2 * 8) == uVar4) {
          *(undefined4 *)(puVar6 + 1) = 1;
          goto LAB_00136d6c;
        }
      }
      *(undefined4 *)(puVar6 + 1) = 0;
LAB_00136d6c:
      iVar1 = sub_134588(param_1,uVar4 & 0xffffffff,local_490);
      if (iVar1 == 0) {
        return -3;
      }
      sub_136a77(param_1);
      *puVar6 = 0xffffffffffffffff;
      puVar6[3] = 0;
      puVar6[2] = local_458;
      if ((*(int *)(puVar6 + 1) == 1) && (local_458 < uVar5)) {
        uVar5 = local_458;
      }
      puVar6 = puVar6 + 4;
    }
    piVar3 = (int *)(param_2 + 1);
    for (uVar4 = 0; param_3 != uVar4; uVar4 = uVar4 + 1) {
      if ((uVar5 < *(ulong *)(piVar3 + 2)) && (*piVar3 != 1)) {
        *piVar3 = 2;
      }
      piVar3 = piVar3 + 8;
    }
    lVar2 = 0;
  }
  return lVar2;
}

