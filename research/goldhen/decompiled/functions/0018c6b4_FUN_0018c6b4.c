// FUN_0018c6b4 @ 0018c6b4
// undefined FUN_0018c6b4()


void FUN_0018c6b4(long param_1,int param_2,long param_3)

{
  ulong uVar1;
  long lVar2;
  long lVar3;
  
  uVar1 = (ulong)*(ushort *)(param_3 + 0x38) * 0x38 + 0x40;
  if (0 < param_2) {
    lVar2 = param_1 + 0x3b0;
    do {
      if (uVar1 < *(ulong *)(lVar2 + -0x3a8)) {
        uVar1 = *(ulong *)(lVar2 + -0x3a8);
      }
      lVar3 = lVar2 + 0x28;
      uVar1 = uVar1 + *(long *)(lVar2 + -0x398);
      lVar2 = lVar3;
    } while (param_1 + 0x3d8 + (ulong)(param_2 - 1) * 0x28 != lVar3);
  }
  return;
}

