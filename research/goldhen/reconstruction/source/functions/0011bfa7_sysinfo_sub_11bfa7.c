/*
 * GoldHEN 2.4b18.14 reconstruction -- sysinfo_sub_11bfa7
 * address:    0x11bfa7
 * size:       78 bytes, 21 instructions, 5 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   sysinfo
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sysinfo_sub_11bfa7 @ 0011bfa7
// undefined sysinfo_sub_11bfa7()


undefined8 * sysinfo_sub_11bfa7(void)

{
  undefined8 *puVar1;
  long lVar2;
  undefined8 *puVar3;
  
  puVar1 = (undefined8 *)(*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x10);
  puVar3 = puVar1;
  if (puVar1 != (undefined8 *)0x0) {
    lVar2 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)(0x100,0x18);
    puVar1[1] = lVar2;
    if (lVar2 == 0) {
      puVar3 = (undefined8 *)0x0;
      sub_11bf8b(puVar1);
    }
    else {
      *puVar1 = 0x100;
    }
  }
  return puVar3;
}

