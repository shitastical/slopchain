// FUN_0012683e @ 0012683e
// undefined FUN_0012683e()


ulong FUN_0012683e(undefined8 param_1)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  code *pcVar4;
  undefined8 in_R8;
  ulong uVar5;
  
  lVar2 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,
                       s_ApplicationMonitor_001883ef);
  if (lVar2 != 0) {
    uVar3 = FUN_0011e5a2(param_1);
    pcVar4 = (code *)FUN_0011e7be(DAT_0018a9c0,lVar2,s_GetAppId_00188a6f,1);
    if (pcVar4 != (code *)0x0) {
      iVar1 = (*pcVar4)(uVar3);
      if (0 < iVar1) {
        lVar2 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,s_Utility_00188a78);
        if (lVar2 != 0) {
          pcVar4 = (code *)FUN_0011e7be(DAT_0018a9c0,lVar2,s_KillApp_00188a80,6);
          uVar5 = CONCAT71((int7)((ulong)in_R8 >> 8),1);
          if (pcVar4 != (code *)0x0) {
            uVar3 = 0;
            (*pcVar4)(iVar1,1,0xffffffff,0,0,0);
            uVar5 = CONCAT71((int7)((ulong)uVar3 >> 8),1);
          }
          goto LAB_00126904;
        }
      }
    }
  }
  uVar5 = 0;
LAB_00126904:
  return uVar5 & 0xffffffff;
}

