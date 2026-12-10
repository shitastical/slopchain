/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_103b13
 * address:    0x103b13
 * size:       288 bytes, 81 instructions, 19 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_103b13 @ 00103b13
// undefined sub_103b13()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_103b13(long param_1,long param_2,long param_3,ulong param_4,long param_5)

{
  int iVar1;
  long lVar2;
  bool bVar3;
  int iVar4;
  long lVar5;
  undefined8 uVar6;
  long local_40 [2];
  
  local_40[0] = 0;
  if (param_2 == 0 || param_5 == 0) {
    uVar6 = 1;
  }
  else {
    lVar2 = *(long *)(param_1 + 0x168);
    (*_DAT_0019c920)(lVar2);
    iVar1 = *(int *)(lVar2 + 0x100);
    if (iVar1 != 0) {
      iVar4 = (*_DAT_0019c918)(lVar2,0,local_40);
      if (iVar4 == 0) {
        bVar3 = false;
        lVar5 = local_40[0];
        for (iVar4 = 0; iVar4 < iVar1; iVar4 = iVar4 + 1) {
          if (((*(long *)(lVar5 + 0x20) == param_2) &&
              (*(long *)(lVar5 + 0x28) == (param_3 + 0x3fffU & 0xffffffffffffc000) + param_2)) &&
             ((*(uint *)(lVar5 + 0x5c) >> 8 & 0xff & *(uint *)(lVar5 + 0x5c)) == param_4)) {
            if (bVar3) {
              local_40[0] = lVar5;
            }
            (*_DAT_0019c970)(lVar5 + 0x8d,param_5,0x20);
            goto LAB_00103c0d;
          }
          lVar5 = *(long *)(lVar5 + 8);
          if (lVar5 == 0) {
            local_40[0] = 0;
            goto LAB_00103c0d;
          }
          bVar3 = true;
        }
        if (bVar3) {
          local_40[0] = lVar5;
        }
      }
    }
LAB_00103c0d:
    (*_DAT_0019c910)(lVar2);
    uVar6 = 0;
  }
  return uVar6;
}

