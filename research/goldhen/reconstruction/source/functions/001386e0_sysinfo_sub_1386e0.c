/*
 * GoldHEN 2.4b18.14 reconstruction -- sysinfo_sub_1386e0
 * address:    0x1386e0
 * size:       43 bytes, 15 instructions, 5 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   sysinfo
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sysinfo_sub_1386e0 @ 001386e0
// undefined sysinfo_sub_1386e0()


void sysinfo_sub_1386e0(long *param_1,undefined8 param_2,undefined1 param_3)

{
  long lVar1;
  
  if (((param_1 != (long *)0x0) && ((long *)*param_1 != (long *)0x0)) &&
     (lVar1 = *(long *)*param_1, lVar1 != 0)) {
    sub_138681(lVar1,param_1,param_2,param_3);
    return;
  }
  return;
}

