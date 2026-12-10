// FUN_0011ebe8 @ 0011ebe8
// undefined FUN_0011ebe8()


undefined8 * FUN_0011ebe8(undefined8 *param_1,long param_2)

{
  long lVar1;
  long lVar2;
  long lVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  long local_30;
  
  if (param_2 != 0) {
    lVar1 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,
                         s_ApplicationMonitor_Util_AppInfo_001872b5);
    if (lVar1 != 0) {
      lVar2 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a43d._19_8_)(DAT_0018a9d0,lVar1);
      lVar3 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._27_8_)
                        (s___ctor_string__001872d5,1);
      if (lVar3 != 0) {
        lVar1 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._11_8_)(lVar3,lVar1);
        (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._19_8_)(lVar3);
        if (lVar1 != 0) {
          local_30 = param_2;
          (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._17_8_)(lVar1,lVar2,&local_30,0);
          if (lVar2 != 0) {
            uVar4 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(param_2);
            uVar6 = s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_;
            *param_1 = uVar4;
            uVar5 = FUN_00138095(lVar2,s_SecondTitle_00188771 + 6);
            uVar5 = (*(code *)uVar6)(uVar5);
            uVar6 = s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_;
            param_1[2] = uVar5;
            uVar5 = FUN_00138095(lVar2,s_Icon0Path_001872e4);
            uVar6 = (*(code *)uVar6)(uVar5);
            param_1[3] = uVar6;
            uVar6 = FUN_0011af54(uVar4,0);
            param_1[1] = uVar6;
          }
        }
      }
    }
  }
  return param_1;
}

