/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_10021f
 * address:    0x10021f
 * size:       204 bytes, 66 instructions, 16 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_10021f @ 0010021f
// undefined sub_10021f()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] sub_10021f(long param_1,ulong *param_2,undefined8 param_3,undefined8 param_4)

{
  code *pcVar1;
  int iVar2;
  long lVar3;
  ulong uVar4;
  long lVar5;
  ulong uVar6;
  undefined8 uVar7;
  undefined1 auVar8 [16];
  
  iVar2 = (*_DAT_0019c960)(param_1,&DAT_00113ee0,4);
  if (iVar2 == 0) {
    uVar7 = 0;
    if ((*(long *)(param_1 + 0x20) == 0) ||
       (lVar3 = *(long *)(param_1 + 0x20) + param_1, lVar3 == 0)) {
      uVar4 = 0;
      for (iVar2 = 0; iVar2 < (int)(uint)*(ushort *)(param_1 + 0x3c); iVar2 = iVar2 + 1) {
        if ((*(long *)(param_1 + 0x28) == 0) ||
           (lVar3 = *(long *)(param_1 + 0x28) + param_1, lVar3 == 0)) {
                    /* WARNING: Does not return */
          pcVar1 = (code *)invalidInstructionException();
          (*pcVar1)();
        }
        lVar5 = (long)(int)((uint)*(ushort *)(param_1 + 0x3a) * iVar2);
        uVar6 = *(long *)(lVar3 + 0x10 + lVar5) + *(long *)(lVar3 + 0x20 + lVar5);
        if (uVar4 < uVar6) {
          uVar4 = uVar6;
        }
      }
    }
    else {
      uVar4 = 0;
      for (iVar2 = 0; iVar2 < (int)(uint)*(ushort *)(param_1 + 0x38); iVar2 = iVar2 + 1) {
        lVar5 = (long)(int)((uint)*(ushort *)(param_1 + 0x36) * iVar2);
        uVar6 = *(long *)(lVar3 + 0x18 + lVar5) + *(long *)(lVar3 + 0x28 + lVar5);
        if (uVar4 < uVar6) {
          uVar4 = uVar6;
        }
      }
    }
    if (param_2 != (ulong *)0x0) {
      *param_2 = uVar4;
    }
  }
  else {
    uVar7 = 1;
  }
  auVar8._8_8_ = param_4;
  auVar8._0_8_ = uVar7;
  return auVar8;
}

