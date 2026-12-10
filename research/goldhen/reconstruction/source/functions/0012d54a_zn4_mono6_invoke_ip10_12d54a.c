/*
 * GoldHEN 2.4b18.14 reconstruction -- zn4_mono6_invoke_ip10_12d54a
 * address:    0x12d54a
 * size:       68 bytes, 20 instructions, 6 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   .text._ZN4Mono6InvokeIP10MonoObjectJPvEEET_S3_P10_MonoClassS2_PKcDpT0_
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// zn4_mono6_invoke_ip10_12d54a @ 0012d54a
// undefined zn4_mono6_invoke_ip10_12d54a()


void zn4_mono6_invoke_ip10_12d54a(undefined8 *param_1)

{
  long lVar1;
  undefined8 uVar2;
  undefined4 uVar3;
  
  if (((((undefined1 *)param_1[10] != &LAB_0012baf6) || (*(long *)(param_1[0xd] + 0x80) == 0)) &&
      (*(int *)((long)param_1 + 0x14) == 3)) && (lVar1 = *(long *)(param_1[0xd] + 0x70), lVar1 != 0)
     ) {
    uVar2 = *param_1;
    uVar3 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._0_8_)(lVar1);
                    /* WARNING: Could not recover jumptable at 0x0012d587. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._30_8_)(uVar3,uVar2);
    return;
  }
  return;
}

