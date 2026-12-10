/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_100cac
 * address:    0x100cac
 * size:       412 bytes, 109 instructions, 30 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_100cac @ 00100cac
// undefined sub_100cac()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong sub_100cac(int *param_1,long param_2,undefined4 param_3,long param_4)

{
  ushort uVar1;
  int iVar2;
  uint uVar3;
  long lVar4;
  ulong uVar5;
  long *plVar6;
  undefined *puVar7;
  undefined8 *local_a8;
  undefined8 local_a0 [17];
  
  if ((*param_1 != 1) && (iVar2 = sub_100b26(), iVar2 == 0)) {
                    /* WARNING: Could not recover jumptable at 0x00100cfe. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    uVar5 = (*_DAT_0019c810)(param_1,param_2,param_3,param_4);
    return uVar5;
  }
  if (((param_2 == 0) || (param_4 == 0)) || (iVar2 = sub_100b26(param_1), iVar2 == 0)) {
    return 0x16;
  }
  uVar3 = (*_DAT_0019c820)(param_1,&local_a8);
  if (uVar3 != 0) {
    return (ulong)uVar3;
  }
  if (*param_1 == 1) {
    lVar4 = *(long *)(param_1 + 0xe);
    if (lVar4 == 0) {
      return 3;
    }
  }
  else {
    if (*param_1 != 2) {
      return 0xffffffdd;
    }
    lVar4 = *(long *)(param_1 + 0xe);
    uVar5 = ((ulong)*(ushort *)(lVar4 + 0xc) - 0x20) + (ulong)*(ushort *)(lVar4 + 0x18) * -0x20;
    if ((uVar5 < 0x40) || ((uVar5 & 0xf) != 0)) {
      return 0xffffffdb;
    }
    plVar6 = (long *)(((ulong)*(ushort *)(lVar4 + 0xc) - 0x100) + (ulong)*(ushort *)(lVar4 + 0xe) +
                     lVar4);
    lVar4 = lVar4 + 0x20 + (ulong)*(ushort *)(lVar4 + 0x18) * 0x20;
    if (*plVar6 == 0x88) {
      (*_DAT_0019c970)(local_a0,plVar6 + 1,0x88);
      goto LAB_00100e05;
    }
  }
  uVar1 = (ushort)*(undefined4 *)(lVar4 + 0x10);
  if (uVar1 == 0xfe18) {
    puVar7 = &DAT_0019a7c0;
  }
  else {
    if ((0xfe18 < uVar1) || (((uVar1 & 0xffef) != 0xfe00 && (uVar1 != 2)))) {
      return 0x2d;
    }
    puVar7 = &DAT_0019a860;
  }
  (*_DAT_0019c970)(local_a0,puVar7,0x88);
  local_a0[0] = *local_a8;
LAB_00100e05:
  (*_DAT_0019c970)(param_4,local_a0,0x88);
  return 0;
}

