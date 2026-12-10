/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_sub_127ef8
 * address:    0x127ef8
 * size:       228 bytes, 64 instructions, 4 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   cheat
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_sub_127ef8 @ 00127ef8
// undefined cheat_sub_127ef8()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void cheat_sub_127ef8(long param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 uVar1;
  long lVar2;
  long lVar3;
  long lVar4;
  long lVar5;
  long lVar6;
  long lVar7;
  
  uVar1 = s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_;
  lVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)();
  lVar3 = (*(code *)uVar1)(lVar2 * 2);
  lVar4 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
  lVar5 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_3);
  lVar2 = param_1;
  lVar7 = lVar3;
  while( true ) {
    lVar6 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._42_8_)(lVar2,param_2);
    if (lVar6 == 0) break;
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(lVar7,lVar2);
    lVar2 = lVar7 + (lVar6 - lVar2);
    lVar7 = lVar2 + lVar5;
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(lVar2,param_3,lVar5);
    lVar2 = lVar6 + lVar4;
  }
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._14_8_)(lVar7,lVar2);
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._14_8_)(param_1,lVar3);
                    /* WARNING: Could not recover jumptable at 0x00127f8d. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*ram0x0018a690)(lVar3);
  return;
}

