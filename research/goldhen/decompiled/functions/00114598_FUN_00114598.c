// FUN_00114598 @ 00114598
// undefined FUN_00114598()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_00114598(void)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  undefined8 local_48;
  undefined8 local_40;
  long local_38;
  ulong local_30;
  undefined8 local_28;
  undefined8 local_20;
  
  uVar3 = 0xffffffff;
  iVar1 = (*ram0x0018a6b8)();
  if (-1 < iVar1) {
    iVar2 = FUN_00114504(s_SceSysCore_elf_00184f9c);
    if (0 < iVar2) {
      local_38 = (long)iVar2;
      local_28 = 0;
      local_30 = 0x200000010001fffb;
      local_20 = 0;
      iVar2 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._30_8_)(iVar1,&local_38,1,0,0,0)
      ;
      if (iVar2 < 0) {
        (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._70_8_)(iVar1);
        return 0xffffffff;
      }
      local_48 = 5;
      local_40 = 0;
      do {
        while( true ) {
          (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._22_8_)();
          iVar2 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._30_8_)
                            (iVar1,0,0,&local_38,1,&local_48);
          if (iVar2 < 0) {
            uVar3 = 0xffffffff;
            goto LAB_00114677;
          }
          if (iVar2 != 0) break;
          (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._62_8_)(0);
        }
      } while ((local_30 & 0x2000000000000000) == 0);
      uVar3 = (undefined4)local_38;
    }
LAB_00114677:
    (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._70_8_)(iVar1);
  }
  return uVar3;
}

