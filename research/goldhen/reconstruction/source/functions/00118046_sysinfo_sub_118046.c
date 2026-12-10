/*
 * GoldHEN 2.4b18.14 reconstruction -- sysinfo_sub_118046
 * address:    0x118046
 * size:       157 bytes, 48 instructions, 5 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   sysinfo
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sysinfo_sub_118046 @ 00118046
// undefined sysinfo_sub_118046()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sysinfo_sub_118046(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  long lVar1;
  long lVar2;
  undefined8 uVar3;
  
  lVar1 = sub_117a5b();
  if (lVar1 == 0) {
    lVar1 = sub_1179d0(param_1,param_2);
  }
  lVar2 = sub_117aa0(lVar1,param_3);
  if (lVar2 == 0) {
    sub_117ae8(lVar1,param_3,param_4);
    return;
  }
  (*ram0x0018a690)(*(undefined8 *)(lVar2 + 8));
  uVar3 = s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_;
  lVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_4);
  uVar3 = (*(code *)uVar3)(lVar1 + 1);
  *(undefined8 *)(lVar2 + 8) = uVar3;
                    /* WARNING: Could not recover jumptable at 0x001180dd. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._14_8_)(uVar3,param_4);
  return;
}

