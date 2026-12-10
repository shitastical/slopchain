/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_115998
 * address:    0x115998
 * size:       90 bytes, 29 instructions, 4 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_115998 @ 00115998
// undefined overlay_sub_115998()


void overlay_sub_115998(void)

{
  long lVar1;
  int iVar2;
  undefined1 auStack_68 [80];
  
  iVar2 = 0;
  while( true ) {
    (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._3_8_)(auStack_68,&DAT_00185048,iVar2);
    lVar1 = overlay_uimanager_sce_vsh_shell(auStack_68);
    if (lVar1 == 0) break;
    overlay_uimanager_sce_vsh_shell_127352(auStack_68);
    sub_11bf08(DAT_0018a948,auStack_68);
    iVar2 = iVar2 + 1;
  }
  return;
}

