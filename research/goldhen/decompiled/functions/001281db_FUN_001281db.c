// FUN_001281db @ 001281db
// undefined FUN_001281db()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_001281db(void)

{
  long lVar1;
  long lVar2;
  long lVar3;
  undefined8 uVar4;
  undefined4 local_134;
  undefined1 *local_130;
  undefined8 local_128;
  undefined4 *local_120;
  undefined8 local_118;
  undefined1 **local_110;
  
  if (DAT_001e4da0 == '\0') {
    lVar1 = FUN_0011e562(DAT_0018a970,s_System_Net_00188cf8,s_ServicePointManager_00188ce4);
    lVar2 = FUN_0011e562(DAT_0018a970,s_System_Net_Security_00188d27,
                         s_RemoteCertificateValidationCallb_00188d03);
    if ((lVar1 != 0) && (lVar2 != 0)) {
      lVar3 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._37_8_)
                        (lVar2,s__ctor_001853f1,2);
      if (lVar3 != 0) {
        uVar4 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a43d._19_8_)(DAT_0018a9d0,lVar2);
        local_118 = 0;
        local_130 = &LAB_00127796;
        local_110 = &local_130;
        (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._17_8_)(lVar3,uVar4,&local_118,0);
        lVar2 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._37_8_)
                          (lVar1,s_set_ServerCertificateValidationC_00188d3b,1);
        if (lVar2 != 0) {
          local_128 = uVar4;
          (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._17_8_)(lVar2,0,&local_128,0);
          lVar1 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._37_8_)
                            (lVar1,s_set_SecurityProtocol_00188d63,1);
          if (lVar1 != 0) {
            local_120 = &local_134;
            local_134 = 0xc00;
            (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._17_8_)(lVar1,0,&local_120,0);
          }
          DAT_001e4da0 = '\x01';
        }
      }
    }
  }
  else {
    (*ram0x0018a668)(&local_118,0x100,s___________WebClient__SSL_Bypass_a_00188cae);
    FUN_0011b1fb(5,&local_118);
  }
  return;
}

