/*
 * GoldHEN 2.4b18.14 reconstruction -- plugin_plugins_loader_initialise_config_load
 * address:    0x195e08
 * size:       660 bytes, 161 instructions, 30 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('[GoldHEN] <Plugins Loader> Failed to initialise\n' is referenced only from this function)
 * evidence:   [GoldHEN] <Plugins Loader> Failed to initialise
 | [GoldHEN] <Plugins Loader> Started successfully
 | [GoldHEN] <Plugins Loader> Config parser failed to initialise

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// plugin_plugins_loader_initialise_config_load @ 00195e08
// undefined plugin_plugins_loader_initialise_config_load()


undefined4 plugin_plugins_loader_initialise_config_load(void)

{
  char cVar1;
  int iVar2;
  long *plVar3;
  undefined8 *puVar4;
  long lVar5;
  long *plVar6;
  undefined1 *puVar7;
  char *pcVar8;
  undefined4 *puVar9;
  uint uVar10;
  byte bVar11;
  ushort local_28a;
  int local_288;
  undefined8 local_282;
  undefined4 local_27a [30];
  undefined1 local_202 [108];
  undefined1 local_196 [94];
  undefined1 local_138 [264];
  
  bVar11 = 0;
  iVar2 = libkernel_sprx_web_sce();
  if (iVar2 == 0) {
    iVar2 = sub_19512b(local_202);
    if (iVar2 == 0) {
      (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Start_00196783);
      plVar3 = (long *)sub_195268();
      if (plVar3 == (long *)0x0) {
        (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Confi_001967b4);
      }
      else {
        cVar1 = sub_19533a(plVar3,s__data_GoldHEN_plugins_ini_001967f3);
        if (cVar1 != '\0') {
          local_288 = 0;
          uVar10 = 0;
          cVar1 = '\0';
          do {
            iVar2 = local_288;
            if (*(uint *)(plVar3 + 1) <= uVar10) {
              (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Loade_00196925,local_288);
              if ((iVar2 != 0) && (cVar1 != '\0')) {
                puVar9 = local_27a;
                for (lVar5 = 0x1e; lVar5 != 0; lVar5 = lVar5 + -1) {
                  *puVar9 = 0;
                  puVar9 = puVar9 + (ulong)bVar11 * -2 + 1;
                }
                local_282 = 0;
                lVar5 = (*(code *)0x840f0018247c8348)(0x196b54);
                if (*(char *)(lVar5 + 0x196b53) == '\n') {
                  *(undefined1 *)(lVar5 + 0x196b53) = 0;
                }
                (*DAT_00196aa4)(&local_282,0x80,s_Loaded__u_plugin_s___s_00196955,iVar2,0x196b54);
                (*DAT_00196aa4)(local_138,0x100,&local_282);
                plugin_sub_1950f9(4,local_138);
              }
              sub_195298(plVar3);
              return 0;
            }
            plVar6 = (long *)((ulong)uVar10 * 0x18 + *plVar3);
            if (plVar6 != (long *)0x0) {
              iVar2 = (*(code *)0x5c415d5be0894400)(*plVar6,s_settings_00196852);
              if (iVar2 == 0) {
                (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Secti_0019685b,*plVar6);
                for (local_28a = 0; (int)(uint)local_28a < (int)plVar6[2]; local_28a = local_28a + 1
                    ) {
                  puVar4 = (undefined8 *)((ulong)local_28a * 0x10 + plVar6[1]);
                  (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>__s__s_00196890,*puVar4,puVar4[1]);
                  iVar2 = (*(code *)0x5c415d5be0894400)(s_show_load_notification_001968b2,*puVar4);
                  if (iVar2 == 0) {
                    cVar1 = plugin_sub_1958cf(puVar4[1]);
                    (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>__s__u_001968c9,*puVar4);
                  }
                }
              }
              iVar2 = (*(code *)0x5c415d5be0894400)(*plVar6,s_default_001968eb);
              if (iVar2 == 0) {
                puVar7 = (undefined1 *)*plVar6;
                pcVar8 = s_Section___s__is_default_001968f3;
              }
              else {
                puVar7 = local_196;
                iVar2 = (*(code *)0x5c415d5be0894400)(*plVar6,puVar7);
                if (iVar2 != 0) goto LAB_00195fce;
                pcVar8 = s_Section_is_TitleID___s__0019690c;
              }
              (*DAT_00196a9c)(pcVar8,puVar7);
              plugin_plugins_loader_entry_path_load(plVar6,&local_288);
            }
LAB_00195fce:
            uVar10 = uVar10 + 1;
          } while( true );
        }
        (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Confi_0019680d,
                        s__data_GoldHEN_plugins_ini_001967f3);
      }
    }
    else {
      (*DAT_00196a9c)(s__GoldHEN__<Plugins_Loader>_Faile_00196752);
    }
  }
  return 0xffffffff;
}

