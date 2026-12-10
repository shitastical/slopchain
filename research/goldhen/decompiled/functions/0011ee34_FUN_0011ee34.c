// FUN_0011ee34 @ 0011ee34
// undefined FUN_0011ee34()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_0011ee34(undefined8 param_1,undefined8 param_2)

{
  int iVar1;
  int iVar2;
  undefined4 local_90;
  undefined4 local_8c;
  undefined8 local_88;
  undefined8 local_80;
  undefined1 local_78;
  undefined1 local_77;
  undefined2 local_76;
  undefined4 local_74;
  undefined1 local_68 [16];
  undefined1 local_58 [40];
  int local_30;
  
  iVar1 = FUN_0011ed6a(param_1,&local_90);
  if ((iVar1 < 0) || (iVar1 = (*ram0x0018a778)(&DAT_001872f7,2,2,0), iVar1 < 0)) {
    return 0xffffffff;
  }
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_78,0,0x10);
  local_77 = 2;
  local_76 = (*(code *)s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734._36_8_)(0x7b);
  local_74 = local_90;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_58,0,0x30);
  local_58[0] = 0x23;
  local_88 = 5;
  local_80 = 0;
  (*(code *)s__text_startup_0018a77c._4_8_)(iVar1,0xffff,0x1006,&local_88,0x10);
  iVar2 = (*(code *)s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734._4_8_)
                    (iVar1,local_58,0x30,0,&local_78,0x10);
  if (iVar2 < 0) {
    (*(code *)s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734._60_8_)(iVar1);
    return 0xfffffffe;
  }
  local_8c = 0x10;
  iVar2 = (*(code *)s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734._44_8_)
                    (iVar1,local_58,0x30,0,local_68,&local_8c);
  if (iVar2 < 0) {
    (*(code *)s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734._60_8_)();
    return 0xfffffffd;
  }
  (*(code *)s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734._60_8_)(iVar1);
  local_30 = (*(code *)s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734._20_8_)(local_30);
  FUN_0011ed0b(local_30 + 0x7c558180,param_2);
  return 0;
}

