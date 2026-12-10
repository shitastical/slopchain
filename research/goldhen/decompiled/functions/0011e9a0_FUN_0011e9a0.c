// FUN_0011e9a0 @ 0011e9a0
// undefined FUN_0011e9a0()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] FUN_0011e9a0(void)

{
  uint uVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 in_RCX;
  undefined1 auVar4 [16];
  
  DAT_0018a9d0 = (*ram0x0018a468)();
  if (DAT_0018a9d0 != 0) {
    lVar2 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._18_8_)(DAT_0018a9d0);
    if (lVar2 != 0) {
      uVar3 = (*ram0x0018a8e8)();
      DAT_0018a9b0 = FUN_0011e478(s___s_common_lib_Sce_PlayStation_P_001870ba,uVar3);
      if (DAT_0018a9b0 == 0) {
        uVar3 = (*ram0x0018a8e8)();
        DAT_0018a9b0 = FUN_0011e478(s___s_common_lib_Sce_PlayStation_H_001870e1,uVar3);
      }
      DAT_0018a9c0 = FUN_0011e478(s__app0_psm_Application_app_exe_00187112);
      DAT_0018a9b8 = FUN_0011e478(s__app0_psm_Application_platform_d_00187130);
      uVar3 = (*ram0x0018a8e8)();
      DAT_0018a9c8 = FUN_0011e478(s___s_common_lib_Sce_PlayStation_C_00187153,uVar3);
      uVar3 = (*ram0x0018a8e8)();
      _DAT_0018a9a8 = FUN_0011e478(s___s_common_lib_Sce_Vsh_KernelSys_0018717b,uVar3);
      uVar3 = (*ram0x0018a8e8)();
      DAT_0018a9a0 = FUN_0011e478(s___s_common_lib_mscorlib_dll_001871a7,uVar3);
      uVar3 = (*ram0x0018a8e8)();
      DAT_0018a998 = FUN_0011e478(s___s_common_lib_Sce_Vsh_Accessor__001871c3,uVar3);
      uVar3 = (*ram0x0018a8e8)();
      _DAT_0018a990 = FUN_0011e478(s___s_common_lib_Sce_Vsh_Lx_dll_001871ea,uVar3);
      uVar3 = (*ram0x0018a8e8)();
      _DAT_0018a988 = FUN_0011e478(s___s_common_lib_Sce_Vsh_SysfileUt_00187208,uVar3);
      uVar3 = (*ram0x0018a8e8)();
      DAT_0018a980 = FUN_0011e478(s___s_common_lib_Sce_Vsh_Orbis_Abs_00187236,uVar3);
      uVar3 = (*ram0x0018a8e8)();
      _DAT_0018a978 = FUN_0011e478(s___s_common_lib_System_IO_Compres_00187267,uVar3);
      uVar3 = (*ram0x0018a8e8)();
      DAT_0018a970 = FUN_0011e478(s___s_common_lib_System_dll_0018729b,uVar3);
      uVar1 = FUN_0012779d();
      DAT_0018a960 = s_Sce_PlayStation_PUI_00187076;
      DAT_0018a958 = s_Sce_PlayStation_PUI_UI2_0018708a;
      DAT_0018a968 = uVar1 >> 0x10;
      _DAT_0018a950 = s_Sce_PlayStation_PUI_UI3_001870a2;
      if ((DAT_0018a968 & 0xfffffffd) == 0x505) {
        DAT_0018a960 = s_Sce_PlayStation_HighLevel_UI2_00187058;
        DAT_0018a958 = s_Sce_PlayStation_HighLevel_UI2_00187058;
        _DAT_0018a950 = s_Sce_PlayStation_HighLevel_UI2_00187058;
      }
      uVar3 = FUN_0011e94c();
      uVar3 = CONCAT71((int7)((ulong)uVar3 >> 8),1);
      goto LAB_0011eb9e;
    }
  }
  uVar3 = 0;
LAB_0011eb9e:
  auVar4._8_8_ = in_RCX;
  auVar4._0_8_ = uVar3;
  return auVar4;
}

