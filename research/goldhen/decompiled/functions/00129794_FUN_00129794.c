// FUN_00129794 @ 00129794
// undefined FUN_00129794()


undefined8 FUN_00129794(long *param_1,long param_2)

{
  int iVar1;
  ulong uVar2;
  
  uVar2 = param_1[1];
  do {
    if ((ulong)param_1[2] <= uVar2) {
      return 0;
    }
    iVar1 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._7_8_)
                      (*(undefined1 *)(*param_1 + uVar2));
    if (iVar1 == 0) {
      if (param_2 == 0) {
        return CONCAT71((int7)((ulong)*param_1 >> 8),*(undefined1 *)(*param_1 + uVar2));
      }
      param_2 = 0;
    }
    uVar2 = uVar2 + 1;
  } while( true );
}

