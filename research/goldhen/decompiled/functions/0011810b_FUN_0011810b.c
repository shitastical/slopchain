// FUN_0011810b @ 0011810b
// undefined FUN_0011810b()


undefined8 FUN_0011810b(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  long lVar1;
  
  lVar1 = FUN_00117a5b();
  if ((lVar1 != 0) && (lVar1 = FUN_00117aa0(lVar1,param_3), lVar1 != 0)) {
    return *(undefined8 *)(lVar1 + 8);
  }
  return 0;
}

