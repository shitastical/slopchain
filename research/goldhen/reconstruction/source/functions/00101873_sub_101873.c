/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_101873
 * address:    0x101873
 * size:       227 bytes, 68 instructions, 10 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_101873 @ 00101873
// undefined sub_101873()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_101873(long param_1,long *param_2)

{
  long *plVar1;
  undefined2 uVar2;
  int iVar3;
  uint extraout_EDX;
  long *plVar4;
  long lVar5;
  long lVar6;
  
  iVar3 = 1;
  if (param_2[1] != 0) {
    uVar2 = install_sub_113620();
    proc_offsets_dispatch(uVar2);
    if (*param_2 == 0) {
      plVar4 = (long *)*_DAT_0019c788;
      iVar3 = 0;
      do {
        plVar4 = (long *)*plVar4;
        iVar3 = iVar3 + 1;
      } while (plVar4 != (long *)0x0);
      *(long *)param_2[1] = (long)iVar3;
    }
    else {
      lVar6 = 0;
      plVar4 = (long *)*_DAT_0019c788;
      iVar3 = *(int *)param_2[1];
      do {
        if (iVar3 <= (int)lVar6) break;
        lVar5 = lVar6 * 0x34;
        lVar6 = lVar6 + 1;
        (*_DAT_0019c970)(*param_2 + lVar5,(long)plVar4 + (ulong)extraout_EDX,0x20);
        (*_DAT_0019c970)(*param_2 + lVar5 + 0x24,plVar4 + 0x72,0x10);
        plVar1 = plVar4 + 0x16;
        plVar4 = (long *)*plVar4;
        *(int *)(*param_2 + 0x20 + lVar5) = (int)*plVar1;
      } while (plVar4 != (long *)0x0);
    }
    iVar3 = 0;
  }
  *(long *)(param_1 + 0x398) = (long)iVar3;
  return;
}

