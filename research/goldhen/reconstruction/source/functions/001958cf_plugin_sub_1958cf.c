/*
 * GoldHEN 2.4b18.14 reconstruction -- plugin_sub_1958cf
 * address:    0x1958cf
 * size:       100 bytes, 30 instructions, 8 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   plugin
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// plugin_sub_1958cf @ 001958cf
// undefined plugin_sub_1958cf()


bool plugin_sub_1958cf(char *param_1)

{
  int iVar1;
  
  if (param_1 == (char *)0x0) {
    return true;
  }
  if (((*param_1 != '\0') &&
      (iVar1 = (*(code *)0x228ec81485355)(param_1,s_show_load_notification_001968b2 + 0x14,2),
      iVar1 != 0)) && (iVar1 = (*(code *)0x228ec81485355)(param_1,&DAT_001961b9,4), iVar1 != 0)) {
    iVar1 = (*(code *)0x228ec81485355)(param_1,&DAT_001961be,1);
    return iVar1 == 0;
  }
  return true;
}

