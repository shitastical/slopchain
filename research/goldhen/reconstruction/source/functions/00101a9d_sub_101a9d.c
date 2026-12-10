/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_101a9d
 * address:    0x101a9d
 * size:       260 bytes, 69 instructions, 12 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_101a9d @ 00101a9d
// undefined sub_101a9d()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_101a9d(long param_1,long *param_2)

{
  undefined4 uVar1;
  long lVar2;
  int iVar3;
  long lVar4;
  long lVar5;
  long local_20;
  
  lVar2 = *(long *)(param_1 + 0x168);
  (*_DAT_0019c920)(lVar2);
  if (*param_2 == 0) {
    param_2[1] = (long)*(int *)(lVar2 + 0x100);
  }
  else {
    iVar3 = (*_DAT_0019c918)(lVar2,0,&local_20);
    if (iVar3 != 0) {
      (*_DAT_0019c910)(lVar2);
      return 1;
    }
    if (param_2[1] != (long)*(int *)(lVar2 + 0x100)) {
      lVar4 = (*_DAT_0019c980)(*param_2,(long)*(int *)(lVar2 + 0x100) << 4);
      *param_2 = lVar4;
      param_2[1] = (long)*(int *)(lVar2 + 0x100);
    }
    lVar4 = 0;
    do {
      if ((*(int *)(lVar2 + 0x100) <= (int)lVar4) || (local_20 == 0)) break;
      uVar1 = *(undefined4 *)(local_20 + 0x5c);
      lVar5 = lVar4 * 0x3a + *param_2;
      lVar4 = lVar4 + 1;
      *(undefined8 *)(lVar5 + 0x20) = *(undefined8 *)(local_20 + 0x20);
      *(undefined8 *)(lVar5 + 0x28) = *(undefined8 *)(local_20 + 0x28);
      *(undefined8 *)(lVar5 + 0x30) = *(undefined8 *)(local_20 + 0x50);
      *(ushort *)(lVar5 + 0x38) = (ushort)((uint)uVar1 >> 8) & 0xff & (ushort)uVar1;
      (*_DAT_0019c970)(lVar5,local_20 + 0x8d,0x20);
      local_20 = *(long *)(local_20 + 8);
    } while (local_20 != 0);
  }
  (*_DAT_0019c910)(lVar2);
  return 0;
}

