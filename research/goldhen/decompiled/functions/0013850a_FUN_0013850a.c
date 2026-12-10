// FUN_0013850a @ 0013850a
// undefined FUN_0013850a()


undefined8 FUN_0013850a(long *param_1,undefined8 param_2)

{
  long lVar1;
  undefined8 uVar2;
  
  if (((param_1 != (long *)0x0) && ((long *)*param_1 != (long *)0x0)) &&
     (lVar1 = *(long *)*param_1, lVar1 != 0)) {
    uVar2 = FUN_001384c3(lVar1,param_1,param_2);
    return uVar2;
  }
  return 0;
}

