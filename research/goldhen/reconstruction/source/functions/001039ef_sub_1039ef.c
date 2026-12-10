/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1039ef
 * address:    0x1039ef
 * size:       292 bytes, 83 instructions, 14 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1039ef @ 001039ef
// undefined sub_1039ef()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int sub_1039ef(long param_1,long *param_2,long *param_3)

{
  int iVar1;
  long lVar2;
  int iVar3;
  long lVar4;
  long lVar5;
  int iVar6;
  long local_40 [2];
  
  lVar2 = *(long *)(param_1 + 0x168);
  local_40[0] = 0;
  (*_DAT_0019c920)(lVar2);
  iVar1 = *(int *)(lVar2 + 0x100);
  if (iVar1 == 0) {
    iVar3 = 0;
    lVar4 = 0;
  }
  else {
    lVar4 = 0;
    iVar3 = (*_DAT_0019c918)(lVar2,0,local_40);
    if (iVar3 == 0) {
      lVar4 = sub_113e99(iVar1 * 0x3a);
      if (lVar4 == 0) {
        iVar3 = 1;
      }
      else {
        lVar5 = lVar4;
        for (iVar6 = 0; iVar6 < iVar1; iVar6 = iVar6 + 1) {
          *(undefined8 *)(lVar5 + 0x20) = *(undefined8 *)(local_40[0] + 0x20);
          *(undefined8 *)(lVar5 + 0x28) = *(undefined8 *)(local_40[0] + 0x28);
          *(undefined8 *)(lVar5 + 0x30) = *(undefined8 *)(local_40[0] + 0x50);
          *(ushort *)(lVar5 + 0x38) =
               (ushort)((uint)*(undefined4 *)(local_40[0] + 0x5c) >> 8) & 0xff &
               (ushort)*(undefined4 *)(local_40[0] + 0x5c);
          (*_DAT_0019c970)(lVar5,local_40[0] + 0x8d,0x20);
          local_40[0] = *(long *)(local_40[0] + 8);
          lVar5 = lVar5 + 0x3a;
          if (local_40[0] == 0) break;
        }
      }
    }
  }
  (*_DAT_0019c910)(lVar2);
  if (param_2 != (long *)0x0) {
    *param_2 = lVar4;
  }
  if (param_3 != (long *)0x0) {
    *param_3 = (long)iVar1;
  }
  return iVar3;
}

