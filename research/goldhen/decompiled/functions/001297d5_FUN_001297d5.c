// FUN_001297d5 @ 001297d5
// undefined FUN_001297d5()


void FUN_001297d5(long param_1,long param_2)

{
  ulong uVar1;
  
  uVar1 = param_2 + *(long *)(param_1 + 8);
  *(ulong *)(param_1 + 8) = uVar1;
  if (*(ulong *)(param_1 + 0x10) <= uVar1) {
    *(ulong *)(param_1 + 8) = *(ulong *)(param_1 + 0x10) - 1;
  }
  return;
}

