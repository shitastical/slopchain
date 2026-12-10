/*
 * GoldHEN 2.4b18.14 reconstruction -- sce_cloud_client_daemo
 * address:    0x10325a
 * size:       53 bytes, 12 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   SceCloudClientDaemo
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sce_cloud_client_daemo @ 0010325a
// undefined sce_cloud_client_daemo()


void sce_cloud_client_daemo(void)

{
  undefined8 in_RAX;
  undefined8 uVar1;
  
  uVar1 = shellui_sub_103965(s_SceCloudClientDaemo_0019ae4a);
  libkernel_sprx_web_104a69(uVar1,&DAT_0018c184,(long)(int)DAT_00193e44,0x9a0000000,0,in_RAX);
  return;
}

