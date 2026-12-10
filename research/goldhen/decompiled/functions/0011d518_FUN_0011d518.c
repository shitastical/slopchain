// FUN_0011d518 @ 0011d518
// undefined FUN_0011d518()


void FUN_0011d518(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
                 undefined4 param_5,undefined4 param_6,long *param_7,undefined8 param_8,
                 undefined8 param_9,undefined4 param_10,undefined4 param_11,undefined4 param_12,
                 undefined4 param_13,undefined4 param_14)

{
  long *plVar1;
  long lVar2;
  undefined8 uVar3;
  
  FUN_001288ac();
  lVar2 = FUN_0011e562(DAT_0018a9b0,DAT_0018a958,s_TitleIdLabel_0018540d + 7);
  param_7[7] = lVar2;
  lVar2 = FUN_0011e56c(lVar2);
  *param_7 = lVar2;
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(lVar2);
  uVar3 = FUN_0011e5a2(param_8);
  FUN_00138534(*param_7,s_sceKernelGetThreadName_00185d27 + 0x12,uVar3);
  FUN_0011d3b0(param_1,param_2,param_7);
  uVar3 = FUN_0011e5a2(param_9);
  FUN_001381ec(param_7[7],*param_7,s_System_Text_00188dbc + 7,uVar3);
  FUN_0011d3b0((int)param_7[3],*(undefined4 *)((long)param_7 + 0x1c),param_7);
  FUN_0011d276(param_7,param_10,param_11,param_12);
  FUN_0011d434(param_7,param_13,param_14);
  FUN_0011d29c(param_3,param_4,param_5,param_6,param_7);
  FUN_001386e0(*param_7,s_FitWidthToText_001866b8,1);
  FUN_001386e0(*param_7,s_FitHeightToText_0018542f,1);
  uVar3 = FUN_0011d2f6(0,0);
  plVar1 = (long *)*param_7;
  if (((plVar1 != (long *)0x0) && ((long *)*plVar1 != (long *)0x0)) &&
     (lVar2 = *(long *)*plVar1, lVar2 != 0)) {
    FUN_001385f1(lVar2,plVar1,s_TextShadow_00185424,uVar3);
  }
  FUN_001386e0(*param_7,s_EnableThemedColor_0018543f,0);
  FUN_001386e0(*param_7,s_EnableThemedShadowColor_00185451,0);
  param_7 = (long *)*param_7;
  if (((param_7 != (long *)0x0) && ((long *)*param_7 != (long *)0x0)) &&
     (lVar2 = *(long *)*param_7, lVar2 != 0)) {
    FUN_0013870b(lVar2,param_7,s_MaxLineCount_00185469,1);
    return;
  }
  return;
}

