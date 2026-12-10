// FUN_0012556a @ 0012556a
// undefined FUN_0012556a()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_0012556a(undefined8 param_1,undefined8 param_2)

{
  char cVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  char *pcVar4;
  long local_230;
  undefined1 local_228 [520];
  
  cVar1 = DAT_0018aa9d;
  local_230 = 0;
  uVar2 = (**(code **)(DAT_0018ab10 + 8))();
  if (cVar1 != '\0') {
    uVar3 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(param_2);
    FUN_0011b473(uVar3,0,&local_230);
    uVar3 = (*ram0x0018a690)(0);
    if (local_230 != 0) {
      (*ram0x0018a668)(local_228,0x200,s__s____s_v_s___s__0018520c,local_230 + 0x3a,local_230,
                       local_230 + 0xce,local_230 + 0xba,uVar3);
      uVar3 = FUN_0011e5a2(local_228);
      FUN_00138534(uVar2,s_SecondTitle_00188771,uVar3);
    }
  }
  if (DAT_0018aa9e != '\0') {
    pcVar4 = s_ThirdTitle_00188766;
    if (cVar1 == '\0') {
      pcVar4 = s_SecondTitle_00188771;
    }
    FUN_00138534(uVar2,pcVar4,param_2);
  }
  (*ram0x0018a690)(local_230);
  return uVar2;
}

