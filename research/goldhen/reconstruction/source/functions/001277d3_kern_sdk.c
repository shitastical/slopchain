/*
 * GoldHEN 2.4b18.14 reconstruction -- kern_sdk
 * address:    0x1277d3
 * size:       54 bytes, 12 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('kern.sdk_version' is referenced only from this function)
 * evidence:   kern.sdk_version
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// kern_sdk @ 001277d3
// undefined kern_sdk()


undefined4 kern_sdk(void)

{
  undefined4 local_14;
  undefined8 local_10 [2];
  
  local_10[0] = 4;
  (*DAT_0018a910)(s_kern_sdk_version_00188c8f,&local_14,local_10,0,0);
  return local_14;
}

