/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_129aea
 * address:    0x129aea
 * size:       239 bytes, 72 instructions, 18 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_129aea @ 00129aea
// undefined sub_129aea()


long * sub_129aea(long *param_1,long param_2,undefined8 param_3,undefined8 param_4,
                   undefined8 param_5,undefined8 param_6)

{
  long lVar1;
  long lVar2;
  long lVar3;
  long *plVar4;
  ulong uVar5;
  long *plVar6;
  long lVar7;
  long lVar8;
  bool bVar9;
  uint local_60;
  long *local_58;
  long local_48 [4];
  undefined8 local_28;
  undefined8 local_20;
  
  local_58 = (long *)&stack0x00000008;
  local_60 = 0x10;
  local_48[2] = param_3;
  local_48[3] = param_4;
  local_28 = param_5;
  local_20 = param_6;
  do {
    if (param_2 == 0) {
      return param_1;
    }
    lVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
    lVar8 = 0;
    plVar6 = (long *)0x0;
    lVar3 = cheat_sub_129a61(param_1);
    for (; lVar3 != lVar8; lVar8 = lVar8 + 1) {
      plVar4 = (long *)cheat_sub_129a78(param_1);
      lVar7 = 0;
      lVar1 = ((long *)*plVar4)[1];
      if (lVar2 == lVar1) {
        for (; lVar1 != lVar7; lVar7 = lVar7 + 1) {
          if (*(char *)(*(long *)*plVar4 + lVar7) != *(char *)(param_2 + lVar7)) goto LAB_00129b8b;
        }
        bVar9 = plVar6 != (long *)0x0;
        plVar6 = plVar4;
        if (bVar9) {
          return (long *)0x0;
        }
      }
LAB_00129b8b:
    }
    if (plVar6 == (long *)0x0) {
      return (long *)0x0;
    }
    if (local_60 < 0x30) {
      uVar5 = (ulong)local_60;
      local_60 = local_60 + 8;
      plVar4 = (long *)((long)local_48 + uVar5);
    }
    else {
      plVar4 = local_58;
      local_58 = local_58 + 1;
    }
    param_2 = *plVar4;
    param_1 = plVar6;
  } while( true );
}

