// FUN_00198684 @ 00198684
// undefined FUN_00198684()


void FUN_00198684(long param_1)

{
  long lVar1;
  
  lVar1 = (*(code *)0xc0310c24648d4cd2)();
  if (param_1 != 0) {
    param_1 = param_1 + lVar1;
    do {
      lVar1 = lVar1 + 1;
    } while (param_1 != lVar1);
  }
  return;
}

