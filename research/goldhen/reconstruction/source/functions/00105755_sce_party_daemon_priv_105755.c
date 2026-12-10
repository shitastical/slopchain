/*
 * GoldHEN 2.4b18.14 reconstruction -- sce_party_daemon_priv_105755
 * address:    0x105755
 * size:       277 bytes, 76 instructions, 13 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   ScePartyDaemon | /system_data/priv/appmeta | /system_data/priv/appmeta/external
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sce_party_daemon_priv_105755 @ 00105755
// undefined sce_party_daemon_priv_105755()


void sce_party_daemon_priv_105755(long param_1,long *param_2,long *param_3)

{
  long lVar1;
  long lVar2;
  long lVar3;
  long lVar4;
  long lVar5;
  undefined8 *puVar6;
  long lVar7;
  undefined8 *puVar8;
  long local_48;
  long local_40;
  long local_38;
  long local_30;
  
  if (param_1 == 0) {
    param_1 = shellui_sub_103965(s_ScePartyDaemon_0019aea2);
  }
  local_48 = 0;
  local_40 = 0;
  local_38 = 0;
  local_30 = 0;
  sub_105567(s__system_data_priv_appmeta_0019af7e,param_1,&local_48,&local_38);
  sub_105567(s__system_data_priv_appmeta_extern_0019af98,param_1,&local_40);
  lVar3 = local_30;
  lVar2 = local_38;
  lVar1 = local_38 + local_30;
  lVar4 = sub_113e99((int)lVar1 << 4);
  lVar5 = 0;
  for (lVar7 = 0; lVar2 != lVar7; lVar7 = lVar7 + 1) {
    *(undefined8 *)(lVar4 + lVar5) = *(undefined8 *)(local_48 + lVar5);
    *(undefined8 *)(lVar4 + 8 + lVar5) = *(undefined8 *)(local_48 + 8 + lVar5);
    lVar5 = lVar5 + 0x10;
  }
  puVar6 = (undefined8 *)(lVar4 + lVar2 * 0x10);
  for (lVar5 = 0; lVar3 != lVar5; lVar5 = lVar5 + 1) {
    puVar8 = (undefined8 *)(lVar5 * 0x10 + local_40);
    *puVar6 = *puVar8;
    puVar6[1] = puVar8[1];
    puVar6 = puVar6 + 2;
  }
  if (param_3 != (long *)0x0) {
    *param_3 = lVar1;
  }
  if (param_2 != (long *)0x0) {
    *param_2 = lVar4;
  }
  return;
}

