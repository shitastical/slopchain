/*
 * GoldHEN 2.4b18.14 reconstruction -- plugin_plugins_loader_entry_path_load
 * address:    0x1959b8
 * size:       1104 bytes, 262 instructions, 30 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('[GoldHEN] <Plugins Loader> Skipping entry (%s)\n' is referenced only from this function)
 * evidence:   [GoldHEN] <Plugins Loader> Skipping entry (%s)
 | Path:
"%s"
is wrong!
Plugin will not load. | [GoldHEN] <Plugins Loader> 
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// plugin_plugins_loader_entry_path_load @ 001959b8
// undefined plugin_plugins_loader_entry_path_load()


void plugin_plugins_loader_entry_path_load(long param_1,int *param_2)

{
  code *pcVar1;
  char cVar2;
  int iVar3;
  undefined4 uVar4;
  ulong uVar5;
  undefined8 uVar6;
  long lVar7;
  undefined8 *puVar8;
  char *pcVar9;
  undefined4 *puVar10;
  uint uVar11;
  char cVar12;
  byte bVar13;
  long local_1e8;
  code *local_1e0;
  code *local_1d8;
  undefined4 local_1d0 [38];
  undefined8 local_138;
  undefined4 local_130 [64];
  
  bVar13 = 0;
  uVar11 = 0;
  cVar12 = '\0';
  do {
    if (*(uint *)(param_1 + 0x10) <= uVar11) {
      return;
    }
    puVar8 = (undefined8 *)((ulong)uVar11 * 0x10 + *(long *)(param_1 + 8));
    (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>__s__s_00196890 + 0x1b,*puVar8,puVar8[1]);
    cVar2 = plugin_sub_1958cf(puVar8[1]);
    if (cVar2 == '\0') {
      uVar6 = puVar8[1];
      pcVar9 = s__GoldHEN__<Plugins_Loader>_Skipp_001961c0;
LAB_00195b09:
      (*DAT_00196a9c)(pcVar9,uVar6);
      cVar2 = cVar12;
    }
    else if (*(char *)*puVar8 == '/') {
      (*(code *)0xc0854800001b53e8)((char *)*puVar8,0x1ff);
      (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Start_0019623e,*puVar8);
      iVar3 = (*(code *)0x247c8d4cfc894900)(*puVar8,0,0,0,0,0);
      if (iVar3 == -0x7ffdfffe) {
        uVar6 = *puVar8;
        pcVar9 = s__GoldHEN__<Plugins_Loader>_Plugi_00196266;
        goto LAB_00195b09;
      }
      if (iVar3 < 0) {
        (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Error_00196296,*puVar8,iVar3);
        cVar2 = cVar12;
      }
      else {
        local_1e8 = 0;
        local_1e0 = (code *)0x0;
        local_1d8 = (code *)0x0;
        uVar4 = (*(code *)0x5441554156415741)(iVar3,s_g_pluginName_001962e2,&local_1e8);
        (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Loade_001962ef,*puVar8);
        (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Plugi_0019631c,iVar3,uVar4);
        uVar4 = (*(code *)0x5441554156415741)(iVar3,s_plugin_load_0019635a,&local_1e0);
        (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_plugi_00196366,uVar4,local_1e0);
        uVar4 = (*(code *)0x5441554156415741)(iVar3,s_plugin_unload_001963a2,&local_1d8);
        (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_plugi_001963b0,uVar4,local_1d8);
        if ((local_1e0 == (code *)0x0) || (local_1d8 == (code *)0x0)) {
          (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Unabl_00196529);
          cVar2 = cVar12;
        }
        else {
          (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Start_001963ee);
          iVar3 = (*local_1e0)();
          (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_plugi_0019641d,iVar3);
          if (iVar3 == 0) {
            (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_plugi_001964ea,0);
            *param_2 = *param_2 + 1;
          }
          else {
            (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Progr_0019645a);
            uVar4 = (*local_1d8)();
            cVar2 = '\0';
            (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_plugi_001964ab,uVar4);
          }
          local_138 = 0;
          puVar10 = local_130;
          for (lVar7 = 0x1e; lVar7 != 0; lVar7 = lVar7 + -1) {
            *puVar10 = 0;
            puVar10 = puVar10 + (ulong)bVar13 * -2 + 1;
          }
          if (local_1e8 == 0) {
            (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Faile_0019657a);
            (*DAT_00196aa4)(&local_138,0x80,s__u__unknown_001965bd,*param_2);
          }
          else if (cVar2 == '\0') {
            uVar5 = (*(code *)0x840f0018247c8348)(0x196b54);
            if (0xff < uVar5) {
              (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Strin_001965ca);
              (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_g_Plu_00196613,0x196b54);
              pcVar1 = DAT_00196a9c;
              uVar6 = (*(code *)0x840f0018247c8348)(0x196b54);
              (*pcVar1)(s__GoldHEN__<Plugins_Loader>_strle_00196643,uVar6);
            }
          }
          else {
            (*DAT_00196aa4)(&local_138,0x80,s__u___s_00196572,*param_2);
          }
          (*(code *)0x840f0018247c8348)(&local_138);
          lVar7 = sub_195933(0x196b54,0x100,&local_138);
          cVar2 = cVar12;
          if (lVar7 == 0) {
            (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Faile_0019667c);
            (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_g_Plu_00196613,0x196b54);
            pcVar1 = DAT_00196a9c;
            uVar6 = (*(code *)0x840f0018247c8348)(0x196b54);
            (*pcVar1)(s__GoldHEN__<Plugins_Loader>_strle_00196643,uVar6);
            (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_sizeo_001966b6,0x100);
            (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_plugi_001966ef,&local_138);
            pcVar1 = DAT_00196a9c;
            uVar6 = (*(code *)0x840f0018247c8348)(&local_138);
            (*pcVar1)(s__GoldHEN__<Plugins_Loader>_strle_0019671c,uVar6);
          }
        }
      }
    }
    else {
      local_1d8 = (code *)0x0;
      puVar10 = local_1d0;
      for (lVar7 = 0x26; lVar7 != 0; lVar7 = lVar7 + -1) {
        *puVar10 = 0;
        puVar10 = puVar10 + (ulong)bVar13 * -2 + 1;
      }
      (*DAT_00196aa4)(&local_1d8,0xa0,s_Path____s__is_wrong__Plugin_will_001961f0);
      if (cVar12 == '\0') {
        (*DAT_00196aa4)(&local_138,0x100,&local_1d8);
        plugin_sub_1950f9(4,&local_138);
      }
      else {
        (*DAT_00196a9c)(s__s__s_00196237,s__GoldHEN__<Plugins_Loader>_0019621b,&local_1d8);
      }
    }
    uVar11 = uVar11 + 1;
    cVar12 = cVar2;
  } while( true );
}

