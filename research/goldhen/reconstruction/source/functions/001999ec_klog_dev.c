/*
 * GoldHEN 2.4b18.14 reconstruction -- klog_dev
 * address:    0x1999ec
 * size:       182 bytes, 54 instructions, 6 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('/dev/klog' is referenced only from this function)
 * evidence:   /dev/klog
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// klog_dev @ 001999ec
// undefined klog_dev()


undefined8 klog_dev(undefined4 *param_1)

{
  int iVar1;
  long lVar2;
  long lVar3;
  undefined8 *puVar4;
  undefined8 local_428;
  undefined8 local_420 [128];
  
  local_428 = 0;
  puVar4 = local_420;
  for (lVar3 = 0x7f; lVar3 != 0; lVar3 = lVar3 + -1) {
    *puVar4 = 0;
    puVar4 = puVar4 + 1;
  }
  iVar1 = (*DAT_0019a574)(s__dev_klog_0019a355,0,0);
  if (iVar1 < 0) {
    (*DAT_0019a5d4)(*param_1);
    return 1;
  }
  do {
    lVar3 = (*DAT_0019a64c)(iVar1,&local_428,0x400);
    if (lVar3 < 0) break;
    lVar2 = (*DAT_0019a56c)(*param_1,&local_428,lVar3,0);
  } while (lVar2 == lVar3);
  (*DAT_0019a5d4)(iVar1);
  *(undefined8 *)(param_1 + 5) = 1;
  return 0;
}

