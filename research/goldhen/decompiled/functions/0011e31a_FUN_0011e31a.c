// FUN_0011e31a @ 0011e31a
// undefined FUN_0011e31a()


void FUN_0011e31a(long *param_1,undefined8 param_2)

{
  long lVar1;
  undefined8 uVar2;
  code *pcVar3;
  
  lVar1 = FUN_0011e562(DAT_0018a980,s_Sce_Vsh_Orbis_MetadataReaderWrit_00186fb8,
                       s_GetValue_0018701e + 3);
  *param_1 = lVar1;
  if (lVar1 != 0) {
    lVar1 = FUN_0011e562(DAT_0018a980,s_Sce_Vsh_Orbis_MetadataReaderWrit_00186fb8,
                         s_Metadata_00185789);
    param_1[1] = lVar1;
    if (lVar1 != 0) {
      lVar1 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_GameLiveSpectato_00186fec,
                           s_GlsSpectatorUtil_00186fdb);
      if (lVar1 != 0) {
        uVar2 = FUN_0011e5a2(param_2);
        pcVar3 = (code *)FUN_0011e7be(DAT_0018a9c0,lVar1,s_sceKernelGetAppInfo_00185e36 + 9,1);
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

