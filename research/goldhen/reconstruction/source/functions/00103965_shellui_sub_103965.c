/*
 * GoldHEN 2.4b18.14 reconstruction -- shellui_sub_103965
 * address:    0x103965
 * size:       107 bytes, 37 instructions, 6 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   shellui
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// shellui_sub_103965 @ 00103965
// undefined shellui_sub_103965()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long * shellui_sub_103965(long param_1)

{
  code *pcVar1;
  undefined2 uVar2;
  int iVar3;
  undefined8 uVar4;
  ulong extraout_RDX;
  long *plVar5;
  
  if (param_1 != 0) {
    uVar2 = install_sub_113620();
    proc_offsets_dispatch(uVar2);
    plVar5 = (long *)*_DAT_0019c788;
    do {
      pcVar1 = _DAT_0019c960;
      uVar4 = (*_DAT_0019c950)(param_1);
      iVar3 = (*pcVar1)((long)plVar5 + (extraout_RDX & 0xffffffff),param_1,uVar4);
      if (iVar3 == 0) {
        return plVar5;
      }
      plVar5 = (long *)*plVar5;
    } while (plVar5 != (long *)0x0);
  }
  return (long *)0x0;
}

