/*
 * GoldHEN 2.4b18.14 reconstruction -- sce_vsh_orbis_metadata
 * address:    0x11e31a
 * size:       180 bytes, 48 instructions, 7 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('Sce.Vsh.Orbis.MetadataReaderWriter' is referenced only from this function)
 * evidence:   Sce.Vsh.Orbis.MetadataReaderWriter | Metadata | GlsSpectatorUtil
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sce_vsh_orbis_metadata @ 0011e31a
// undefined sce_vsh_orbis_metadata()


void sce_vsh_orbis_metadata(long *param_1,undefined8 param_2)

{
  long lVar1;
  undefined8 uVar2;
  code *pcVar3;
  
  lVar1 = overlay_sub_11e562(DAT_0018a980,s_Sce_Vsh_Orbis_MetadataReaderWrit_00186fb8,
                       s_GetValue_0018701e + 3);
  *param_1 = lVar1;
  if (lVar1 != 0) {
    lVar1 = overlay_sub_11e562(DAT_0018a980,s_Sce_Vsh_Orbis_MetadataReaderWrit_00186fb8,
                         s_Metadata_00185789);
    param_1[1] = lVar1;
    if (lVar1 != 0) {
      lVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_GameLiveSpectato_00186fec,
                           s_GlsSpectatorUtil_00186fdb);
      if (lVar1 != 0) {
        uVar2 = overlay_sub_11e5a2(param_2);
        pcVar3 = (code *)overlay_sub_11e7be(DAT_0018a9c0,lVar1,s_sceKernelGetAppInfo_00185e36 + 9,1);
        lVar1 = 0;
        if (pcVar3 != (code *)0x0) {
          lVar1 = (*pcVar3)(uVar2);
        }
        param_1[2] = lVar1;
      }
    }
  }
  return;
}

