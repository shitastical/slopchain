/*
 * GoldHEN 2.4b18.14 reconstruction -- sce_cloud_client_daemo_1032c4
 * address:    0x1032c4
 * size:       46 bytes, 11 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   SceCloudClientDaemo
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sce_cloud_client_daemo_1032c4 @ 001032c4
// undefined sce_cloud_client_daemo_1032c4()


void sce_cloud_client_daemo_1032c4(void)

{
  undefined8 in_RAX;
  undefined8 uVar1;
  
  uVar1 = shellui_sub_103965(s_SceCloudClientDaemo_0019ae4a);
  libkernel_sprx_web_104a69(uVar1,&DAT_001992ec,(long)DAT_0019a4fc,0,0,in_RAX);
  return;
}

