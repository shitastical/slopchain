/*
 * GoldHEN 2.4b18.14 reconstruction -- sce_party_daemon_priv
 * address:    0x105512
 * size:       85 bytes, 28 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   ScePartyDaemon | /system_data/priv/appmeta | /system_data/priv/appmeta/external
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sce_party_daemon_priv @ 00105512
// undefined sce_party_daemon_priv()


void sce_party_daemon_priv(undefined8 param_1,long param_2,undefined8 param_3,undefined8 param_4,
                 undefined8 param_5)

{
  long lVar1;
  
  if (param_2 == 0) {
    param_2 = shellui_sub_103965(s_ScePartyDaemon_0019aea2);
  }
  lVar1 = param_sfo_ver(s__system_data_priv_appmeta_0019af7e,param_1,param_2);
  if (lVar1 == 0) {
    param_sfo_ver(s__system_data_priv_appmeta_extern_0019af98,param_1,param_2,param_5);
    return;
  }
  return;
}

